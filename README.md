# Samsung Galaxy S8 Live Wallpaper Port

The Galaxy S8+ Infinity live wallpaper, running on a newer Galaxy phone the way it ran on the S8+: one wallpaper that flows from the Always On Display to the lock screen to the home screen. All six colours are included (Black, Orchid, Silver, Blue, Gold, Pink).

This is Samsung's original engine, shaders and textures from the S8+ system software, repackaged as a normal app with a small compatibility layer. It is not a remake.

Tested on: SM-S918W, Android 14, One UI 6.1, rooted (KernelSU), LSPosed.

## What you get

- Sleep screen (Always On Display): the glow band and particles, visible behind the clock. The glow fades after 5 minutes on battery, like the original.
- Lock screen: the full wallpaper. A sideways flick makes the particles react.
- Home screen: the unlock transition and the home look. Needs a launcher that shows the wallpaper.

## Parts

- `port/` - the wallpaper app. `smali/` is the original engine with the patches from `patch_smali.py` applied. `java/` is the compatibility layer: it turns the stock Android sleep, wake and unlock signals into the five commands the engine expects.
- `lsposed/` - an LSPosed module for System UI. Without it the wallpaper works on the lock and home screens only.
- `s23/src/SetWp.java` - a small root helper that sets a live wallpaper for home and lock together.
- `assets/` - the textures.
- `build/` - both packages, ready to install.

## What the module does

Scope: System UI only. Every hook does nothing unless the system property `persist.infinity.hooks` is `1` and the current wallpaper belongs to this app.

1. Makes the wallpaper visible on the sleep screen (the stock sleep screen covers it with black).
2. Tells the app the moment the sleep screen starts, so the glow appears without delay.
3. Keeps the panel in its normal mode while the glow shows. In the panel's low-power mode the dark glow band turns into a hard-edged block. When the glow has faded the panel goes back to low power.
4. Raises the sleep screen brightness to the level the S8+ used.
5. Passes lock-screen touches to the wallpaper. Android gives a wallpaper no touches while the lock screen shows.

Cost: the phone stays awake while the glow shows, about 5 minutes per lock on battery.

## Install

1. Install `build/infinity-wallpaper.apk` and `build/infinity-hooks.apk`.
2. In LSPosed, enable "Infinity AOD hooks" for System UI, then restart System UI.
3. As root: `setprop persist.infinity.hooks 1`
4. Turn Always On Display on and set it to show always.
5. Set one of the Infinity wallpapers for home and lock screens together. With the wallpaper picker, choose "Home and lock screens".

To switch everything off: `setprop persist.infinity.hooks 0` and pick another wallpaper.

## Build

No Gradle. You need JDK 17, the Android SDK (platform 34, build-tools 35) and the apktool jar. Set the tool paths at the top of `port/build.py` and `lsposed/build.py`, then:

```
python port/build.py
python lsposed/build.py
```

## Not done

- No tier without root. The sleep screen part needs the module.
- Only tested on the S23 Ultra. Other One UI 6.1 phones may work; class names in System UI differ between versions.
