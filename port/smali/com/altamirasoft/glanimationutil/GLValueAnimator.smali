.class public Lcom/altamirasoft/glanimationutil/GLValueAnimator;
.super Ljava/lang/Object;
.source "GLValueAnimator.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLAnimatorFrameListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;,
        Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;
    }
.end annotation


# instance fields
.field currentValue:F

.field duration:J

.field fromValue:F

.field interpolator:Landroid/animation/TimeInterpolator;

.field isCanceled:Z

.field isFinished:Z

.field isStarted:Z

.field mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;",
            ">;"
        }
    .end annotation
.end field

.field mStartTime:J

.field mUpdateListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;",
            ">;"
        }
    .end annotation
.end field

.field startDelay:J

.field toValue:F


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    .line 64
    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mUpdateListeners:Ljava/util/ArrayList;

    .line 69
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isStarted:Z

    .line 70
    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isFinished:Z

    .line 71
    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isCanceled:Z

    return-void
.end method

.method private interpolator(FFFF)F
    .registers 9
    .param p1, "startPos"    # F
    .param p2, "endPos"    # F
    .param p3, "totalTime"    # F
    .param p4, "currTime"    # F

    .line 164
    div-float v0, p4, p3

    .line 165
    .local v0, "currentPercent":F
    cmpg-float v1, p3, p4

    if-gtz v1, :cond_8

    .line 166
    const/high16 v0, 0x3f800000    # 1.0f

    .line 168
    :cond_8
    const/4 v1, 0x0

    .line 169
    .local v1, "result":F
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->interpolator:Landroid/animation/TimeInterpolator;

    if-nez v2, :cond_12

    .line 170
    sub-float v2, p2, p1

    mul-float/2addr v2, v0

    add-float/2addr v2, p1

    .end local v1    # "result":F
    .local v2, "result":F
    :goto_11
    goto :goto_1d

    .line 173
    .end local v2    # "result":F
    .restart local v1    # "result":F
    :cond_12
    sub-float v2, p2, p1

    iget-object v3, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->interpolator:Landroid/animation/TimeInterpolator;

    invoke-interface {v3, v0}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v2, p1

    goto :goto_11

    .line 175
    .end local v1    # "result":F
    .restart local v2    # "result":F
    :goto_1d
    return v2
.end method

.method public static ofFloat(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;
    .registers 3
    .param p0, "fromValue"    # F
    .param p1, "toValue"    # F

    .line 86
    new-instance v0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-direct {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;-><init>()V

    .line 87
    .local v0, "anim":Lcom/altamirasoft/glanimationutil/GLValueAnimator;
    iput p0, v0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->fromValue:F

    .line 88
    iput p1, v0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->toValue:F

    .line 89
    return-object v0
.end method


# virtual methods
.method public addListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;

    .line 96
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    .line 99
    :cond_b
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    return-object p0
.end method

.method public addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;

    .line 106
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mUpdateListeners:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mUpdateListeners:Ljava/util/ArrayList;

    .line 109
    :cond_b
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mUpdateListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    return-object p0
.end method

.method public doFrame()V
    .registers 8

    .line 182
    iget-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isFinished:Z

    if-eqz v0, :cond_5

    .line 183
    return-void

    .line 185
    :cond_5
    iget-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isStarted:Z

    if-nez v0, :cond_a

    .line 186
    return-void

    .line 188
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mStartTime:J

    sub-long/2addr v0, v2

    .line 189
    .local v0, "mTime":J
    iget-wide v2, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->startDelay:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_52

    .line 191
    const/4 v2, 0x0

    .line 192
    .local v2, "isWillFinish":Z
    iget-wide v3, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->startDelay:J

    sub-long/2addr v0, v3

    .line 193
    iget v3, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->fromValue:F

    iget v4, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->toValue:F

    iget-wide v5, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->duration:J

    long-to-float v5, v5

    long-to-float v6, v0

    invoke-direct {p0, v3, v4, v5, v6}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->interpolator(FFFF)F

    move-result v3

    iput v3, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->currentValue:F

    .line 195
    iget v3, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->currentValue:F

    iget v4, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->toValue:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_32

    .line 196
    const/4 v2, 0x1

    .line 200
    :cond_32
    iget-object v3, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mUpdateListeners:Ljava/util/ArrayList;

    if-eqz v3, :cond_4d

    .line 201
    iget-object v3, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mUpdateListeners:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 202
    .local v3, "numListeners":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3d
    if-ge v4, v3, :cond_4d

    .line 203
    iget-object v5, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mUpdateListeners:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;

    invoke-interface {v5, p0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;->onAnimationUpdate(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V

    .line 202
    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    .line 207
    .end local v3    # "numListeners":I
    .end local v4    # "i":I
    :cond_4d
    if-eqz v2, :cond_52

    .line 208
    invoke-virtual {p0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 212
    .end local v2    # "isWillFinish":Z
    :cond_52
    return-void
.end method

.method public end()V
    .registers 3

    .line 135
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isFinished:Z

    .line 136
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isStarted:Z

    .line 138
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    if-eqz v1, :cond_21

    .line 139
    nop

    .local v0, "i":I
    :goto_b
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 140
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;

    invoke-interface {v1, p0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;->onAnimationEnd(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V

    .line 139
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 143
    .end local v0    # "i":I
    :cond_21
    return-void
.end method

.method public getCurrentValue()F
    .registers 2

    .line 215
    iget v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->currentValue:F

    return v0
.end method

.method public setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;
    .registers 3
    .param p1, "duration"    # J

    .line 229
    iput-wide p1, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->duration:J

    .line 230
    return-object p0
.end method

.method public setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;
    .registers 2
    .param p1, "interpolator"    # Landroid/animation/TimeInterpolator;

    .line 157
    iput-object p1, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->interpolator:Landroid/animation/TimeInterpolator;

    .line 158
    return-object p0
.end method

.method public start()V
    .registers 3

    .line 120
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mStartTime:J

    .line 121
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isStarted:Z

    .line 122
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isFinished:Z

    .line 123
    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->isCanceled:Z

    .line 125
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    if-eqz v1, :cond_29

    .line 126
    nop

    .local v0, "i":I
    :goto_13
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 127
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;

    invoke-interface {v1, p0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorListener;->onAnimationStart(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V

    .line 126
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 130
    .end local v0    # "i":I
    :cond_29
    return-void
.end method
