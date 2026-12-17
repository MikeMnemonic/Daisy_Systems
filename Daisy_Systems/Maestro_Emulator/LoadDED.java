// LoadDED.java: Ghidra script. Builds DED (Daisy's schematic editor) from the segments written by omf86.py, defines
// functions at the far-call entry points, analyses it, and writes disassembly and decompiled C for chosen modules.
// Arguments: <workdir with segments.json and seg/> <output dir> <module name prefixes, '+' separated>
// Run headless from analyzeHeadless with -postScript; the imported program must use x86:LE:16:Protected Mode.
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.SourceType;
import com.google.gson.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;

public class LoadDED extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        Path work = Paths.get(args[0]), out = Paths.get(args[1]);
        String[] wanted = args[2].split("\\+");          // '+'-separated: the .bat launcher splits arguments at commas
        Files.createDirectories(out);
        JsonObject j = JsonParser.parseString(Files.readString(work.resolve("segments.json"))).getAsJsonObject();
        Memory mem = currentProgram.getMemory();
        for (MemoryBlock b : mem.getBlocks()) mem.removeBlock(b, monitor);
        SegmentedAddressSpace space = (SegmentedAddressSpace) currentProgram.getAddressFactory().getDefaultAddressSpace();
        Map<Integer, String> modOf = new HashMap<>(), nameOf = new HashMap<>();
        for (JsonElement e : j.getAsJsonArray("segments")) {
            JsonObject s = e.getAsJsonObject();
            int n = s.get("n").getAsInt(), len = s.get("length").getAsInt();
            String name = s.get("name").getAsString(), cls = s.get("class").getAsString();
            modOf.put(n, s.get("module").getAsString());
            nameOf.put(n, name.isEmpty() ? ("SEG" + n) : name);
            if (len == 0) continue;
            byte[] data = Files.readAllBytes(work.resolve(String.format("seg/%03d.bin", n)));
            MemoryBlock b = mem.createInitializedBlock(nameOf.get(n), space.getAddress(n, 0),
                new ByteArrayInputStream(data), len, monitor, false);
            b.setRead(true); b.setWrite(!cls.equals("CODE")); b.setExecute(cls.equals("CODE"));
        }
        FunctionManager fm = currentProgram.getFunctionManager();
        for (JsonElement e : j.getAsJsonArray("entries")) {
            JsonArray a = e.getAsJsonArray();
            int seg = a.get(0).getAsInt(), off = a.get(1).getAsInt();
            Address ad = space.getAddress(seg, off);
            if (mem.getBlock(ad) == null) continue;
            String nm = modOf.get(seg).isEmpty() ? nameOf.get(seg) : modOf.get(seg);
            disassemble(ad);
            Function f = fm.getFunctionAt(ad);
            if (f == null) f = createFunction(ad, nm + "_" + String.format("%04x", off));
            else f.setName(nm + "_" + String.format("%04x", off), SourceType.USER_DEFINED);
        }
        analyzeAll(currentProgram);
        // write listings and decompilations for the wanted modules
        DecompInterface dec = new DecompInterface();
        dec.openProgram(currentProgram);
        for (MemoryBlock b : mem.getBlocks()) {
            boolean want = false;
            for (String w : wanted) if (b.getName().startsWith(w) && b.getName().endsWith("_CODE")) want = true;
            if (!want) continue;
            String base = b.getName().replace("_CODE", "");
            try (PrintWriter asm = new PrintWriter(out.resolve(base + ".asm").toFile());
                 PrintWriter c = new PrintWriter(out.resolve(base + ".c").toFile())) {
                InstructionIterator it = currentProgram.getListing().getInstructions(new AddressSet(b.getStart(), b.getEnd()), true);
                while (it.hasNext()) {
                    Instruction ins = it.next();
                    Function f = fm.getFunctionAt(ins.getAddress());
                    if (f != null) asm.println("\n" + f.getName() + ":");
                    asm.println("  " + ins.getAddress() + "  " + ins);
                }
                for (Function f : fm.getFunctions(new AddressSet(b.getStart(), b.getEnd()), true)) {
                    DecompileResults r = dec.decompileFunction(f, 120, monitor);
                    c.println("// ---- " + f.getName() + " @ " + f.getEntryPoint());
                    c.println(r.decompileCompleted() ? r.getDecompiledFunction().getC() : "// decompile failed: " + r.getErrorMessage());
                }
            }
            println("wrote " + base);
        }
        dec.dispose();
    }
}
