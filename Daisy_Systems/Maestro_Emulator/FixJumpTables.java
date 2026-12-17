// FixJumpTables.java: Ghidra script. Marks the jump tables of PL/M-86 DO CASE statements, which Ghidra's analysis
// misses: it disassembles the table words as instructions, and the decompiler then runs on into data.
//
// PL/M compiles DO CASE as   SHL BX,1 ; JMP word ptr CS:[BX + table]   (bytes 2E FF A7 lo hi), in three layouts:
//   - the table right after the jump, then the case bodies (154 in DED): the table ends where the lowest target is;
//   - the case bodies right after the jump, then the table (9, e.g. DSHDSP): the table ends at the first word that
//     does not point between the jump and the table;
//   - the table, the case bodies, then the jump (5: DO CASE on a function result, dispatched after the call): the
//     targets lie between the table and the jump.
// Tables are found from the raw bytes, independent of the current disassembly.
//
// For each code block named by the given prefixes (or ALL), the script clears the block's code, defines each table
// as words, disassembles again from every function entry and table target, adds the computed-jump references,
// writes a jump-table override in the function that holds the jump, and recomputes the function bodies.
//   analyzeHeadless <project dir> DED -process 001.bin -noanalysis -scriptPath <dir> -postScript FixJumpTables.java <A+B|ALL>
import ghidra.app.script.GhidraScript;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.program.model.address.*;
import ghidra.program.model.data.WordDataType;
import ghidra.program.model.listing.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.pcode.JumpTable;
import ghidra.program.model.symbol.*;
import java.util.*;

