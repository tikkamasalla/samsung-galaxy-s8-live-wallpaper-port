.class public Lcom/android/systemui/infinity/theme/silver/BackgroundSilverSystem;
.super Lcom/android/systemui/infinity/background/BackgroundSystem;
.source "BackgroundSilverSystem.java"


# instance fields
.field private homeBGColor:[[F

.field private homeBGPosition:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 58
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/background/BackgroundSystem;-><init>(Landroid/content/Context;)V

    .line 11
    const/16 v0, 0xa

    new-array v1, v0, [F

    fill-array-data v1, :array_64

    iput-object v1, p0, Lcom/android/systemui/infinity/theme/silver/BackgroundSilverSystem;->homeBGPosition:[F

    .line 24
    new-array v0, v0, [[F

    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_7c

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_86

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_90

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_9a

    aput-object v2, v0, v1

    new-array v2, v1, [F

    fill-array-data v2, :array_a4

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_ae

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_b8

    const/4 v3, 0x6

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_c2

    const/4 v3, 0x7

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_cc

    const/16 v3, 0x8

    aput-object v2, v0, v3

    new-array v1, v1, [F

    fill-array-data v1, :array_d6

    const/16 v2, 0x9

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/android/systemui/infinity/theme/silver/BackgroundSilverSystem;->homeBGColor:[[F

    .line 59
    return-void

    nop

    :array_64
    .array-data 4
        0x0
        0x442a4000    # 681.0f
        0x44568000    # 858.0f
        0x44ade000    # 1391.0f
        0x44e1c000    # 1806.0f
        0x44fba000    # 2013.0f
        0x45053000    # 2131.0f
        0x450e7000    # 2279.0f
        0x451d4000    # 2516.0f
        0x45390000    # 2960.0f
    .end array-data

    :array_7c
    .array-data 4
        0x42a40000    # 82.0f
        0x42ba0000    # 93.0f
        0x42ee0000    # 119.0f
    .end array-data

    :array_86
    .array-data 4
        0x42800000    # 64.0f
        0x42820000    # 65.0f
        0x42b80000    # 92.0f
    .end array-data

    :array_90
    .array-data 4
        0x42800000    # 64.0f
        0x42800000    # 64.0f
        0x42b60000    # 91.0f
    .end array-data

    :array_9a
    .array-data 4
        0x42b20000    # 89.0f
        0x429c0000    # 78.0f
        0x42ce0000    # 103.0f
    .end array-data

    :array_a4
    .array-data 4
        0x42e80000    # 116.0f
        0x42ba0000    # 93.0f
        0x42ce0000    # 103.0f
    .end array-data

    :array_ae
    .array-data 4
        0x42f40000    # 122.0f
        0x42ba0000    # 93.0f
        0x42c80000    # 100.0f
    .end array-data

    :array_b8
    .array-data 4
        0x42ec0000    # 118.0f
        0x42b20000    # 89.0f
        0x42c00000    # 96.0f
    .end array-data

    :array_c2
    .array-data 4
        0x42d80000    # 108.0f
        0x42a40000    # 82.0f
        0x42ac0000    # 86.0f
    .end array-data

    :array_cc
    .array-data 4
        0x42a00000    # 80.0f
        0x426c0000    # 59.0f
        0x42800000    # 64.0f
    .end array-data

    :array_d6
    .array-data 4
        0x41700000    # 15.0f
        0x41100000    # 9.0f
        0x41900000    # 18.0f
    .end array-data
.end method


# virtual methods
.method public getHomeGradientInputColor()[[F
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/silver/BackgroundSilverSystem;->homeBGColor:[[F

    return-object v0
.end method

.method public getHomeGradientInputPosition()[F
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/silver/BackgroundSilverSystem;->homeBGPosition:[F

    return-object v0
.end method

.method public getHomeGridentHeight()F
    .registers 2

    .line 54
    const/high16 v0, 0x45390000    # 2960.0f

    return v0
.end method

.method public getTextureLockId()I
    .registers 2

    .line 39
    const v0, 0x7f08035d

    return v0
.end method
