.class public abstract Lcom/android/systemui/infinity/GalaxyWallpaperService;
.super Lcom/android/systemui/infinity/OpenGLES2WallpaperService;
.source "GalaxyWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;,
        Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    }
.end annotation


# static fields
.field private static ACTION_AOD_BG_OFF:Ljava/lang/String;

.field private static AOD_OFF_DELAY:J

.field private static HOME_WALLPAPER:I

.field private static LOCK_WALLPAPER:I


# instance fields
.field public final AUTO_RESET_WITH_ANIMATION:Z

.field private mAODBgOffIntent:Landroid/app/PendingIntent;

.field private mAlarmManager:Landroid/app/AlarmManager;

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mBroadcastReceiverRegistered:Z

.field private mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

.field private mEngine:Landroid/service/wallpaper/WallpaperService$Engine;

.field private mGlSurfaceView:Landroid/opengl/GLSurfaceView;

.field private mKeyguardManager:Landroid/app/KeyguardManager;

.field private mLockPatternUtils:Ljava/lang/Object;

.field private mPlugged:Z

.field private mPowerManager:Landroid/os/PowerManager;

.field private mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

.field private mVisible:Z

.field private mWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 74
    const/4 v0, 0x0

    sput v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->HOME_WALLPAPER:I

    .line 75
    const/4 v0, 0x1

    sput v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->LOCK_WALLPAPER:I

    .line 77
    const-string v0, "com.android.systemui.infinity.ACTION_AOD_BG_OFF"

    sput-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->ACTION_AOD_BG_OFF:Ljava/lang/String;

    .line 78
    const-wide/32 v0, 0x493e0

    sput-wide v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->AOD_OFF_DELAY:J

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 51
    invoke-direct {p0}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService;-><init>()V

    .line 55
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->AUTO_RESET_WITH_ANIMATION:Z

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mBroadcastReceiverRegistered:Z

    .line 72
    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->NONE:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    iput-object v1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    .line 79
    iput-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mPlugged:Z

    .line 390
    new-instance v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$1;-><init>(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Landroid/opengl/GLSurfaceView;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    return-object v0
.end method

.method static synthetic access$002(Lcom/android/systemui/infinity/GalaxyWallpaperService;Landroid/opengl/GLSurfaceView;)Landroid/opengl/GLSurfaceView;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # Landroid/opengl/GLSurfaceView;

    .line 51
    iput-object p1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    return-object p1
.end method

.method static synthetic access$100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyRenderer;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/android/systemui/infinity/GalaxyWallpaperService;I)V
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # I

    .line 51
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->show(I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V
    .registers 1
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->setLockParticleAlpha()V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V
    .registers 1
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->setHomeParticleAlpha()V

    return-void
.end method

.method static synthetic access$1302(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # Z

    .line 51
    iput-boolean p1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mVisible:Z

    return p1
.end method

.method static synthetic access$1400(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # Z

    .line 51
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->useSensor(Z)V

    return-void
.end method

.method static synthetic access$1500(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V
    .registers 1
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->onScreenBlack()V

    return-void
.end method

.method static synthetic access$1600()J
    .registers 2

    .line 51
    sget-wide v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->AOD_OFF_DELAY:J

    return-wide v0
.end method

.method static synthetic access$1700(Lcom/android/systemui/infinity/GalaxyWallpaperService;J)V
    .registers 3
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # J

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->setAODBgOffIntent(J)V

    return-void
.end method

.method static synthetic access$1800()Ljava/lang/String;
    .registers 1

    .line 51
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->ACTION_AOD_BG_OFF:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Z
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    iget-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mPlugged:Z

    return v0
.end method

.method static synthetic access$1902(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # Z

    .line 51
    iput-boolean p1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mPlugged:Z

    return p1
.end method

.method static synthetic access$200(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Landroid/app/KeyguardManager;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mKeyguardManager:Landroid/app/KeyguardManager;

    return-object v0
.end method

.method static synthetic access$202(Lcom/android/systemui/infinity/GalaxyWallpaperService;Landroid/app/KeyguardManager;)Landroid/app/KeyguardManager;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # Landroid/app/KeyguardManager;

    .line 51
    iput-object p1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mKeyguardManager:Landroid/app/KeyguardManager;

    return-object p1
.end method

.method static synthetic access$300(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Z
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->isDeviceProvisionedInSettingsDb()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Landroid/os/PowerManager;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mPowerManager:Landroid/os/PowerManager;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Ljava/lang/Object;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mLockPatternUtils:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$600()I
    .registers 1

    .line 51
    sget v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->HOME_WALLPAPER:I

    return v0
.end method

.method static synthetic access$700(Lcom/android/systemui/infinity/GalaxyWallpaperService;I)V
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # I

    .line 51
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->hide(I)V

    return-void
.end method

.method static synthetic access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 51
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    return-object v0
.end method

.method static synthetic access$802(Lcom/android/systemui/infinity/GalaxyWallpaperService;Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    .registers 2
    .param p0, "x0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;
    .param p1, "x1"    # Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    .line 51
    iput-object p1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    return-object p1
.end method

.method static synthetic access$900()I
    .registers 1

    .line 51
    sget v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->LOCK_WALLPAPER:I

    return v0
.end method

.method private hide(I)V
    .registers 3
    .param p1, "flag"    # I

    .line 342
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_9

    .line 343
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/GalaxyRenderer;->hide(I)V

    .line 345
    :cond_9
    return-void
.end method

.method private isDeviceProvisionedInSettingsDb()Z
    .registers 4

    .line 360
    invoke-virtual {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "device_provisioned"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_13

    const/4 v2, 0x1

    nop

    :cond_13
    return v2
.end method

.method private listenForBroadcasts(Z)V
    .registers 5
    .param p1, "listen"    # Z

    .line 406
    if-eqz p1, :cond_1e

    .line 407
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 408
    .local v0, "filter":Landroid/content/IntentFilter;
    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService;->ACTION_AOD_BG_OFF:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 409
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 410
    invoke-virtual {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {v1, v2, v0}, Lcom/infinity/wallpaper/Compat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 411
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mBroadcastReceiverRegistered:Z

    .line 412
    .end local v0    # "filter":Landroid/content/IntentFilter;
    goto :goto_2e

    .line 413
    :cond_1e
    iget-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mBroadcastReceiverRegistered:Z

    if-eqz v0, :cond_2b

    .line 414
    invoke-virtual {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 416
    :cond_2b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mBroadcastReceiverRegistered:Z

    .line 418
    :goto_2e
    return-void
.end method

.method private onScreenBlack()V
    .registers 3

    .line 329
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_e

    .line 330
    const-wide/16 v0, 0x1f4

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->wakeLock(J)V

    .line 331
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->onScreenBlack()V

    .line 333
    :cond_e
    return-void
.end method

.method private setAODBgOffIntent(J)V
    .registers 8
    .param p1, "delay"    # J

    .line 382
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mAODBgOffIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 383
    iget-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mPlugged:Z

    if-nez v0, :cond_20

    .line 384
    const-string v0, "GalaxyWallpaper"

    const-string/jumbo v1, "setAODBgOffIntent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mAlarmManager:Landroid/app/AlarmManager;

    const/4 v1, 0x2

    .line 386
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v2, p1

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mAODBgOffIntent:Landroid/app/PendingIntent;

    .line 385
    invoke-static {v0, v1, v2, v3, v4}, Lcom/infinity/wallpaper/Compat;->setExact(Landroid/app/AlarmManager;IJLandroid/app/PendingIntent;)V

    .line 388
    :cond_20
    return-void
.end method

.method private setHomeParticleAlpha()V
    .registers 2

    .line 348
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_9

    .line 349
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->setHomeParticleAlpha()V

    .line 351
    :cond_9
    return-void
.end method

.method private setLockParticleAlpha()V
    .registers 2

    .line 354
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_9

    .line 355
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->setLockParticleAlpha()V

    .line 357
    :cond_9
    return-void
.end method

.method private show(I)V
    .registers 3
    .param p1, "flag"    # I

    .line 336
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_9

    .line 337
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/GalaxyRenderer;->show(I)V

    .line 339
    :cond_9
    return-void
.end method

.method private useSensor(Z)V
    .registers 3
    .param p1, "use"    # Z

    .line 365
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_11

    .line 366
    if-eqz p1, :cond_c

    .line 367
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->beginSensing()V

    goto :goto_11

    .line 369
    :cond_c
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->pauseSensing()V

    .line 372
    :cond_11
    :goto_11
    return-void
.end method

.method private wakeLock(J)V
    .registers 6
    .param p1, "duration"    # J

    .line 376
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "wakeLock : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0, p1, p2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 379
    return-void
.end method


# virtual methods
.method getNewRenderer()Landroid/opengl/GLSurfaceView$Renderer;
    .registers 3

    .line 102
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_9

    .line 103
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->onDestroy()V

    .line 105
    :cond_9
    new-instance v0, Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getWallpaperTheme()Lcom/android/systemui/infinity/theme/ThemeInterface;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/infinity/GalaxyRenderer;-><init>(Landroid/content/Context;Lcom/android/systemui/infinity/theme/ThemeInterface;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    .line 106
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->onCreate()V

    .line 108
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    return-object v0
.end method

.method protected abstract getWallpaperTheme()Lcom/android/systemui/infinity/theme/ThemeInterface;
.end method

.method onAODBgOff()V
    .registers 3

    .line 322
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_e

    .line 323
    const-wide/16 v0, 0x26c

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->wakeLock(J)V

    .line 324
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->onAODBgOff()V

    .line 326
    :cond_e
    return-void
.end method

.method public onCreate()V
    .registers 5

    .line 86
    invoke-super {p0}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService;->onCreate()V

    .line 88
    invoke-virtual {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mPowerManager:Landroid/os/PowerManager;

    .line 89
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mPowerManager:Landroid/os/PowerManager;

    const-string v1, "GalaxyWallpaper"

    const/16 v2, 0x80

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 93
    invoke-virtual {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mAlarmManager:Landroid/app/AlarmManager;

    .line 94
    invoke-virtual {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    sget-object v2, Lcom/android/systemui/infinity/GalaxyWallpaperService;->ACTION_AOD_BG_OFF:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    const/high16 v3, 0x10000000

    invoke-static {v0, v2, v1, v3}, Lcom/infinity/wallpaper/Compat;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mAODBgOffIntent:Landroid/app/PendingIntent;

    .line 97
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->listenForBroadcasts(Z)V

    .line 98
    return-void
.end method

.method public onCreateEngine()Landroid/service/wallpaper/WallpaperService$Engine;
    .registers 2

    .line 124
    new-instance v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;-><init>(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mEngine:Landroid/service/wallpaper/WallpaperService$Engine;

    .line 125
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mEngine:Landroid/service/wallpaper/WallpaperService$Engine;

    return-object v0
.end method

.method public onDestroy()V
    .registers 2

    .line 114
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_9

    .line 115
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->onDestroy()V

    .line 117
    :cond_9
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->listenForBroadcasts(Z)V

    .line 118
    invoke-super {p0}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService;->onDestroy()V

    .line 120
    return-void
.end method

.method onDeviceUnlocked()V
    .registers 2

    .line 303
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_9

    .line 304
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->onDeviceUnlocked()V

    .line 306
    :cond_9
    return-void
.end method

.method onScreenOff()V
    .registers 3

    .line 309
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_f

    .line 310
    const-wide/16 v0, 0x834

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->wakeLock(J)V

    .line 311
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/GalaxyRenderer;->onScreenOff(Z)V

    .line 313
    :cond_f
    return-void
.end method

.method onScreenOn()V
    .registers 3

    .line 316
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_a

    .line 317
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/GalaxyRenderer;->onScreenOn(Z)V

    .line 319
    :cond_a
    return-void
.end method

.method public resetParticle(Z)V
    .registers 4
    .param p1, "withAnimation"    # Z

    .line 296
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    if-eqz v0, :cond_e

    .line 297
    const-wide/16 v0, 0x26c

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->wakeLock(J)V

    .line 298
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->onAutoReset()V

    .line 300
    :cond_e
    return-void
.end method

.method public setEdgeLightningColor(Ljava/lang/String;)V
    .registers 5
    .param p1, "color"    # Ljava/lang/String;

    .line 421
    invoke-virtual {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "edge_lighting_wallpaper_color"

    const/4 v2, -0x2

    invoke-static {v0, v1, p1, v2}, Lcom/infinity/wallpaper/Compat;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    .line 423
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setEdgeLightningColor - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    return-void
.end method
