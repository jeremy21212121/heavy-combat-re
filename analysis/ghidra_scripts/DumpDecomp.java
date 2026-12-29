// Decompile every function to C.
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.util.task.ConsoleTaskMonitor;
import java.io.*;

public class DumpDecomp extends GhidraScript {
    @Override
    public void run() throws Exception {
        String out = System.getenv("HC_DECOMP_OUT");
        DecompInterface ifc = new DecompInterface();
        ifc.setOptions(new DecompileOptions());
        ifc.openProgram(currentProgram);
        ConsoleTaskMonitor mon = new ConsoleTaskMonitor();
        PrintWriter f = new PrintWriter(new BufferedWriter(new FileWriter(out)));
        int n = 0;
        FunctionIterator it = currentProgram.getFunctionManager().getFunctions(true);
        while (it.hasNext()) {
            Function fn = it.next();
            DecompileResults res = ifc.decompileFunction(fn, 120, mon);
            f.println("/* ===== " + fn.getName() + " @ " + fn.getEntryPoint() + " size=" + fn.getBody().getNumAddresses() + " ===== */");
            if (res != null && res.decompileCompleted()) f.println(res.getDecompiledFunction().getC());
            else f.println("// DECOMPILE FAILED: " + (res == null ? "null" : res.getErrorMessage()));
            f.println();
            f.println();
            n++;
        }
        f.close();
        println("decompiled " + n + " functions -> " + out);
    }
}
