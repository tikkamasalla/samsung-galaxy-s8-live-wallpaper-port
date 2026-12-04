.class public Lcom/android/systemui/infinity/theme/blue/BackgroundBlueSystem;
.super Lcom/android/systemui/infinity/background/BackgroundSystem;
.source "BackgroundBlueSystem.java"


# instance fields
.field private homeBGColor:[[F

.field private homeBGPosition:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 50
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/background/BackgroundSystem;-><init>(Landroid/content/Context;)V

    .line 11
    const/4 v0, 0x6

    new-array v1, v0, [F

    fill-array-data v1, :array_40

    iput-object v1, p0, Lcom/android/systemui/infinity/theme/blue/BackgroundBlueSystem;->homeBGPosition:[F

    .line 20
    new-array v0, v0, [[F

    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_50

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_5a

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_64

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_6e

    aput-object v2, v0, v1

    new-array v2, v1, [F

    fill-array-data v2, :array_78

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v1, v1, [F

    fill-array-data v1, :array_82

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/android/systemui/infinity/theme/blue/BackgroundBlueSystem;->homeBGColor:[[F

    .line 51
    return-void

    :array_40
    .array-data 4
        0x0
        0x44390000    # 740.0f
        0x44b90000    # 1480.0f
        0x450ac000    # 2220.0f
        0x45268000    # 2664.0f
        0x45390000    # 2960.0f
    .end array-data

    :array_50
    .array-data 4
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
    .end array-data

    :array_5a
    .array-data 4
        0x40000000    # 2.0f
        0x41c00000    # 24.0f
        0x42840000    # 66.0f
    .end array-data

    :array_64
    .array-data 4
        0x41b00000    # 22.0f
        0x42920000    # 73.0f
        0x430a0000    # 138.0f
    .end array-data

    :array_6e
    .array-data 4
        0x428e0000    # 71.0f
        0x42d60000    # 107.0f
        0x431d0000    # 157.0f
    .end array-data

    :array_78
    .array-data 4
        0x42a40000    # 82.0f
        0x42c80000    # 100.0f
        0x43050000    # 133.0f
    .end array-data

    :array_82
    .array-data 4
        0x42500000    # 52.0f
        0x428e0000    # 71.0f
        0x42d00000    # 104.0f
    .end array-data
.end method


# virtual methods
.method public getHomeGradientInputColor()[[F
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/blue/BackgroundBlueSystem;->homeBGColor:[[F

    return-object v0
.end method

.method public getHomeGradientInputPosition()[F
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/blue/BackgroundBlueSystem;->homeBGPosition:[F

    return-object v0
.end method

.method public getHomeGridentHeight()F
    .registers 2

    .line 46
    const/high16 v0, 0x45390000    # 2960.0f

    return v0
.end method

.method public getTextureLockId()I
    .registers 2

    .line 31
    const v0, 0x7f080359

    return v0
.end method
