import brut.androlib.smali.SmaliBuilder;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
import java.io.File;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;

/** java -cp apktool.jar:. Assemble <smaliDir> <out.dex> [api]  -- assembles every .smali under smaliDir into one dex. */
public class Assemble {
    public static void main(String[] a) throws Exception {
        int api = a.length > 2 ? Integer.parseInt(a[2]) : 26;
        DexBuilder db = new DexBuilder(new Opcodes(api));
        SmaliBuilder sb = new SmaliBuilder(api);
        List<Path> files;
        try (Stream<Path> s = Files.walk(Paths.get(a[0]))) {
            files = s.filter(p -> p.toString().endsWith(".smali")).sorted().collect(Collectors.toList());
        }
        int bad = 0;
        for (Path p : files) {
            if (!sb.buildFile(p.toFile(), db)) { System.err.println("FAILED " + p); bad++; }
        }
        if (bad > 0) { System.err.println(bad + " files failed"); System.exit(1); }
        db.writeTo(new FileDataStore(new File(a[1])));
        System.out.println("assembled " + files.size() + " smali files -> " + a[1]);
    }
}
