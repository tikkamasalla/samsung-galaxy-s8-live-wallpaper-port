.class Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;
.super Lcom/android/systemui/infinity/OpenGLES2WallpaperService$OpenGLES2Engine;
.source "GalaxyWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/infinity/GalaxyWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GalaxyWallpaperEngine"
.end annotation


# instance fields
.field start:J

.field final synthetic this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;


# direct methods
.method constructor <init>(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 128
    iput-object p1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService$OpenGLES2Engine;-><init>(Lcom/android/systemui/infinity/OpenGLES2WallpaperService;)V

    return-void
.end method

.method private init()V
    .registers 3

    .line 145
    const-string v0, "GalaxyWallpaper"

    const-string v1, "init()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mKeyguardManager:Landroid/app/KeyguardManager;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$200(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Landroid/app/KeyguardManager;

    move-result-object v0

    if-eqz v0, :cond_57

    .line 147
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->isDeviceProvisionedInSettingsDb()Z
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$300(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 148
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mPowerManager:Landroid/os/PowerManager;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$400(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Landroid/os/PowerManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 149
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mKeyguardManager:Landroid/app/KeyguardManager;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$200(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Landroid/app/KeyguardManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-static {}, Lcom/infinity/wallpaper/Compat;->isLockScreenDisabled()Z

    move-result v0

    if-nez v0, :cond_45

    .line 151
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->LOCK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    goto :goto_5c

    .line 153
    :cond_45
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->HOME:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    goto :goto_5c

    .line 156
    :cond_4b
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->BLACK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    goto :goto_5c

    .line 159
    :cond_51
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->HOME:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    goto :goto_5c

    .line 162
    :cond_57
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->HOME:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    .line 164
    :goto_5c
    return-void
.end method

.method private setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V
    .registers 5
    .param p1, "mode"    # Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    .line 167
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$2;->$SwitchMap$com$android$systemui$infinity$GalaxyWallpaperService$Mode:[I

    invoke-virtual {p1}, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_92

    goto :goto_73

    .line 187
    :pswitch_23
    goto :goto_73

    .line 185
    :pswitch_24
    goto :goto_73

    .line 179
    :pswitch_25
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->NONE:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-ne v0, v1, :cond_73

    .line 180
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->HOME_WALLPAPER:I
    invoke-static {}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$600()I

    move-result v1

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->show(I)V
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1000(Lcom/android/systemui/infinity/GalaxyWallpaperService;I)V

    .line 181
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->setHomeParticleAlpha()V
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1200(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V

    goto :goto_73

    .line 170
    :pswitch_3e
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->HOME_WALLPAPER:I
    invoke-static {}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$600()I

    move-result v1

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->hide(I)V
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$700(Lcom/android/systemui/infinity/GalaxyWallpaperService;I)V

    .line 171
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->NONE:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-ne v0, v1, :cond_60

    .line 172
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->LOCK_WALLPAPER:I
    invoke-static {}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$900()I

    move-result v1

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->show(I)V
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1000(Lcom/android/systemui/infinity/GalaxyWallpaperService;I)V

    .line 173
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->setLockParticleAlpha()V
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V

    goto :goto_73

    .line 174
    :cond_60
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->LOCK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-eq v0, v1, :cond_73

    .line 175
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->LOCK_WALLPAPER:I
    invoke-static {}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$900()I

    move-result v1

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->hide(I)V
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$700(Lcom/android/systemui/infinity/GalaxyWallpaperService;I)V

    .line 191
    :cond_73
    :goto_73
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # setter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0, p1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$802(Lcom/android/systemui/infinity/GalaxyWallpaperService;Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    .line 192
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyRenderer;

    move-result-object v0

    if-eqz v0, :cond_8f

    .line 193
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyRenderer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/GalaxyRenderer;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    .line 195
    :cond_8f
    return-void

    nop

    nop

    :pswitch_data_92
    .packed-switch 0x1
        :pswitch_3e
        :pswitch_25
        :pswitch_24
        :pswitch_23
    .end packed-switch
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;
    .registers 11
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "z"    # I
    .param p5, "extras"    # Landroid/os/Bundle;
    .param p6, "resultRequested"    # Z

    invoke-virtual {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->isPreview()Z

    move-result v0

    if-eqz v0, :infinity_real

    const/4 v0, 0x0

    return-object v0

    :infinity_real

    invoke-static {p0, p1}, Lcom/infinity/wallpaper/Compat;->onSystemCommand(Landroid/service/wallpaper/WallpaperService$Engine;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :infinity_notsys

    const/4 v0, 0x0

    return-object v0

    :infinity_notsys

    .line 213
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->isDeviceProvisionedInSettingsDb()Z
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$300(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Z

    move-result v0

    if-eqz v0, :cond_ec

    .line 214
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onCommand action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    const/4 v0, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    sparse-switch v1, :sswitch_data_f0

    goto :goto_5b

    :sswitch_2a
    const-string v1, "AOD_START"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    move v0, v2

    goto :goto_5b

    :sswitch_34
    const-string v1, "WAKE_AOD"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    const/4 v0, 0x2

    goto :goto_5b

    :sswitch_3e
    const-string v1, "SLEEP_LOCK"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    move v0, v3

    goto :goto_5b

    :sswitch_48
    const-string v1, "WAKE_LOCK"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    const/4 v0, 0x3

    goto :goto_5b

    :sswitch_52
    const-string v1, "ACTION_UNLOCK"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    const/4 v0, 0x4

    :cond_5b
    :goto_5b
    packed-switch v0, :pswitch_data_106

    goto/16 :goto_ec

    .line 249
    :pswitch_60
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->useSensor(Z)V
    invoke-static {v0, v2}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1400(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)V

    .line 250
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->HOME:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    .line 251
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->onDeviceUnlocked()V

    goto/16 :goto_ec

    .line 243
    :pswitch_71
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->useSensor(Z)V
    invoke-static {v0, v2}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1400(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)V

    .line 244
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->LOCK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    .line 245
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->onScreenOn()V

    .line 246
    goto :goto_ec

    .line 233
    :pswitch_81
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->AOD:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-eq v0, v1, :cond_95

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->BLACK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-ne v0, v1, :cond_ec

    .line 234
    :cond_95
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->useSensor(Z)V
    invoke-static {v0, v3}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1400(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)V

    .line 235
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->AOD:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-eq v0, v1, :cond_a9

    .line 236
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->AOD:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    .line 238
    :cond_a9
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-virtual {v0, v3}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->resetParticle(Z)V

    goto :goto_ec

    .line 224
    :pswitch_af
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->AOD:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-eq v0, v1, :cond_c3

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->BLACK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-ne v0, v1, :cond_ec

    .line 225
    :cond_c3
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->useSensor(Z)V
    invoke-static {v0, v3}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1400(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)V

    .line 226
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->AOD:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    .line 227
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->onScreenOff()V

    .line 228
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->AOD_OFF_DELAY:J
    invoke-static {}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1600()J

    move-result-wide v1

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->setAODBgOffIntent(J)V
    invoke-static {v0, v1, v2}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1700(Lcom/android/systemui/infinity/GalaxyWallpaperService;J)V

    goto :goto_ec

    .line 218
    :pswitch_dc
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->useSensor(Z)V
    invoke-static {v0, v3}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1400(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)V

    .line 219
    sget-object v0, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->BLACK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    invoke-direct {p0, v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->setMode(Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;)V

    .line 220
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->onScreenBlack()V
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1500(Lcom/android/systemui/infinity/GalaxyWallpaperService;)V

    .line 221
    nop

    .line 255
    :cond_ec
    :goto_ec
    const/4 v0, 0x0

    return-object v0

    nop

    nop

    :sswitch_data_f0
    .sparse-switch
        -0x4a9c6a93 -> :sswitch_52
        -0x4201ad1a -> :sswitch_48
        0x7c1d9b3 -> :sswitch_3e
        0x3fef44bb -> :sswitch_34
        0x67d9f499 -> :sswitch_2a
    .end sparse-switch

    :pswitch_data_106
    .packed-switch 0x0
        :pswitch_dc
        :pswitch_af
        :pswitch_81
        :pswitch_71
        :pswitch_60
    .end packed-switch
.end method

.method public onCreate(Landroid/view/SurfaceHolder;)V
    .registers 5
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    invoke-virtual {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->isPreview()Z

    move-result v0

    if-eqz v0, :infinity_real

    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onCreate(Landroid/view/SurfaceHolder;)V

    return-void

    :infinity_real

    .line 132
    invoke-super {p0, p1}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService$OpenGLES2Engine;->onCreate(Landroid/view/SurfaceHolder;)V

    .line 133
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-super {p0}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService$OpenGLES2Engine;->getGlSurfaceView()Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    move-result-object v1

    # setter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$002(Lcom/android/systemui/infinity/GalaxyWallpaperService;Landroid/opengl/GLSurfaceView;)Landroid/opengl/GLSurfaceView;

    .line 134
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyRenderer;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 135
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyRenderer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;
    invoke-static {v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$000(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Landroid/opengl/GLSurfaceView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/GalaxyRenderer;->setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V

    .line 138
    :cond_23
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-virtual {v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "keyguard"

    .line 139
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 138
    # setter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mKeyguardManager:Landroid/app/KeyguardManager;
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$202(Lcom/android/systemui/infinity/GalaxyWallpaperService;Landroid/app/KeyguardManager;)Landroid/app/KeyguardManager;

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-static {p0, v0}, Lcom/infinity/wallpaper/Compat;->attach(Landroid/service/wallpaper/WallpaperService$Engine;Landroid/content/Context;)V

    .line 141
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->init()V

    .line 142
    return-void
.end method

.method public onOffsetsChanged(FFFFII)V
    .registers 8
    .param p1, "xOffset"    # F
    .param p2, "yOffset"    # F
    .param p3, "xOffsetStep"    # F
    .param p4, "yOffsetStep"    # F
    .param p5, "xPixelOffset"    # I
    .param p6, "yPixelOffset"    # I

    invoke-virtual {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->isPreview()Z

    move-result v0

    if-eqz v0, :infinity_real

    return-void

    :infinity_real

    .line 290
    invoke-super/range {p0 .. p6}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService$OpenGLES2Engine;->onOffsetsChanged(FFFFII)V

    .line 291
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyRenderer;

    move-result-object v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyRenderer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GalaxyRenderer;->requestDrawFrame()V

    .line 292
    :cond_14
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .registers 12
    .param p1, "event"    # Landroid/view/MotionEvent;

    invoke-virtual {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->isPreview()Z

    move-result v0

    if-eqz v0, :infinity_real

    return-void

    :infinity_real

    .line 263
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->AOD:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-eq v0, v1, :cond_7c

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->BLACK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-ne v0, v1, :cond_15

    goto :goto_7c

    .line 267
    :cond_15
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 269
    .local v0, "action":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 270
    .local v1, "rawX":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 272
    .local v2, "rawY":F
    if-nez v0, :cond_36

    .line 273
    iget-object v3, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    iget-object v3, v3, Lcom/android/systemui/infinity/GalaxyWallpaperService;->tracker:Lcom/android/systemui/infinity/util/VelocityTracker;

    invoke-virtual {v3, v1, v2}, Lcom/android/systemui/infinity/util/VelocityTracker;->resetValue(FF)V

    .line 274
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->start:J

    goto :goto_7b

    .line 276
    :cond_36
    const/4 v3, 0x2

    if-ne v0, v3, :cond_41

    .line 277
    iget-object v3, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    iget-object v3, v3, Lcom/android/systemui/infinity/GalaxyWallpaperService;->tracker:Lcom/android/systemui/infinity/util/VelocityTracker;

    invoke-virtual {v3, v1, v2}, Lcom/android/systemui/infinity/util/VelocityTracker;->addHistory(FF)V

    goto :goto_7b

    .line 279
    :cond_41
    const/4 v3, 0x1

    if-ne v0, v3, :cond_7b

    .line 280
    iget-object v3, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    iget-object v3, v3, Lcom/android/systemui/infinity/GalaxyWallpaperService;->tracker:Lcom/android/systemui/infinity/util/VelocityTracker;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Lcom/android/systemui/infinity/util/VelocityTracker;->getLastVelocityX(I)F

    move-result v3

    .line 282
    .local v3, "lastVX":F
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    .line 283
    .local v4, "end":J
    iget-wide v6, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->start:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x50

    cmp-long v6, v6, v8

    if-lez v6, :cond_7b

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3fb33333

    cmpl-float v6, v6, v7

    if-lez v6, :cond_7b

    .line 284
    iget-object v6, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mRenderer:Lcom/android/systemui/infinity/GalaxyRenderer;
    invoke-static {v6}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$100(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyRenderer;

    move-result-object v6

    neg-float v7, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v8

    div-float/2addr v7, v8

    float-to-int v7, v7

    invoke-virtual {v6, v7}, Lcom/android/systemui/infinity/GalaxyRenderer;->onFlick(I)V

    .line 287
    .end local v3    # "lastVX":F
    .end local v4    # "end":J
    :cond_7b
    :goto_7b
    return-void

    .line 264
    .end local v0    # "action":I
    .end local v1    # "rawX":F
    .end local v2    # "rawY":F
    :cond_7c
    :goto_7c
    return-void
.end method

.method public onVisibilityChanged(Z)V
    .registers 5
    .param p1, "visible"    # Z

    invoke-virtual {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->isPreview()Z

    move-result v0

    if-eqz v0, :infinity_real

    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onVisibilityChanged(Z)V

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-static {p0, v0}, Lcom/infinity/wallpaper/Compat;->drawPreview(Landroid/service/wallpaper/WallpaperService$Engine;Landroid/content/Context;)V

    return-void

    :infinity_real

    invoke-static {p0, p1}, Lcom/infinity/wallpaper/Compat;->effectiveVisible(Landroid/service/wallpaper/WallpaperService$Engine;Z)Z

    move-result p1

    .line 199
    invoke-super {p0, p1}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService$OpenGLES2Engine;->onVisibilityChanged(Z)V

    .line 200
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # setter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mVisible:Z
    invoke-static {v0, p1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1302(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)Z

    .line 201
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onVisibilityChanged = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mCurrentMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    .line 202
    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v2}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 201
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    if-eqz p1, :cond_4a

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->HOME:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-eq v0, v1, :cond_43

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mCurrentMode:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;
    invoke-static {v0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$800(Lcom/android/systemui/infinity/GalaxyWallpaperService;)Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    move-result-object v0

    sget-object v1, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->LOCK:Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;

    if-ne v0, v1, :cond_4a

    .line 204
    :cond_43
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    const/4 v1, 0x1

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->useSensor(Z)V
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1400(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)V

    goto :goto_50

    .line 206
    :cond_4a
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    const/4 v1, 0x0

    # invokes: Lcom/android/systemui/infinity/GalaxyWallpaperService;->useSensor(Z)V
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/GalaxyWallpaperService;->access$1400(Lcom/android/systemui/infinity/GalaxyWallpaperService;Z)V

    .line 208
    :goto_50
    return-void
.end method


.method public onDestroy()V
    .registers 2

    invoke-virtual {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->isPreview()Z

    move-result v0

    if-eqz v0, :infinity_real

    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->onDestroy()V

    return-void

    :infinity_real

    invoke-static {p0}, Lcom/infinity/wallpaper/Compat;->detach(Landroid/service/wallpaper/WallpaperService$Engine;)V

    invoke-super {p0}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService$OpenGLES2Engine;->onDestroy()V

    return-void
.end method

.method public onAmbientModeChanged(ZJ)V
    .registers 4

    invoke-static {p0, p1}, Lcom/infinity/wallpaper/Compat;->onAmbientModeChanged(Landroid/service/wallpaper/WallpaperService$Engine;Z)V

    return-void
.end method

.method public onSurfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 6

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-static {p0, v0}, Lcom/infinity/wallpaper/Compat;->drawPreview(Landroid/service/wallpaper/WallpaperService$Engine;Landroid/content/Context;)V

    return-void
.end method

.method public onSurfaceRedrawNeeded(Landroid/view/SurfaceHolder;)V
    .registers 4

    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;

    invoke-static {p0, v0}, Lcom/infinity/wallpaper/Compat;->drawPreview(Landroid/service/wallpaper/WallpaperService$Engine;Landroid/content/Context;)V

    return-void
.end method
