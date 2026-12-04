.class public Lcom/android/systemui/infinity/theme/gold/BackgroundGoldSystem;
.super Lcom/android/systemui/infinity/background/BackgroundSystem;
.source "BackgroundGoldSystem.java"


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

    iput-object v1, p0, Lcom/android/systemui/infinity/theme/gold/BackgroundGoldSystem;->homeBGPosition:[F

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

    iput-object v0, p0, Lcom/android/systemui/infinity/theme/gold/BackgroundGoldSystem;->homeBGColor:[[F

    .line 51
    return-void

    :array_40
    .array-data 4
        0x0
        0x43de0000    # 444.0f
        0x44854000    # 1066.0f
        0x45036000    # 2102.0f
        0x450e7000    # 2279.0f
        0x45390000    # 2960.0f
    .end array-data

    :array_50
    .array-data 4
        0x41200000    # 10.0f
        0x41100000    # 9.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_5a
    .array-data 4
        0x42640000    # 57.0f
        0x42040000    # 33.0f
        0x42740000    # 61.0f
    .end array-data

    :array_64
    .array-data 4
        0x42b60000    # 91.0f
        0x42600000    # 56.0f
        0x42880000    # 68.0f
    .end array-data

    :array_6e
    .array-data 4
        0x432d0000    # 173.0f
        0x43060000    # 134.0f
        0x42960000    # 75.0f
    .end array-data

    :array_78
    .array-data 4
        0x432d0000    # 173.0f
        0x43060000    # 134.0f
        0x42960000    # 75.0f
    .end array-data

    :array_82
    .array-data 4
        0x430d0000    # 141.0f
        0x42ce0000    # 103.0f
        0x42580000    # 54.0f
    .end array-data
.end method


# virtual methods
.method public getHomeGradientInputColor()[[F
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/gold/BackgroundGoldSystem;->homeBGColor:[[F

    return-object v0
.end method

.method public getHomeGradientInputPosition()[F
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/gold/BackgroundGoldSystem;->homeBGPosition:[F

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
    const v0, 0x7f08035a

    return v0
.end method
