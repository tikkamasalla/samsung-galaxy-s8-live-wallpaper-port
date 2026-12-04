.class public Lcom/android/systemui/infinity/theme/black/BackgroundBlackSystem;
.super Lcom/android/systemui/infinity/background/BackgroundSystem;
.source "BackgroundBlackSystem.java"


# instance fields
.field private homeBGColor:[[F

.field private homeBGPosition:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 48
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/background/BackgroundSystem;-><init>(Landroid/content/Context;)V

    .line 11
    const/4 v0, 0x5

    new-array v1, v0, [F

    fill-array-data v1, :array_38

    iput-object v1, p0, Lcom/android/systemui/infinity/theme/black/BackgroundBlackSystem;->homeBGPosition:[F

    .line 19
    new-array v0, v0, [[F

    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_46

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_50

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_5a

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_64

    aput-object v2, v0, v1

    new-array v1, v1, [F

    fill-array-data v1, :array_6e

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/android/systemui/infinity/theme/black/BackgroundBlackSystem;->homeBGColor:[[F

    .line 49
    return-void

    :array_38
    .array-data 4
        0x0
        0x44140000    # 592.0f
        0x44b90000    # 1480.0f
        0x450ac000    # 2220.0f
        0x45390000    # 2960.0f
    .end array-data

    :array_46
    .array-data 4
        0x40000000    # 2.0f
        0x40c00000    # 6.0f
        0x42200000    # 40.0f
    .end array-data

    :array_50
    .array-data 4
        0x40c00000    # 6.0f
        0x41700000    # 15.0f
        0x42700000    # 60.0f
    .end array-data

    :array_5a
    .array-data 4
        0x41a00000    # 20.0f
        0x42140000    # 37.0f
        0x42bc0000    # 94.0f
    .end array-data

    :array_64
    .array-data 4
        0x423c0000    # 47.0f
        0x427c0000    # 63.0f
        0x42d60000    # 107.0f
    .end array-data

    :array_6e
    .array-data 4
        0x427c0000    # 63.0f
        0x42940000    # 74.0f
        0x42c40000    # 98.0f
    .end array-data
.end method


# virtual methods
.method public getHomeGradientInputColor()[[F
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/black/BackgroundBlackSystem;->homeBGColor:[[F

    return-object v0
.end method

.method public getHomeGradientInputPosition()[F
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/black/BackgroundBlackSystem;->homeBGPosition:[F

    return-object v0
.end method

.method public getHomeGridentHeight()F
    .registers 2

    .line 44
    const/high16 v0, 0x45390000    # 2960.0f

    return v0
.end method

.method public getTextureLockId()I
    .registers 2

    .line 29
    const v0, 0x7f080358

    return v0
.end method
