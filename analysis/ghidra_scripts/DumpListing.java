// Dump the full listing with function boundaries and references.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.Address;
import ghidra.program.model.symbol.*;
import java.io.*;

public class DumpListing extends GhidraScript {
    @Override
    public void run() throws Exception {
        String out = System.getenv("HC_LIST_OUT");
        PrintWriter f = new PrintWriter(new BufferedWriter(new FileWriter(out)));
        FunctionManager fm = currentProgram.getFunctionManager();
        ReferenceManager rm = currentProgram.getReferenceManager();
        SymbolTable st = currentProgram.getSymbolTable();
        CodeUnitIterator it = currentProgram.getListing().getCodeUnits(true);
        while (it.hasNext()) {
            CodeUnit cu = it.next();
            Address a = cu.getAddress();
            Function fn = fm.getFunctionAt(a);
            if (fn != null) f.println("\n; ---- FUNCTION " + fn.getName() + " @ " + a + " ----");
            byte[] b = cu.getBytes();
            StringBuilder sb = new StringBuilder();
            for (byte x : b) sb.append(String.format("%02x", x));
            String line = a + "  " + sb + "  " + cu.toString();
            Reference[] rarr = rm.getReferencesFrom(a);
            StringBuilder rl = new StringBuilder();
            for (Reference r : rarr) {

                Address t = r.getToAddress();
                Symbol tl = st.getPrimarySymbol(t);
                rl.append(r.getReferenceType().getName()).append("->").append(tl == null ? t.toString() : tl.getName()).append(" ");
            }
            if (rl.length() > 0) line += "   ; " + rl;
            f.println(line);
        }
        f.close();
        println("listing -> " + out);
    }
}
