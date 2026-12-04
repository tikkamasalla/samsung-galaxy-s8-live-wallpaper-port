import android.content.ComponentName;
import android.os.IBinder;
import java.lang.reflect.Method;

/** Root helper: calls IWallpaperManager.setWallpaperComponentChecked directly. Run via app_process as uid 1000. */
public class SetWp {
    public static void main(String[] a) throws Exception {
        Class<?> sm = Class.forName("android.os.ServiceManager");
        IBinder b = (IBinder) sm.getMethod("getService", String.class).invoke(null, "wallpaper");
        Class<?> stub = Class.forName("android.app.IWallpaperManager$Stub");
        Object svc = stub.getMethod("asInterface", IBinder.class).invoke(null, b);
        if (a.length == 0 || a[0].equals("list")) {
            for (Method m : svc.getClass().getMethods())
                if (m.getName().toLowerCase().contains("wallpaper")) System.out.println(m);
            return;
        }
        if (a[0].equals("clear")) { // clear <which> [callerPkg]: reset to the default wallpaper (UNTESTED, for restore only)
            for (Method m : svc.getClass().getMethods())
                if (m.getName().equals("clearWallpaper")) {
                    m.invoke(svc, a.length > 2 ? a[2] : "android", Integer.parseInt(a[1]), 0);
                    System.out.println("cleared");
                    return;
                }
        }
        // set <pkg/class> <which> [callerPkg]
        ComponentName cn = ComponentName.unflattenFromString(a[1]);
        int which = Integer.parseInt(a[2]);
        String caller = a.length > 3 ? a[3] : "android";
        for (Method m : svc.getClass().getMethods()) {
            if (m.getName().equals("setWallpaperComponentChecked")) {
                System.out.println("calling " + m);
                Class<?>[] p = m.getParameterTypes();
                Object[] args = new Object[p.length];
                if (p[0].getName().equals("android.app.wallpaper.WallpaperDescription")) {
                    // Android 16: first parameter is a WallpaperDescription built from the component
                    Class<?> bc = Class.forName("android.app.wallpaper.WallpaperDescription$Builder");
                    Object b2 = bc.getConstructor().newInstance();
                    bc.getMethod("setComponent", ComponentName.class).invoke(b2, cn);
                    args[0] = bc.getMethod("build").invoke(b2);
                } else {
                    args[0] = cn;
                }
                args[1] = caller; args[2] = which; args[3] = 0;
                m.invoke(svc, args);
                System.out.println("OK");
                return;
            }
        }
        System.out.println("no setWallpaperComponentChecked");
    }
}
