// ExportDED.java: Ghidra script. For each code block whose name starts with one of the given prefixes, writes its
// disassembly (<module>.asm) and decompiled C (<module>.c). Run on the project LoadDED.java built:
//   analyzeHeadless <project dir> DED -process 001.bin -noanalysis -scriptPath <dir> -postScript ExportDED.java <out> <A+B+C>
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.listing.*;
import java.io.*;
import java.nio.file.*;

public class ExportDED extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        Path out = Paths.get(args[0]);
        String[] wanted = args[1].split("\\+");          // '+'-separated: the .bat launcher splits arguments at commas
        Files.createDirectories(out);
        FunctionManager fm = currentProgram.getFunctionManager();
        DecompInterface dec = new DecompInterface();
        dec.openProgram(currentProgram);
        int blocks = 0;
        for (MemoryBlock b : currentProgram.getMemory().getBlocks()) {
            blocks++;
            boolean want = false;
            for (String w : wanted) if (b.getName().startsWith(w) && b.getName().endsWith("_CODE")) want = true;
            if (!want) continue;
            String base = b.getName().replace("_CODE", "");
            AddressSet set = new AddressSet(b.getStart(), b.getEnd());
            int nf = 0, ni = 0;
            try (PrintWriter asm = new PrintWriter(out.resolve(base + ".asm").toFile());
                 PrintWriter c = new PrintWriter(out.resolve(base + ".c").toFile())) {
                InstructionIterator it = currentProgram.getListing().getInstructions(set, true);
                while (it.hasNext()) {
                    Instruction ins = it.next(); ni++;
                    Function f = fm.getFunctionAt(ins.getAddress());
                    if (f != null) asm.println("\n" + f.getName() + ":");
                    asm.println("  " + ins.getAddress() + "  " + ins);
                }
                for (Function f : fm.getFunctions(set, true)) {
                    nf++;
                    DecompileResults r = dec.decompileFunction(f, 120, monitor);
                    c.println("// ---- " + f.getName() + " @ " + f.getEntryPoint());
                    c.println(r.decompileCompleted() ? r.getDecompiledFunction().getC() : "// decompile failed: " + r.getErrorMessage());
                }
            }
            println("EXPORT " + base + ": " + nf + " functions, " + ni + " instructions, block " + b.getStart() + " size " + b.getSize());
        }
        println("EXPORT done; " + blocks + " blocks in the program");
        dec.dispose();
    }
}
