// Dump memory blocks, image base and function list.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.symbol.*;
import java.io.*;

public class DumpInfo extends GhidraScript {
    @Override
    public void run() throws Exception {
        String out = System.getenv("HC_INFO_OUT");
        PrintWriter f = new PrintWriter(new BufferedWriter(new FileWriter(out)));
        f.println("program: " + currentProgram.getName());
        f.println("language: " + currentProgram.getLanguageID());
        f.println("compilerSpec: " + currentProgram.getCompilerSpec().getCompilerSpecID());
        f.println("imageBase: " + currentProgram.getImageBase());
        f.println("minAddr=" + currentProgram.getMinAddress() + " maxAddr=" + currentProgram.getMaxAddress());
        for (MemoryBlock b : currentProgram.getMemory().getBlocks()) {
            f.println(String.format("  BLOCK %-20s %s-%s size=%d r=%b w=%b x=%b init=%b", b.getName(),
                b.getStart(), b.getEnd(), b.getSize(), b.isRead(), b.isWrite(), b.isExecute(), b.isInitialized()));
        }
        FunctionManager fm = currentProgram.getFunctionManager();
        f.println("functions: " + fm.getFunctionCount());
        FunctionIterator it = fm.getFunctions(true);
        while (it.hasNext()) {
            Function fn = it.next();
            f.println("  FN " + fn.getEntryPoint() + " " + fn.getName() + " size=" + fn.getBody().getNumAddresses());
        }
        f.println("symbols: " + currentProgram.getSymbolTable().getNumSymbols());
        f.close();
        println("wrote " + out);
    }
}
