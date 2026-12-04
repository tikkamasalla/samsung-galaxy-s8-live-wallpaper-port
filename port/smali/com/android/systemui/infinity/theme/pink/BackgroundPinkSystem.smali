.class public Lcom/android/systemui/infinity/theme/pink/BackgroundPinkSystem;
.super Lcom/android/systemui/infinity/background/BackgroundSystem;
.source "BackgroundPinkSystem.java"


# instance fields
.field private homeBGColor:[[F

.field private homeBGPosition:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 52
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/background/BackgroundSystem;-><init>(Landroid/content/Context;)V

    .line 11
    const/4 v0, 0x7

    new-array v1, v0, [F

    fill-array-data v1, :array_48

    iput-object v1, p0, Lcom/android/systemui/infinity/theme/pink/BackgroundPinkSystem;->homeBGPosition:[F

    .line 21
    new-array v0, v0, [[F

    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_5a

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_64

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_6e

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_78

    aput-object v2, v0, v1

    new-array v2, v1, [F

    fill-array-data v2, :array_82

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_8c

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v1, v1, [F

    fill-array-data v1, :array_96

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/android/systemui/infinity/theme/pink/BackgroundPinkSystem;->homeBGColor:[[F

    .line 53
    return-void

    :array_48
    .array-data 4
        0x0
        0x44318000    # 710.0f
        0x44ade000    # 1391.0f
        0x44f08000    # 1924.0f
        0x45018000    # 2072.0f
        0x450ac000    # 2220.0f
        0x45390000    # 2960.0f
    .end array-data

    :array_5a
    .array-data 4
        0x41400000    # 12.0f
        0x41700000    # 15.0f
        0x41900000    # 18.0f
    .end array-data

    :array_64
    .array-data 4
        0x425c0000    # 55.0f
        0x42700000    # 60.0f
        0x42b00000    # 88.0f
    .end array-data

    :array_6e
    .array-data 4
        0x430a0000    # 138.0f
        0x42c40000    # 98.0f
        0x42ec0000    # 118.0f
    .end array-data

    :array_78
    .array-data 4
        0x432c0000    # 172.0f
        0x43060000    # 134.0f
        0x42fa0000    # 125.0f
    .end array-data

    :array_82
    .array-data 4
        0x432c0000    # 172.0f
        0x43060000    # 134.0f
        0x42fa0000    # 125.0f
    .end array-data

    :array_8c
    .array-data 4
        0x43290000    # 169.0f
        0x43030000    # 131.0f
        0x42f60000    # 123.0f
    .end array-data

    :array_96
    .array-data 4
        0x43150000    # 149.0f
        0x42e20000    # 113.0f
        0x42da0000    # 109.0f
    .end array-data
.end method


# virtual methods
.method public getHomeGradientInputColor()[[F
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/pink/BackgroundPinkSystem;->homeBGColor:[[F

    return-object v0
.end method

.method public getHomeGradientInputPosition()[F
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/pink/BackgroundPinkSystem;->homeBGPosition:[F

    return-object v0
.end method

.method public getHomeGridentHeight()F
    .registers 2

    .line 48
    const/high16 v0, 0x45390000    # 2960.0f

    return v0
.end method

.method public getTextureLockId()I
    .registers 2

    .line 33
    const v0, 0x7f08035c

    return v0
.end method
