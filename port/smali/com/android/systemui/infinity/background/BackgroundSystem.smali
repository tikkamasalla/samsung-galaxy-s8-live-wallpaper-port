.class public abstract Lcom/android/systemui/infinity/background/BackgroundSystem;
.super Ljava/lang/Object;
.source "BackgroundSystem.java"


# instance fields
.field public backgroundHomeAlpha:F

.field backgroundLock:Lcom/android/systemui/infinity/background/TextureBackground;

.field public backgroundLockAlpha:F

.field private colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

.field final context:Landroid/content/Context;

.field gradientBackground:Lcom/android/systemui/infinity/background/GradientBackground;

.field homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field mGlSurfaceView:Landroid/opengl/GLSurfaceView;

.field private textureLock:I

.field private textureProgramLock:Lcom/android/systemui/infinity/common/TextureShaderProgram;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    .line 25
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    .line 38
    iput-object p1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->context:Landroid/content/Context;

    .line 40
    return-void
.end method

.method static synthetic access$000(Lcom/android/systemui/infinity/background/BackgroundSystem;)V
    .registers 1
    .param p0, "x0"    # Lcom/android/systemui/infinity/background/BackgroundSystem;

    .line 17
    invoke-direct {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->invalidate()V

    return-void
.end method

.method private invalidate()V
    .registers 2

    .line 232
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_9

    .line 233
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 235
    :cond_9
    return-void
.end method


# virtual methods
.method public draw([F)V
    .registers 6
    .param p1, "viewProjectionMatrix"    # [F

    .line 206
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_e

    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_e

    .line 207
    return-void

    .line 210
    :cond_e
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2e

    .line 211
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->textureProgramLock:Lcom/android/systemui/infinity/common/TextureShaderProgram;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/common/TextureShaderProgram;->useProgram()V

    .line 212
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->textureProgramLock:Lcom/android/systemui/infinity/common/TextureShaderProgram;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->textureLock:I

    iget v3, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    invoke-virtual {v0, p1, v2, v3}, Lcom/android/systemui/infinity/common/TextureShaderProgram;->setUniforms([FIF)V

    .line 214
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLock:Lcom/android/systemui/infinity/background/TextureBackground;

    iget-object v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->textureProgramLock:Lcom/android/systemui/infinity/common/TextureShaderProgram;

    invoke-virtual {v0, v2}, Lcom/android/systemui/infinity/background/TextureBackground;->bindData(Lcom/android/systemui/infinity/common/TextureShaderProgram;)V

    .line 215
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLock:Lcom/android/systemui/infinity/background/TextureBackground;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/background/TextureBackground;->draw()V

    .line 218
    :cond_2e
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_4c

    .line 219
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/common/ColorShaderProgram;->useProgram()V

    .line 220
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    iget v1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/infinity/common/ColorShaderProgram;->setUniforms([FF)V

    .line 221
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->gradientBackground:Lcom/android/systemui/infinity/background/GradientBackground;

    iget-object v1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/background/GradientBackground;->bindData(Lcom/android/systemui/infinity/common/ColorShaderProgram;)V

    .line 222
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->gradientBackground:Lcom/android/systemui/infinity/background/GradientBackground;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/background/GradientBackground;->draw()V

    .line 225
    :cond_4c
    return-void
.end method

.method public abstract getHomeGradientInputColor()[[F
.end method

.method public abstract getHomeGradientInputPosition()[F
.end method

.method public abstract getHomeGridentHeight()F
.end method

.method public abstract getTextureLockId()I
.end method

.method public hide(I)V
    .registers 5
    .param p1, "flag"    # I

    .line 185
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hide() l : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " , h : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    const/4 v0, 0x0

    if-nez p1, :cond_28

    .line 187
    iput v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    goto :goto_2a

    .line 189
    :cond_28
    iput v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    .line 191
    :goto_2a
    invoke-direct {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->invalidate()V

    .line 192
    return-void
.end method

.method public hideAll()V
    .registers 4

    .line 137
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hideAll() l : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " , h : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_2b

    .line 139
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 141
    :cond_2b
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_37

    .line 144
    iput v1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    .line 145
    invoke-direct {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->invalidate()V

    .line 160
    :cond_37
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_40

    .line 161
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 163
    :cond_40
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_4b

    .line 166
    iput v1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    .line 167
    invoke-direct {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->invalidate()V

    .line 182
    :cond_4b
    return-void
.end method

.method public onSurfaceCreated()V
    .registers 5

    .line 44
    new-instance v0, Lcom/android/systemui/infinity/background/GradientBackground;

    invoke-virtual {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->getHomeGradientInputPosition()[F

    move-result-object v1

    .line 45
    invoke-virtual {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->getHomeGradientInputColor()[[F

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->getHomeGridentHeight()F

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lcom/android/systemui/infinity/background/GradientBackground;-><init>([F[[FF)V

    iput-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->gradientBackground:Lcom/android/systemui/infinity/background/GradientBackground;

    .line 46
    new-instance v0, Lcom/android/systemui/infinity/background/TextureBackground;

    invoke-direct {v0}, Lcom/android/systemui/infinity/background/TextureBackground;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLock:Lcom/android/systemui/infinity/background/TextureBackground;

    .line 47
    new-instance v0, Lcom/android/systemui/infinity/common/TextureShaderProgram;

    iget-object v1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/common/TextureShaderProgram;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->textureProgramLock:Lcom/android/systemui/infinity/common/TextureShaderProgram;

    .line 48
    new-instance v0, Lcom/android/systemui/infinity/common/ColorShaderProgram;

    iget-object v1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/common/ColorShaderProgram;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    .line 49
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->getTextureLockId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/systemui/infinity/common/TextureHelper;->loadTexture(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->textureLock:I

    .line 51
    return-void
.end method

.method public setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V
    .registers 2
    .param p1, "view"    # Landroid/opengl/GLSurfaceView;

    .line 228
    iput-object p1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    .line 229
    return-void
.end method

.method public show(I)V
    .registers 5
    .param p1, "flag"    # I

    .line 195
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "show() l : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " , h : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    const/high16 v0, 0x3f800000    # 1.0f

    if-nez p1, :cond_2a

    .line 197
    iput v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    goto :goto_2c

    .line 199
    :cond_2a
    iput v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    .line 201
    :goto_2c
    invoke-direct {p0}, Lcom/android/systemui/infinity/background/BackgroundSystem;->invalidate()V

    .line 202
    return-void
.end method

.method public showHome()V
    .registers 7

    .line 96
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "showHome() l : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " , h : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const-wide/16 v2, 0x258

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v0, :cond_53

    .line 99
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_37

    .line 100
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 103
    :cond_37
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, v4, v1}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v5, Lcom/android/systemui/infinity/background/BackgroundSystem$3;

    invoke-direct {v5, p0}, Lcom/android/systemui/infinity/background/BackgroundSystem$3;-><init>(Lcom/android/systemui/infinity/background/BackgroundSystem;)V

    .line 104
    invoke-virtual {v0, v5}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 111
    invoke-virtual {v0, v2, v3}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 113
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 115
    :cond_53
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    cmpl-float v0, v0, v4

    if-eqz v0, :cond_7e

    .line 117
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_62

    .line 118
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 121
    :cond_62
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, v1, v4}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/background/BackgroundSystem$4;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/background/BackgroundSystem$4;-><init>(Lcom/android/systemui/infinity/background/BackgroundSystem;)V

    .line 122
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 130
    invoke-virtual {v0, v2, v3}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 131
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 134
    :cond_7e
    return-void
.end method

.method public showLock()V
    .registers 7

    .line 54
    const-string v0, "GalaxyWallpaper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "showLock() l : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " , h : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundHomeAlpha:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const-wide/16 v2, 0x258

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v0, :cond_53

    .line 57
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_37

    .line 58
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 60
    :cond_37
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, v4, v1}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v5, Lcom/android/systemui/infinity/background/BackgroundSystem$1;

    invoke-direct {v5, p0}, Lcom/android/systemui/infinity/background/BackgroundSystem$1;-><init>(Lcom/android/systemui/infinity/background/BackgroundSystem;)V

    .line 61
    invoke-virtual {v0, v5}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 70
    invoke-virtual {v0, v2, v3}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 71
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->homeAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 74
    :cond_53
    iget v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    cmpl-float v0, v0, v4

    if-eqz v0, :cond_7e

    .line 76
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_62

    .line 77
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 79
    :cond_62
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, v1, v4}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/background/BackgroundSystem$2;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/background/BackgroundSystem$2;-><init>(Lcom/android/systemui/infinity/background/BackgroundSystem;)V

    .line 80
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 88
    invoke-virtual {v0, v2, v3}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 90
    iget-object v0, p0, Lcom/android/systemui/infinity/background/BackgroundSystem;->lockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 93
    :cond_7e
    return-void
.end method
