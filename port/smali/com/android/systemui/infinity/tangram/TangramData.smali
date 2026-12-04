.class public Lcom/android/systemui/infinity/tangram/TangramData;
.super Ljava/lang/Object;
.source "TangramData.java"


# instance fields
.field public currentAlpha:F

.field public currentPosition:F

.field public easing:F

.field public index:I

.field public maskId:I

.field public maxX:F

.field public minX:F

.field public pivotX:F

.field public plusHideMoveX:F

.field public plusHideMoveY:F

.field public plusMoveX:F

.field public plusMoveY:F

.field public rotateY:F

.field public showingProgress:F

.field public targetAlpha:F

.field public textureId:I


# direct methods
.method public constructor <init>(I)V
    .registers 3
    .param p1, "index"    # I

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const v0, 0x3dcccccd

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    .line 10
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramData;->currentAlpha:F

    .line 11
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramData;->targetAlpha:F

    .line 16
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveX:F

    .line 17
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveY:F

    .line 19
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 31
    iput p1, p0, Lcom/android/systemui/infinity/tangram/TangramData;->index:I

    .line 32
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramData;->currentAlpha:F

    .line 33
    return-void
.end method
