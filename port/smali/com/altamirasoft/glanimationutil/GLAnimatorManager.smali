.class public Lcom/altamirasoft/glanimationutil/GLAnimatorManager;
.super Ljava/lang/Object;
.source "GLAnimatorManager.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLAnimatorFrameListener;
.implements Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;
.implements Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;
.implements Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;


# static fields
.field static instance:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;


# instance fields
.field TAG:Ljava/lang/String;

.field anim:Landroid/animation/ValueAnimator;

.field calculateAnimatorList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLCalculateHelper;",
            ">;"
        }
    .end annotation
.end field

.field easingAnimatorList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLEasingHelper;",
            ">;"
        }
    .end annotation
.end field

.field isPendingStopEasing:Z

.field needKeepUpdate:Z

.field surfaceView:Landroid/opengl/GLSurfaceView;

.field valueAnimatorList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLValueAnimator;",
            ">;"
        }
    .end annotation
.end field

.field visible:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->TAG:Ljava/lang/String;

    .line 23
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->visible:Z

    .line 25
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->isPendingStopEasing:Z

    .line 27
    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->needKeepUpdate:Z

    return-void
.end method

.method public static getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;
    .registers 2

    .line 56
    sget-object v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->instance:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    if-nez v0, :cond_26

    .line 57
    new-instance v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    invoke-direct {v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;-><init>()V

    sput-object v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->instance:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    .line 58
    sget-object v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->instance:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->valueAnimatorList:Ljava/util/ArrayList;

    .line 59
    sget-object v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->instance:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    .line 60
    sget-object v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->instance:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->calculateAnimatorList:Ljava/util/ArrayList;

    .line 62
    :cond_26
    sget-object v0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->instance:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    return-object v0
.end method


# virtual methods
.method public addCalculateFrameListener(Lcom/altamirasoft/glanimationutil/GLCalculateHelper;)V
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    .line 90
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->calculateAnimatorList:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    .line 91
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->calculateAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    :cond_9
    return-void
.end method

.method public addEasingFrameListener(Lcom/altamirasoft/glanimationutil/GLEasingHelper;)V
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 99
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    .line 100
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    :cond_9
    return-void
.end method

.method public addValueAnimFrameListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 67
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->valueAnimatorList:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    .line 68
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->valueAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_9
    return-void
.end method

.method public createCalculateHelper()Lcom/altamirasoft/glanimationutil/GLCalculateHelper;
    .registers 2

    .line 130
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->calculateAnimatorList:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    .line 131
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->calculateAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 134
    :cond_9
    new-instance v0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    invoke-direct {v0}, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;-><init>()V

    .line 135
    .local v0, "helper":Lcom/altamirasoft/glanimationutil/GLCalculateHelper;
    invoke-virtual {p0, v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->addCalculateFrameListener(Lcom/altamirasoft/glanimationutil/GLCalculateHelper;)V

    .line 136
    invoke-virtual {v0, p0}, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->addListener(Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;)Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    .line 137
    return-object v0
.end method

.method public createEasingHelper()Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 2

    .line 115
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    .line 116
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 119
    :cond_9
    new-instance v0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    invoke-direct {v0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;-><init>()V

    .line 120
    .local v0, "helper":Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    invoke-virtual {p0, v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->addEasingFrameListener(Lcom/altamirasoft/glanimationutil/GLEasingHelper;)V

    .line 121
    invoke-virtual {v0, p0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->addListener(Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;)Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 122
    return-object v0
.end method

.method public createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;
    .registers 4
    .param p1, "from"    # F
    .param p2, "to"    # F

    .line 82
    invoke-static {p1, p2}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->ofFloat(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 83
    .local v0, "animator":Lcom/altamirasoft/glanimationutil/GLValueAnimator;
    invoke-virtual {p0, v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->addValueAnimFrameListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V

    .line 84
    invoke-virtual {v0, p0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 85
    return-object v0
.end method

.method public doFrame()V
    .registers 4

    .line 246
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->TAG:Ljava/lang/String;

    const-string v1, "doFrame"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    const/4 v0, 0x0

    move v1, v0

    .local v1, "i":I
    :goto_9
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->valueAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 248
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->valueAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v2}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->doFrame()V

    .line 247
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 250
    .end local v1    # "i":I
    :cond_1f
    move v1, v0

    .restart local v1    # "i":I
    :goto_20
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_36

    .line 251
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    invoke-virtual {v2}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->doFrame()V

    .line 250
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 253
    .end local v1    # "i":I
    :cond_36
    nop

    .local v0, "i":I
    :goto_37
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->calculateAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_4d

    .line 254
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->calculateAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    invoke-virtual {v1}, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->doFrame()V

    .line 253
    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    .line 257
    .end local v0    # "i":I
    :cond_4d
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->surfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_56

    .line 258
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->surfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 260
    :cond_56
    return-void
.end method

.method public onAnimationEnd(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V
    .registers 2
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 270
    invoke-virtual {p0, p1}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->removeValueAnimFrameListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V

    .line 271
    invoke-virtual {p0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->stopIfNoNeedUpdate()V

    .line 272
    return-void
.end method

.method public onAnimationStart(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V
    .registers 2
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 265
    invoke-virtual {p0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->startAnim()V

    .line 266
    return-void
.end method

.method public onCalculateEnd(Lcom/altamirasoft/glanimationutil/GLCalculateHelper;)V
    .registers 3
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    .line 339
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->needKeepUpdate:Z

    .line 340
    invoke-virtual {p0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->stopIfNoNeedUpdate()V

    .line 341
    return-void
.end method

.method public onCalculateStart(Lcom/altamirasoft/glanimationutil/GLCalculateHelper;)V
    .registers 3
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    .line 334
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->needKeepUpdate:Z

    .line 335
    return-void
.end method

.method public onEasingEnd(Lcom/altamirasoft/glanimationutil/GLEasingHelper;)V
    .registers 3
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 292
    iget-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->isPendingStopEasing:Z

    if-eqz v0, :cond_7

    .line 293
    invoke-virtual {p0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->stopIfNoNeedUpdate()V

    .line 295
    :cond_7
    return-void
.end method

.method public onEasingStart(Lcom/altamirasoft/glanimationutil/GLEasingHelper;)V
    .registers 2
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 288
    return-void
.end method

.method public pauseAnim()V
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    .line 213
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->pause()V

    .line 215
    :cond_9
    return-void
.end method

.method public removeValueAnimFrameListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 74
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->valueAnimatorList:Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    .line 75
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->valueAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 77
    :cond_9
    return-void
.end method

.method public setVisible(Z)V
    .registers 3
    .param p1, "visible"    # Z

    .line 36
    iput-boolean p1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->visible:Z

    .line 37
    if-eqz p1, :cond_16

    .line 38
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_27

    .line 39
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 40
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->resume()V

    goto :goto_27

    .line 45
    :cond_16
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_27

    .line 46
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 47
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->pause()V

    .line 51
    :cond_27
    :goto_27
    return-void
.end method

.method public startAnim()V
    .registers 5

    .line 155
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_36

    .line 158
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_4a

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    .line 159
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/altamirasoft/glanimationutil/GLAnimatorManager$1;

    invoke-direct {v2, p0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager$1;-><init>(Lcom/altamirasoft/glanimationutil/GLAnimatorManager;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 167
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/altamirasoft/glanimationutil/GLAnimatorManager$2;

    invoke-direct {v2, p0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager$2;-><init>(Lcom/altamirasoft/glanimationutil/GLAnimatorManager;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 188
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 189
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 190
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 193
    :cond_36
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_44

    .line 194
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->resume()V

    goto :goto_49

    .line 196
    :cond_44
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 198
    :goto_49
    return-void

    :array_4a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public stopIfNoNeedUpdate()V
    .registers 5

    .line 304
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_62

    .line 306
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "needKeepUpdate = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->needKeepUpdate:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    iget-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->needKeepUpdate:Z

    if-eqz v0, :cond_21

    return-void

    .line 311
    :cond_21
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->valueAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2a

    .line 312
    return-void

    .line 316
    :cond_2a
    const/4 v0, 0x1

    .line 317
    .local v0, "needStop":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2c
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_45

    .line 318
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->easingAnimatorList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    iget-boolean v2, v2, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    if-nez v2, :cond_42

    .line 319
    const/4 v0, 0x0

    .line 320
    goto :goto_45

    .line 317
    :cond_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_2c

    .line 324
    .end local v1    # "i":I
    :cond_45
    :goto_45
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "needStop = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    if-eqz v0, :cond_62

    .line 326
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->pause()V

    .line 329
    .end local v0    # "needStop":Z
    :cond_62
    return-void
.end method
