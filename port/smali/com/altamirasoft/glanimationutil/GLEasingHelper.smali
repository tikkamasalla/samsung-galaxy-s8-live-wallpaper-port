.class public Lcom/altamirasoft/glanimationutil/GLEasingHelper;
.super Ljava/lang/Object;
.source "GLEasingHelper.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLAnimatorFrameListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;
    }
.end annotation


# instance fields
.field beforeTime:J

.field currentValue:F

.field easing:F

.field frameRate:F

.field friction:F

.field isPaused:Z

.field isStarted:Z

.field listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLEasingUpdateListener;",
            ">;"
        }
    .end annotation
.end field

.field mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;",
            ">;"
        }
    .end annotation
.end field

.field minDiffer:F

.field now:J

.field spring:F

.field targetValue:F


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const v0, 0x3dcccccd

    iput v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->easing:F

    .line 21
    const v1, 0x3f733333

    iput v1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->friction:F

    .line 22
    iput v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->spring:F

    .line 25
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->minDiffer:F

    .line 26
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isStarted:Z

    .line 27
    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    .line 172
    const/high16 v0, 0x41a00000    # 20.0f

    iput v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->frameRate:F

    .line 45
    const/4 v0, 0x0

    iput v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->targetValue:F

    .line 46
    iput v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->currentValue:F

    .line 47
    return-void
.end method

.method private invalidateData()V
    .registers 7

    .line 181
    iget-wide v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->beforeTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    .line 182
    return-void

    .line 185
    :cond_9
    iget-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    if-eqz v0, :cond_e

    return-void

    .line 188
    :cond_e
    iget-wide v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->now:J

    iget-wide v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->beforeTime:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    iget v1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->frameRate:F

    div-float/2addr v0, v1

    .line 189
    .local v0, "term":F
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1f

    .line 190
    const/high16 v0, 0x3f800000    # 1.0f

    .line 192
    :cond_1f
    iget v1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->targetValue:F

    iget v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->currentValue:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v0

    .line 193
    .local v1, "d":F
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-nez v2, :cond_2b

    return-void

    .line 196
    :cond_2b
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->minDiffer:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_3a

    .line 197
    iget v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->targetValue:F

    iput v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->currentValue:F

    goto :goto_42

    .line 199
    :cond_3a
    iget v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->currentValue:F

    iget v3, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->easing:F

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    iput v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->currentValue:F

    .line 203
    :goto_42
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->listeners:Ljava/util/ArrayList;

    const/4 v3, 0x0

    if-eqz v2, :cond_60

    .line 204
    move v2, v3

    .local v2, "i":I
    :goto_48
    iget-object v4, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_60

    .line 205
    iget-object v4, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/altamirasoft/glanimationutil/GLEasingUpdateListener;

    iget v5, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->currentValue:F

    invoke-interface {v4, v5}, Lcom/altamirasoft/glanimationutil/GLEasingUpdateListener;->onUpdateCurrentValue(F)V

    .line 204
    add-int/lit8 v2, v2, 0x1

    goto :goto_48

    .line 212
    .end local v2    # "i":I
    :cond_60
    iget v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->currentValue:F

    iget v4, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->targetValue:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_6c

    .line 213
    invoke-virtual {p0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->pause()V

    goto :goto_6e

    .line 216
    :cond_6c
    iput-boolean v3, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    .line 219
    :goto_6e
    iget-object v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    if-eqz v2, :cond_8e

    iget-boolean v2, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    if-eqz v2, :cond_8e

    .line 220
    nop

    .local v3, "i":I
    :goto_77
    move v2, v3

    .end local v3    # "i":I
    .restart local v2    # "i":I
    iget-object v3, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_8e

    .line 221
    iget-object v3, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;

    invoke-interface {v3, p0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;->onEasingEnd(Lcom/altamirasoft/glanimationutil/GLEasingHelper;)V

    .line 220
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    goto :goto_77

    .line 225
    .end local v3    # "i":I
    :cond_8e
    return-void
.end method


# virtual methods
.method public addListener(Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;)Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;

    .line 52
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    .line 55
    :cond_b
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    return-object p0
.end method

.method public addUpdateListener(Lcom/altamirasoft/glanimationutil/GLEasingUpdateListener;)Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLEasingUpdateListener;

    .line 70
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->listeners:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->listeners:Ljava/util/ArrayList;

    .line 74
    :cond_b
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 75
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    :cond_18
    return-object p0
.end method

.method public doFrame()V
    .registers 3

    .line 163
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->now:J

    .line 164
    invoke-direct {p0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->invalidateData()V

    .line 165
    iget-wide v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->now:J

    iput-wide v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->beforeTime:J

    .line 167
    return-void
.end method

.method public pause()V
    .registers 2

    .line 157
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    .line 158
    return-void
.end method

.method public setCurrentValue(F)Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 2
    .param p1, "value"    # F

    .line 105
    iput p1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->currentValue:F

    .line 107
    return-object p0
.end method

.method public setEasing(F)Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 2
    .param p1, "value"    # F

    .line 94
    iput p1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->easing:F

    .line 95
    return-object p0
.end method

.method public setMinDiffer(F)Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 2
    .param p1, "value"    # F

    .line 99
    iput p1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->minDiffer:F

    .line 100
    return-object p0
.end method

.method public setTargetValue(F)Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 2
    .param p1, "value"    # F

    .line 123
    iput p1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->targetValue:F

    .line 124
    return-object p0
.end method

.method public setTargetValue(FZ)Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 4
    .param p1, "value"    # F
    .param p2, "forceStart"    # Z

    .line 130
    iput p1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->targetValue:F

    .line 131
    if-eqz p2, :cond_b

    iget-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    if-eqz v0, :cond_b

    .line 132
    invoke-virtual {p0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->start()V

    .line 134
    :cond_b
    return-object p0
.end method

.method public start()V
    .registers 3

    .line 144
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isStarted:Z

    .line 145
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    .line 147
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    if-eqz v1, :cond_25

    iget-boolean v1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->isPaused:Z

    if-eqz v1, :cond_25

    .line 148
    nop

    .local v0, "i":I
    :goto_f
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 149
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;

    invoke-interface {v1, p0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper$EasingListener;->onEasingStart(Lcom/altamirasoft/glanimationutil/GLEasingHelper;)V

    .line 148
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 152
    .end local v0    # "i":I
    :cond_25
    return-void
.end method
