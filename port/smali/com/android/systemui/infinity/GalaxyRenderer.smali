.class public Lcom/android/systemui/infinity/GalaxyRenderer;
.super Lcom/android/systemui/infinity/GalaxyGyroRenderer;
.source "GalaxyRenderer.java"

# interfaces
.implements Lcom/android/systemui/infinity/GalaxyRendererInterface;


# instance fields
.field private final IMAGE_RATIO:F

.field private final Z_STATIC_DISTANCE:F

.field backgroundScale:F

.field private backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

.field checkScale:F

.field public height:F

.field isPortrait:Z

.field public mAODBgOff:Z

.field public mContext:Landroid/content/Context;

.field private mEasingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

.field public mRatio:F

.field mobileKeyboardScale:F

.field private particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

.field public particleTranslationX:F

.field public particleTranslationY:F

.field public particleTranslationZ:F

.field private final projectionMatrix:[F

.field scaleTriangle:F

.field private smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

.field private tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

.field private theme:Lcom/android/systemui/infinity/theme/ThemeInterface;

.field public trangleScale:F

.field public trangleTranslationX:F

.field public trangleTranslationY:F

.field private final viewMatrix:[F

.field private final viewProjectionMatrix:[F

.field public width:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/infinity/theme/ThemeInterface;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theme"    # Lcom/android/systemui/infinity/theme/ThemeInterface;

    .line 102
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/GalaxyGyroRenderer;-><init>(Landroid/content/Context;)V

    .line 39
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    .line 40
    const v1, 0x40333333

    iput v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->scaleTriangle:F

    .line 41
    const v1, 0x3f75c28f

    iput v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundScale:F

    .line 42
    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mobileKeyboardScale:F

    .line 43
    const v0, 0x3ef913e8

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->IMAGE_RATIO:F

    .line 44
    const v0, -0x3feccccd

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->Z_STATIC_DISTANCE:F

    .line 47
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->isPortrait:Z

    .line 49
    const/16 v0, 0x10

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->projectionMatrix:[F

    .line 50
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    .line 51
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewProjectionMatrix:[F

    .line 59
    const v0, 0x3f5eb852

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->trangleScale:F

    .line 60
    const v0, 0x3cf5c28f

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->trangleTranslationX:F

    .line 61
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->trangleTranslationY:F

    .line 63
    const v1, -0x41570a3d

    iput v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleTranslationX:F

    .line 64
    const v1, -0x41f0a3d7

    iput v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleTranslationY:F

    .line 65
    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleTranslationZ:F

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mAODBgOff:Z

    .line 104
    iput-object p2, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->theme:Lcom/android/systemui/infinity/theme/ThemeInterface;

    .line 105
    iput-object p1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mContext:Landroid/content/Context;

    .line 107
    invoke-interface {p2}, Lcom/android/systemui/infinity/theme/ThemeInterface;->getTangramSystem()Lcom/android/systemui/infinity/tangram/TangramSystem;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    .line 108
    invoke-interface {p2}, Lcom/android/systemui/infinity/theme/ThemeInterface;->getParticleSystem()Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    .line 109
    invoke-interface {p2}, Lcom/android/systemui/infinity/theme/ThemeInterface;->getHomeBackgroundSystem()Lcom/android/systemui/infinity/background/BackgroundSystem;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    .line 110
    invoke-interface {p2}, Lcom/android/systemui/infinity/theme/ThemeInterface;->getSmokeSystem()Lcom/android/systemui/infinity/smoke/SmokeSystem;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    .line 112
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->getEasingHelper()Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mEasingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 114
    return-void
.end method

.method private drawBackground()V
    .registers 19

    .line 224
    move-object/from16 v0, p0

    iget v1, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundScale:F

    iget v2, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    mul-float/2addr v1, v2

    .line 225
    .local v1, "totalBackgroundScale":F
    iget v2, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->mRatio:F

    mul-float/2addr v2, v1

    .line 226
    .local v2, "sw":F
    move v3, v1

    .line 227
    .local v3, "sh":F
    move v4, v3

    .line 228
    .local v4, "ih":F
    const v5, 0x3ef913e8

    mul-float/2addr v5, v4

    .line 229
    .local v5, "iw":F
    div-float v6, v2, v5

    invoke-static {v6}, Lcom/infinity/wallpaper/Compat;->cover(F)F

    move-result v6

    .line 231
    .local v6, "multiple":F
    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 232
    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    const/4 v9, 0x0

    const v10, -0x3feccccd

    invoke-static {v7, v8, v9, v9, v10}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 233
    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    mul-float v9, v5, v6

    mul-float v10, v4, v6

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v7, v8, v9, v10, v11}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    .line 234
    iget-object v12, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewProjectionMatrix:[F

    iget-object v14, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->projectionMatrix:[F

    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    move-object/from16 v16, v7

    invoke-static/range {v12 .. v17}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 236
    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    iget-object v8, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewProjectionMatrix:[F

    invoke-virtual {v7, v8}, Lcom/android/systemui/infinity/background/BackgroundSystem;->draw([F)V

    .line 237
    return-void
.end method

.method private drawParticles()V
    .registers 9

    .line 206
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 208
    iget v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mRatio:F

    const v2, 0x3ef913e8

    div-float/2addr v0, v2

    invoke-static {v0}, Lcom/infinity/wallpaper/Compat;->cover(F)F

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v0, v2

    const v3, 0x3f19999a

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 209
    .local v2, "landScale":F
    iget v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleTranslationX:F

    const v3, 0x3f99999a

    add-float/2addr v0, v3

    .line 211
    .local v0, "leftRight":F
    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-boolean v4, v4, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->isRight:Z

    if-nez v4, :cond_24

    .line 212
    iget v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleTranslationX:F

    add-float/2addr v3, v4

    neg-float v0, v3

    .line 215
    :cond_24
    iget-object v3, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    iget v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    mul-float/2addr v4, v0

    mul-float/2addr v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    iget v6, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleTranslationY:F

    add-float/2addr v5, v6

    iget v6, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    mul-float/2addr v5, v6

    const/high16 v6, -0x3f600000    # -5.0f

    iget v7, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleTranslationZ:F

    add-float/2addr v6, v7

    invoke-static {v3, v1, v4, v5, v6}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 217
    iget-object v3, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    iget v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    mul-float/2addr v4, v2

    iget v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    mul-float/2addr v5, v2

    const/high16 v6, 0x40000000    # 2.0f

    iget v7, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    mul-float/2addr v6, v7

    invoke-static {v3, v1, v4, v5, v6}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    .line 218
    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v3, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewProjectionMatrix:[F

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->projectionMatrix:[F

    invoke-virtual {v1, v3, v4, v5}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->draw([F[F[F)V

    .line 220
    return-void
.end method

.method private drawSmoke()V
    .registers 19

    .line 188
    move-object/from16 v0, p0

    iget v1, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundScale:F

    iget v2, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    mul-float/2addr v1, v2

    .line 189
    .local v1, "totalBackgroundScale":F
    iget v2, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->mRatio:F

    mul-float/2addr v2, v1

    .line 190
    .local v2, "sw":F
    move v3, v1

    .line 191
    .local v3, "sh":F
    move v4, v3

    .line 192
    .local v4, "ih":F
    const v5, 0x3ef913e8

    mul-float/2addr v5, v4

    .line 193
    .local v5, "iw":F
    div-float v6, v2, v5

    invoke-static {v6}, Lcom/infinity/wallpaper/Compat;->cover(F)F

    move-result v6

    .line 196
    .local v6, "multiple":F
    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 197
    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    const/4 v9, 0x0

    const v10, -0x3feccccd

    invoke-static {v7, v8, v9, v9, v10}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 198
    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    mul-float v9, v5, v6

    mul-float v10, v4, v6

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v7, v8, v9, v10, v11}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    .line 199
    iget-object v12, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewProjectionMatrix:[F

    iget-object v14, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->projectionMatrix:[F

    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    move-object/from16 v16, v7

    invoke-static/range {v12 .. v17}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 201
    iget-object v7, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    iget-object v8, v0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewProjectionMatrix:[F

    invoke-virtual {v7, v8}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->draw([F)V

    .line 202
    return-void
.end method

.method private drawTriangle()V
    .registers 10

    .line 240
    iget v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->scaleTriangle:F

    iget v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->checkScale:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->trangleScale:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mobileKeyboardScale:F

    mul-float/2addr v0, v1

    .line 241
    .local v0, "scale":F
    iget-object v2, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-object v3, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewProjectionMatrix:[F

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->viewMatrix:[F

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->projectionMatrix:[F

    iget v7, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->trangleTranslationX:F

    iget v8, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->trangleTranslationY:F

    move v6, v0

    invoke-virtual/range {v2 .. v8}, Lcom/android/systemui/infinity/tangram/TangramSystem;->draw([F[F[FFFF)V

    .line 243
    return-void
.end method

.method private isMobileKeyboardCovered()Z
    .registers 5

    .line 156
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 157
    .local v0, "conf":Landroid/content/res/Configuration;
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_17

    .line 158
    const-string v1, "GalaxyWallpaper"

    const-string v3, "mobileKeyboard is coverd"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    return v2

    .line 161
    :cond_17
    const/4 v1, 0x0

    return v1
.end method


# virtual methods
.method public beginSensing()V
    .registers 2

    .line 393
    invoke-super {p0}, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->beginSensing()V

    .line 394
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mEasingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    if-eqz v0, :cond_c

    .line 395
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mEasingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->start()V

    .line 397
    :cond_c
    return-void
.end method

.method public hide(I)V
    .registers 3
    .param p1, "flag"    # I

    .line 369
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/background/BackgroundSystem;->hide(I)V

    .line 370
    return-void
.end method

.method public onAODBgOff()V
    .registers 3

    .line 355
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideSmoke(Z)V

    .line 356
    iput-boolean v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mAODBgOff:Z

    .line 357
    return-void
.end method

.method public onAutoReset()V
    .registers 8

    .line 339
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-boolean v0, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->isRight:Z

    const-wide/16 v1, 0xa

    const/16 v3, 0xa

    if-eqz v0, :cond_1f

    .line 340
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v4, v4, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentAutoResetRotateValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v5, v5, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentAutoResetRotateValue:F

    .line 341
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v6

    mul-int/2addr v3, v6

    int-to-float v3, v3

    add-float/2addr v5, v3

    .line 340
    invoke-virtual {v0, v4, v5, v1, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeAutoResetRotateValue(FFJ)V

    goto :goto_33

    .line 343
    :cond_1f
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v4, v4, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentAutoResetRotateValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v5, v5, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentAutoResetRotateValue:F

    .line 344
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v6

    mul-int/2addr v3, v6

    int-to-float v3, v3

    sub-float/2addr v5, v3

    .line 343
    invoke-virtual {v0, v4, v5, v1, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeAutoResetRotateValue(FFJ)V

    .line 347
    :goto_33
    iget-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mAODBgOff:Z

    if-nez v0, :cond_49

    .line 348
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    mul-double/2addr v1, v3

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->setIndex(I)V

    .line 349
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showSmoke()V

    .line 351
    :cond_49
    return-void
.end method

.method protected onChangeGyroData([F)V
    .registers 5
    .param p1, "data"    # [F

    .line 77
    const/4 v0, 0x1

    aget v0, p1, v0

    .line 78
    .local v0, "value":F
    iget-boolean v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->isPortrait:Z

    if-nez v1, :cond_a

    .line 79
    const/4 v1, 0x0

    aget v0, p1, v1

    .line 82
    :cond_a
    const/high16 v1, -0x40800000    # -1.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_12

    .line 83
    const/high16 v0, -0x40800000    # -1.0f

    .line 85
    :cond_12
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1a

    .line 86
    const/high16 v0, 0x3f800000    # 1.0f

    .line 88
    :cond_1a
    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    if-eqz v1, :cond_23

    .line 89
    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    invoke-virtual {v1, v0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->setGyroMovement(F)V

    .line 92
    :cond_23
    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    if-eqz v1, :cond_2f

    .line 93
    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setCurrentGyroValue(F)V

    .line 95
    :cond_2f
    return-void
.end method

.method public onCreate()V
    .registers 1

    .line 99
    return-void
.end method

.method public onDestroy()V
    .registers 1

    .line 184
    return-void
.end method

.method public onDeviceUnlocked()V
    .registers 7

    .line 309
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->hide(Z)V

    .line 310
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideSmoke(Z)V

    .line 311
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-boolean v0, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->isRight:Z

    const-wide/16 v1, 0x7d0

    const/high16 v3, 0x41200000    # 10.0f

    if-eqz v0, :cond_24

    .line 312
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v4, v4, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentDeviceUnlockRotateValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v5, v5, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentDeviceUnlockRotateValue:F

    add-float/2addr v5, v3

    invoke-virtual {v0, v4, v5, v1, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeDeviceUnlockRotateValue(FFJ)V

    goto :goto_32

    .line 316
    :cond_24
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v4, v4, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentDeviceUnlockRotateValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v5, v5, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentDeviceUnlockRotateValue:F

    sub-float/2addr v5, v3

    invoke-virtual {v0, v4, v5, v1, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeDeviceUnlockRotateValue(FFJ)V

    .line 320
    :goto_32
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleAlphaValue:F

    const/high16 v2, 0x3f000000    # 0.5f

    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeParticleAlpha(FFJ)V

    .line 321
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticlePlusAlphaValue:F

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeParticlePlusAlpha(FFJ)V

    .line 323
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->rotateDegreeHome:F

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setMaxRotateDegreeValue(F)V

    .line 324
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->makePaticleSmall()V

    .line 325
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->showHome()V

    .line 327
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 5
    .param p1, "gl10"    # Ljavax/microedition/khronos/opengles/GL10;

    .line 166
    invoke-super {p0, p1}, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 170
    const/16 v0, 0x4000

    invoke-static {v0}, Landroid/opengl/GLES30;->glClear(I)V

    .line 172
    const/16 v0, 0x302

    const/16 v1, 0x303

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 173
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyRenderer;->drawBackground()V

    .line 174
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyRenderer;->drawSmoke()V

    .line 175
    const/4 v2, 0x1

    invoke-static {v2, v1}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 176
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyRenderer;->drawTriangle()V

    .line 177
    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 178
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyRenderer;->drawParticles()V

    invoke-static {}, Lcom/infinity/wallpaper/Compat;->checkGl()V

    .line 180
    return-void
.end method

.method public onFlick(I)V
    .registers 7
    .param p1, "direction"    # I

    .line 331
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentFlickValue:F

    iget-object v2, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v2, v2, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentFlickValue:F

    const/16 v3, 0xa

    mul-int/2addr v3, p1

    int-to-float v3, v3

    add-float/2addr v2, v3

    const-wide/16 v3, 0x7d0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeFlickValue(FFJ)V

    .line 333
    return-void
.end method

.method public onScreenBlack()V
    .registers 3

    .line 299
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->pauseAnim()V

    .line 300
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideSmoke(Z)V

    .line 301
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->hideParticles()V

    .line 302
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->hide(Z)V

    .line 303
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->hideAll()V

    .line 304
    return-void
.end method

.method public onScreenOff(Z)V
    .registers 9
    .param p1, "withSmoke"    # Z

    .line 274
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->pauseAnim()V

    .line 275
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->hide(Z)V

    .line 277
    if-eqz p1, :cond_14

    .line 278
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showSmoke()V

    .line 281
    :cond_14
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-boolean v0, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->isRight:Z

    const-wide/16 v2, 0x7d0

    const/high16 v4, 0x41200000    # 10.0f

    if-eqz v0, :cond_2d

    .line 282
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v5, v5, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOffRotateValue:F

    iget-object v6, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v6, v6, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOffRotateValue:F

    add-float/2addr v6, v4

    invoke-virtual {v0, v5, v6, v2, v3}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeOffRotateValue(FFJ)V

    goto :goto_3b

    .line 284
    :cond_2d
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v5, v5, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOffRotateValue:F

    iget-object v6, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v6, v6, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOffRotateValue:F

    sub-float/2addr v6, v4

    invoke-virtual {v0, v5, v6, v2, v3}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeOffRotateValue(FFJ)V

    .line 286
    :goto_3b
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->makePaticleBig()V

    .line 287
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v2, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v2, v2, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleAlphaValue:F

    const v3, 0x3f4ccccd

    const-wide/16 v4, 0x3e8

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeParticleAlpha(FFJ)V

    .line 288
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v2, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v2, v2, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticlePlusAlphaValue:F

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeParticlePlusAlpha(FFJ)V

    .line 290
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v2, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v2, v2, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->rotateDegreeAod:F

    invoke-virtual {v0, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setMaxRotateDegreeValue(F)V

    .line 292
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->hideAll()V

    .line 293
    iput-boolean v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mAODBgOff:Z

    .line 295
    return-void
.end method

.method public onScreenOn(Z)V
    .registers 8
    .param p1, "withSmoke"    # Z

    .line 248
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->startAnim()V

    .line 249
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->show(Z)V

    .line 251
    if-eqz p1, :cond_14

    .line 252
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideSmoke(Z)V

    .line 255
    :cond_14
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->rotateDegreeLock:F

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setMaxRotateDegreeValue(F)V

    .line 256
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-boolean v0, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->isRight:Z

    const-wide/16 v1, 0x7d0

    const/high16 v3, 0x41200000    # 10.0f

    if-eqz v0, :cond_36

    .line 257
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v4, v4, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOnRotateValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v5, v5, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOnRotateValue:F

    add-float/2addr v5, v3

    invoke-virtual {v0, v4, v5, v1, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeOnRotateValue(FFJ)V

    goto :goto_44

    .line 260
    :cond_36
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v4, v4, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOnRotateValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v5, v5, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOnRotateValue:F

    sub-float/2addr v5, v3

    invoke-virtual {v0, v4, v5, v1, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeOnRotateValue(FFJ)V

    .line 263
    :goto_44
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleAlphaValue:F

    const v2, 0x3f4ccccd

    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeParticleAlpha(FFJ)V

    .line 264
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticlePlusAlphaValue:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeParticlePlusAlpha(FFJ)V

    .line 266
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->showLock()V

    .line 268
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->makePaticleSmall()V

    .line 269
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .registers 9
    .param p1, "gl10"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 134
    invoke-super {p0, p1, p2, p3}, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 135
    const-string v0, "GalaxyWallpaper"

    const-string/jumbo v1, "onSurfaceChanged()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    const/4 v0, 0x0

    invoke-static {v0, v0, p2, p3}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 137
    if-ge p2, p3, :cond_13

    const/4 v0, 0x1

    nop

    :cond_13
    iput-boolean v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->isPortrait:Z

    .line 138
    int-to-float v0, p2

    int-to-float v1, p3

    div-float/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mRatio:F

    .line 139
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->projectionMatrix:[F

    const/high16 v1, 0x42340000    # 45.0f

    iget v2, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mRatio:F

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v4, v3}, Lcom/android/systemui/infinity/common/MatrixHelper;->perspectiveM([FFFFF)V

    .line 140
    int-to-float v0, p2

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->width:F

    .line 141
    int-to-float v0, p3

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->height:F

    .line 143
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    if-eqz v0, :cond_36

    .line 144
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0, p2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setParticleSizeDegree(I)V

    .line 147
    :cond_36
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyRenderer;->isMobileKeyboardCovered()Z

    move-result v0

    if-eqz v0, :cond_42

    .line 148
    const v0, 0x3fb33333

    iput v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mobileKeyboardScale:F

    goto :goto_44

    .line 150
    :cond_42
    iput v4, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mobileKeyboardScale:F

    .line 153
    :goto_44
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .registers 4
    .param p1, "gl10"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "eglConfig"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .line 119
    invoke-super {p0, p1, p2}, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 121
    const/4 v0, 0x0

    invoke-static {v0, v0, v0, v0}, Landroid/opengl/GLES30;->glClearColor(FFFF)V

    .line 123
    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES30;->glEnable(I)V

    .line 125
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->onSurfaceCreated()V

    .line 126
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->onSurfaceCreated()V

    .line 127
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->onSurfaceCreated()V

    .line 128
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->onSurfaceCreated()V

    .line 130
    return-void
.end method

.method public pauseSensing()V
    .registers 3

    .line 400
    invoke-super {p0}, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->pauseSensing()V

    .line 401
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mEasingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    if-eqz v0, :cond_1e

    .line 402
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mEasingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentGyroValue:F

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->setTargetValue(F)Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 403
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mEasingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    iget-object v1, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iget v1, v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentGyroValue:F

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->setCurrentValue(F)Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 404
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->mEasingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->pause()V

    .line 406
    :cond_1e
    return-void
.end method

.method public requestDrawFrame()V
    .registers 2

    .line 409
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 410
    :cond_7
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->doFrame()V

    .line 411
    return-void
.end method

.method public setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V
    .registers 3
    .param p1, "view"    # Landroid/opengl/GLSurfaceView;

    .line 361
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V

    .line 362
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->smokeSystem:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V

    .line 363
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/background/BackgroundSystem;->setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V

    .line 364
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V

    .line 365
    return-void
.end method

.method public setHomeParticleAlpha()V
    .registers 3

    .line 382
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setParticleAlpha(F)V

    .line 383
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setParticlePlusAlpha(F)V

    .line 384
    return-void
.end method

.method public setLockParticleAlpha()V
    .registers 3

    .line 388
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setParticleAlpha(F)V

    .line 389
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->particleSystem:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->setParticlePlusAlpha(F)V

    .line 390
    return-void
.end method

.method public show(I)V
    .registers 4
    .param p1, "flag"    # I

    .line 374
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->backgroundSystem:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/background/BackgroundSystem;->show(I)V

    .line 375
    const/4 v0, 0x1

    if-ne p1, v0, :cond_e

    .line 376
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyRenderer;->tangramSystem:Lcom/android/systemui/infinity/tangram/TangramSystem;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->show(Z)V

    .line 378
    :cond_e
    return-void
.end method
