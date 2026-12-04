.class public abstract Lcom/android/systemui/infinity/smoke/SmokeSystem;
.super Ljava/lang/Object;
.source "SmokeSystem.java"


# instance fields
.field private colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

.field context:Landroid/content/Context;

.field handler:Landroid/os/Handler;

.field hideRunnable:Ljava/lang/Runnable;

.field index:I

.field private mGlSurfaceView:Landroid/opengl/GLSurfaceView;

.field showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field public smokeList:[Lcom/android/systemui/infinity/background/GradientBackground;

.field public targetSmokeAlpha:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->index:I

    .line 23
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->targetSmokeAlpha:F

    .line 25
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/android/systemui/infinity/background/GradientBackground;

    iput-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->smokeList:[Lcom/android/systemui/infinity/background/GradientBackground;

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->handler:Landroid/os/Handler;

    .line 29
    new-instance v0, Lcom/android/systemui/infinity/smoke/SmokeSystem$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/smoke/SmokeSystem$1;-><init>(Lcom/android/systemui/infinity/smoke/SmokeSystem;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideRunnable:Ljava/lang/Runnable;

    .line 41
    iput-object p1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->context:Landroid/content/Context;

    .line 43
    return-void
.end method

.method static synthetic access$000(Lcom/android/systemui/infinity/smoke/SmokeSystem;)V
    .registers 1
    .param p0, "x0"    # Lcom/android/systemui/infinity/smoke/SmokeSystem;

    .line 16
    invoke-direct {p0}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->invalidate()V

    return-void
.end method

.method private invalidate()V
    .registers 2

    .line 136
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_9

    .line 137
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 139
    :cond_9
    return-void
.end method


# virtual methods
.method public draw([F)V
    .registers 6
    .param p1, "viewProjectionMatrix"    # [F

    .line 114
    iget v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->targetSmokeAlpha:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    .line 115
    return-void

    .line 117
    :cond_8
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/common/ColorShaderProgram;->useProgram()V

    .line 118
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_e
    iget-object v2, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->smokeList:[Lcom/android/systemui/infinity/background/GradientBackground;

    array-length v2, v2

    if-ge v0, v2, :cond_37

    .line 119
    iget v2, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->index:I

    if-ne v0, v2, :cond_1f

    .line 120
    iget-object v2, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    iget v3, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->targetSmokeAlpha:F

    invoke-virtual {v2, p1, v3}, Lcom/android/systemui/infinity/common/ColorShaderProgram;->setUniforms([FF)V

    goto :goto_24

    .line 123
    :cond_1f
    iget-object v2, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    invoke-virtual {v2, p1, v1}, Lcom/android/systemui/infinity/common/ColorShaderProgram;->setUniforms([FF)V

    .line 126
    :goto_24
    iget-object v2, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->smokeList:[Lcom/android/systemui/infinity/background/GradientBackground;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    invoke-virtual {v2, v3}, Lcom/android/systemui/infinity/background/GradientBackground;->bindData(Lcom/android/systemui/infinity/common/ColorShaderProgram;)V

    .line 127
    iget-object v2, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->smokeList:[Lcom/android/systemui/infinity/background/GradientBackground;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/android/systemui/infinity/background/GradientBackground;->draw()V

    .line 118
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 129
    .end local v0    # "i":I
    :cond_37
    return-void
.end method

.method protected abstract getInputColor()[[[F
.end method

.method protected abstract getInputHeight()F
.end method

.method protected abstract getInputPosition()[[F
.end method

.method public hideSmoke(Z)V
    .registers 5
    .param p1, "withAnimation"    # Z

    .line 86
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 87
    iget v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->targetSmokeAlpha:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_48

    .line 89
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_17

    .line 90
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 92
    :cond_17
    if-eqz p1, :cond_43

    .line 93
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v1}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x269

    .line 94
    invoke-virtual {v0, v1, v2}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineOut33;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineOut33;-><init>()V

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/smoke/SmokeSystem$3;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/smoke/SmokeSystem$3;-><init>(Lcom/android/systemui/infinity/smoke/SmokeSystem;)V

    .line 95
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 103
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    goto :goto_48

    .line 105
    :cond_43
    iput v1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->targetSmokeAlpha:F

    .line 106
    invoke-direct {p0}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->invalidate()V

    .line 110
    :cond_48
    :goto_48
    return-void
.end method

.method public onSurfaceCreated()V
    .registers 9

    .line 47
    invoke-virtual {p0}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->getInputPosition()[[F

    move-result-object v0

    invoke-virtual {v0}, [[F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    .line 48
    .local v0, "inputPosition":[[F
    invoke-virtual {p0}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->getInputColor()[[[F

    move-result-object v1

    invoke-virtual {v1}, [[[F->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[F

    .line 50
    .local v1, "inputColor":[[[F
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_15
    const/4 v3, 0x3

    if-ge v2, v3, :cond_2c

    .line 51
    iget-object v3, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->smokeList:[Lcom/android/systemui/infinity/background/GradientBackground;

    new-instance v4, Lcom/android/systemui/infinity/background/GradientBackground;

    aget-object v5, v0, v2

    aget-object v6, v1, v2

    .line 52
    invoke-virtual {p0}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->getInputHeight()F

    move-result v7

    invoke-direct {v4, v5, v6, v7}, Lcom/android/systemui/infinity/background/GradientBackground;-><init>([F[[FF)V

    aput-object v4, v3, v2

    .line 50
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 54
    .end local v2    # "i":I
    :cond_2c
    new-instance v2, Lcom/android/systemui/infinity/common/ColorShaderProgram;

    iget-object v3, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/android/systemui/infinity/common/ColorShaderProgram;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->colorShaderProgram:Lcom/android/systemui/infinity/common/ColorShaderProgram;

    .line 55
    return-void
.end method

.method public setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V
    .registers 2
    .param p1, "view"    # Landroid/opengl/GLSurfaceView;

    .line 132
    iput-object p1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    .line 133
    return-void
.end method

.method public setIndex(I)V
    .registers 2
    .param p1, "value"    # I

    .line 58
    iput p1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->index:I

    .line 59
    return-void
.end method

.method public showSmoke()V
    .registers 5

    .line 64
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 65
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 68
    :cond_9
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x269

    invoke-virtual {v0, v1, v2}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineOut33;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineOut33;-><init>()V

    .line 69
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/smoke/SmokeSystem$2;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/smoke/SmokeSystem$2;-><init>(Lcom/android/systemui/infinity/smoke/SmokeSystem;)V

    .line 70
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 78
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 80
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 81
    iget-object v0, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideRunnable:Ljava/lang/Runnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 82
    return-void
.end method