public class FixJumpTables extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        String[] wanted = (args.length > 0 ? args[0] : "ALL").split("\\+");
        Listing listing = currentProgram.getListing();
        ReferenceManager refs = currentProgram.getReferenceManager();
        int nBlocks = 0, nTables = 0, nOverrides = 0;
        for (MemoryBlock b : currentProgram.getMemory().getBlocks()) {
            if (!b.getName().endsWith("_CODE") || !b.isInitialized()) continue;
            boolean want = false;
            for (String w : wanted) if (w.equals("ALL") || b.getName().startsWith(w)) want = true;
            if (!want) continue;
            int size = (int) b.getSize();
            byte[] d = new byte[size];
            b.getBytes(b.getStart(), d);
            // jump address -> targets
            Map<Address, List<Address>> tables = new LinkedHashMap<>();
            List<Address[]> ranges = new ArrayList<>();
            for (int i = 0; i + 5 <= size; i++) {
                if ((d[i] & 0xff) != 0x2e || (d[i + 1] & 0xff) != 0xff || (d[i + 2] & 0xff) != 0xa7) continue;
                int t = (d[i + 3] & 0xff) | (d[i + 4] & 0xff) << 8;
                // where the case bodies, and so the targets, can lie:
                //   table right after the jump:  bodies after the table           (t, end of block)
                //   table after the bodies:      bodies between jump and table    [jump + 5, t)
                //   table before the bodies:     bodies between table and jump    (t, jump)   (DO CASE f(...))
                int lo, hi;
                if (t == i + 5) { lo = t + 2; hi = size; }
                else if (t > i + 5 && t < size) { lo = i + 5; hi = t; }
                else if (t < i) { lo = t + 2; hi = i; }
                else continue;
                List<Address> targets = new ArrayList<>();
                int low = size;
                for (int p = t; p + 2 <= size && (p < low || lo == i + 5); p += 2) {
                    int v = (d[p] & 0xff) | (d[p + 1] & 0xff) << 8;
                    if (v < lo || v >= hi || (v > t && v <= p + 1)) break;    // a target can't fall in the table
                    targets.add(b.getStart().add(v));
                    low = Math.min(low, v);
                }
                if (targets.isEmpty()) continue;
                Address tab = b.getStart().add(t);
                tables.put(b.getStart().add(i), targets);
                ranges.add(new Address[] {tab, tab.add(targets.size() * 2 - 1)});
            }
            // Hand-written assembly modules (DISPLAY_WIRE) dispatch through tables in their own data segment:
            //   SHL BX,1 ; JMP word ptr [BX + table]   (D1 E3 FF 67 d8, or FF A7 lo hi), DS = the module's _DATA block.
            // Each table ends at the next one or at the first word that is not a target in the code block.
            MemoryBlock db = currentProgram.getMemory().getBlock(b.getName().replace("_CODE", "_DATA"));
            if (db != null && db.isInitialized()) {
                byte[] dd = new byte[(int) db.getSize()];
                db.getBytes(db.getStart(), dd);
                TreeMap<Integer, Integer> dsJumps = new TreeMap<>();          // table offset -> jump offset
                for (int i = 2; i + 3 <= size; i++) {
                    if ((d[i - 2] & 0xff) != 0xd1 || (d[i - 1] & 0xff) != 0xe3 || (d[i] & 0xff) != 0xff) continue;
                    if ((d[i + 1] & 0xff) == 0x67)                          // [BX + disp8]
                        dsJumps.put(d[i + 2] & 0xff, i);
                    else if ((d[i + 1] & 0xff) == 0xa7 && i + 4 <= size)    // [BX + disp16]
                        dsJumps.put((d[i + 2] & 0xff) | (d[i + 3] & 0xff) << 8, i);
                }
                for (Map.Entry<Integer, Integer> e : dsJumps.entrySet()) {
                    int t = e.getKey();
                    Integer next = dsJumps.higherKey(t);
                    int end = next == null ? dd.length : next;
                    List<Address> targets = new ArrayList<>();
                    for (int p = t; p + 2 <= end; p += 2) {
                        int v = (dd[p] & 0xff) | (dd[p + 1] & 0xff) << 8;
                        if (v == 0 || v >= size) break;
                        targets.add(b.getStart().add(v));
                    }
                    if (!targets.isEmpty()) tables.put(b.getStart().add(e.getValue()), targets);
                }
            }
            if (tables.isEmpty()) continue;
            nBlocks++;
            // entry points to disassemble from: every function in the block, then every table target
            AddressSet entries = new AddressSet();
            for (Function f : currentProgram.getFunctionManager().getFunctions(new AddressSet(b.getStart(), b.getEnd()), true))
                entries.add(f.getEntryPoint());
            listing.clearCodeUnits(b.getStart(), b.getEnd(), false);
            for (Address[] r : ranges)
                for (Address a = r[0]; a.compareTo(r[1]) < 0; a = a.add(2))
                    listing.createData(a, WordDataType.dataType);
            for (List<Address> ts : tables.values()) for (Address a : ts) entries.add(a);
            new DisassembleCommand(entries, null, true).applyTo(currentProgram, monitor);
            for (Map.Entry<Address, List<Address>> e : tables.entrySet()) {
                for (Address a : e.getValue())
                    refs.addMemoryReference(e.getKey(), a, RefType.COMPUTED_JUMP, SourceType.USER_DEFINED, 0);
                nTables++;
            }
            // calls found in code that was hidden behind a table can name functions the analysis never saw
            AddressSet blockSet = new AddressSet(b.getStart(), b.getEnd());
            for (Instruction ins : listing.getInstructions(blockSet, true)) {
                if (!ins.getFlowType().isCall()) continue;
                for (Address to : ins.getFlows())
                    if (blockSet.contains(to) && getFunctionAt(to) == null && listing.getInstructionAt(to) != null)
                        createFunction(to, null);
            }
            // recompute bodies so each function takes in its case bodies, then record the overrides
            for (Function f : currentProgram.getFunctionManager().getFunctions(new AddressSet(b.getStart(), b.getEnd()), true))
                CreateFunctionCmd.fixupFunctionBody(currentProgram, f, monitor);
            for (Map.Entry<Address, List<Address>> e : tables.entrySet()) {
                Function f = getFunctionContaining(e.getKey());
                if (f == null) { println("no function holds the jump at " + e.getKey()); continue; }
                new JumpTable(e.getKey(), new ArrayList<>(e.getValue()), true, 0).writeOverride(f);
                nOverrides++;
            }
            for (Function f : currentProgram.getFunctionManager().getFunctions(new AddressSet(b.getStart(), b.getEnd()), true))
                CreateFunctionCmd.fixupFunctionBody(currentProgram, f, monitor);
            println("TABLES " + b.getName() + ": " + tables.size());
        }
        println("TABLES done: " + nTables + " tables in " + nBlocks + " blocks, " + nOverrides + " overrides");
    }
}
