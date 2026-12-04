.class public Lcom/altamirasoft/glanimationutil/GLCalculateHelper;
.super Ljava/lang/Object;
.source "GLCalculateHelper.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLAnimatorFrameListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;
    }
.end annotation


# instance fields
.field listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLCalculateUpdateListener;",
            ">;"
        }
    .end annotation
.end field

.field mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addListener(Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;)Lcom/altamirasoft/glanimationutil/GLCalculateHelper;
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;

    .line 35
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    .line 38
    :cond_b
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    return-object p0
.end method

.method public addUpdateListener(Lcom/altamirasoft/glanimationutil/GLCalculateUpdateListener;)Lcom/altamirasoft/glanimationutil/GLCalculateHelper;
    .registers 3
    .param p1, "listener"    # Lcom/altamirasoft/glanimationutil/GLCalculateUpdateListener;

    .line 49
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->listeners:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->listeners:Ljava/util/ArrayList;

    .line 53
    :cond_b
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 54
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    :cond_18
    return-object p0
.end method

.method public doFrame()V
    .registers 4

    .line 21
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->listeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_1c

    .line 22
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 23
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/altamirasoft/glanimationutil/GLCalculateUpdateListener;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lcom/altamirasoft/glanimationutil/GLCalculateUpdateListener;->onUpdateCurrentValue(F)V

    .line 22
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 26
    .end local v0    # "i":I
    :cond_1c
    return-void
.end method

.method public start()V
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_1b

    .line 69
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 70
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;

    invoke-interface {v1, p0}, Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;->onCalculateStart(Lcom/altamirasoft/glanimationutil/GLCalculateHelper;)V

    .line 69
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 73
    .end local v0    # "i":I
    :cond_1b
    return-void
.end method

.method public stop()V
    .registers 3

    .line 76
    iget-object v0, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_1b

    .line 77
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 78
    iget-object v1, p0, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;

    invoke-interface {v1, p0}, Lcom/altamirasoft/glanimationutil/GLCalculateHelper$CalculateListener;->onCalculateEnd(Lcom/altamirasoft/glanimationutil/GLCalculateHelper;)V

    .line 77
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 81
    .end local v0    # "i":I
    :cond_1b
    return-void
.end method
