.class public Lcom/android/systemui/infinity/theme/silver/SmokeSilverSystem;
.super Lcom/android/systemui/infinity/smoke/SmokeSystem;
.source "SmokeSilverSystem.java"


# instance fields
.field private final imageHeight:F

.field private inputColor:[[[F

.field private inputPosition:[[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;

    .line 82
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/smoke/SmokeSystem;-><init>(Landroid/content/Context;)V

    .line 10
    const/high16 v0, 0x45390000    # 2960.0f

    iput v0, p0, Lcom/android/systemui/infinity/theme/silver/SmokeSilverSystem;->imageHeight:F

    .line 12
    const/4 v0, 0x3

    new-array v1, v0, [[F

    const/4 v2, 0x6

    new-array v3, v2, [F

    fill-array-data v3, :array_b6

    const/4 v4, 0x0

    aput-object v3, v1, v4

    new-array v3, v2, [F

    fill-array-data v3, :array_c6

    const/4 v5, 0x1

    aput-object v3, v1, v5

    new-array v3, v2, [F

    fill-array-data v3, :array_d6

    const/4 v6, 0x2

    aput-object v3, v1, v6

    iput-object v1, p0, Lcom/android/systemui/infinity/theme/silver/SmokeSilverSystem;->inputPosition:[[F

    .line 39
    new-array v1, v0, [[[F

    new-array v3, v2, [[F

    new-array v7, v0, [F

    fill-array-data v7, :array_e6

    aput-object v7, v3, v4

    new-array v7, v0, [F

    fill-array-data v7, :array_f0

    aput-object v7, v3, v5

    new-array v7, v0, [F

    fill-array-data v7, :array_fa

    aput-object v7, v3, v6

    new-array v7, v0, [F

    fill-array-data v7, :array_104

    aput-object v7, v3, v0

    new-array v7, v0, [F

    fill-array-data v7, :array_10e

    const/4 v8, 0x4

    aput-object v7, v3, v8

    new-array v7, v0, [F

    fill-array-data v7, :array_118

    const/4 v9, 0x5

    aput-object v7, v3, v9

    aput-object v3, v1, v4

    new-array v3, v2, [[F

    new-array v7, v0, [F

    fill-array-data v7, :array_122

    aput-object v7, v3, v4

    new-array v7, v0, [F

    fill-array-data v7, :array_12c

    aput-object v7, v3, v5

    new-array v7, v0, [F

    fill-array-data v7, :array_136

    aput-object v7, v3, v6

    new-array v7, v0, [F

    fill-array-data v7, :array_140

    aput-object v7, v3, v0

    new-array v7, v0, [F

    fill-array-data v7, :array_14a

    aput-object v7, v3, v8

    new-array v7, v0, [F

    fill-array-data v7, :array_154

    aput-object v7, v3, v9

    aput-object v3, v1, v5

    new-array v2, v2, [[F

    new-array v3, v0, [F

    fill-array-data v3, :array_15e

    aput-object v3, v2, v4

    new-array v3, v0, [F

    fill-array-data v3, :array_168

    aput-object v3, v2, v5

    new-array v3, v0, [F

    fill-array-data v3, :array_172

    aput-object v3, v2, v6

    new-array v3, v0, [F

    fill-array-data v3, :array_17c

    aput-object v3, v2, v0

    new-array v3, v0, [F

    fill-array-data v3, :array_186

    aput-object v3, v2, v8

    new-array v0, v0, [F

    fill-array-data v0, :array_190

    aput-object v0, v2, v9

    aput-object v2, v1, v6

    iput-object v1, p0, Lcom/android/systemui/infinity/theme/silver/SmokeSilverSystem;->inputColor:[[[F

    .line 83
    return-void

    :array_b6
    .array-data 4
        0x0
        0x43de0000    # 444.0f
        0x44818000    # 1036.0f
        0x44a68000    # 1332.0f
        0x44f28000    # 1940.0f
        0x45390000    # 2960.0f
    .end array-data

    :array_c6
    .array-data 4
        0x0
        0x44390000    # 740.0f
        0x44a68000    # 1332.0f
        0x44cb8000    # 1628.0f
        0x450ac000    # 2220.0f
        0x45390000    # 2960.0f
    .end array-data

    :array_d6
    .array-data 4
        0x0
        0x44818000    # 1036.0f
        0x44cb8000    # 1628.0f
        0x44f08000    # 1924.0f
        0x451d4000    # 2516.0f
        0x45390000    # 2960.0f
    .end array-data

    :array_e6
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_f0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_fa
    .array-data 4
        0x422c0000    # 43.0f
        0x42280000    # 42.0f
        0x42640000    # 57.0f
    .end array-data

    :array_104
    .array-data 4
        0x422c0000    # 43.0f
        0x42280000    # 42.0f
        0x42640000    # 57.0f
    .end array-data

    :array_10e
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_118
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_122
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_12c
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_136
    .array-data 4
        0x422c0000    # 43.0f
        0x42280000    # 42.0f
        0x42640000    # 57.0f
    .end array-data

    :array_140
    .array-data 4
        0x422c0000    # 43.0f
        0x42280000    # 42.0f
        0x42640000    # 57.0f
    .end array-data

    :array_14a
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_154
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_15e
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_168
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_172
    .array-data 4
        0x422c0000    # 43.0f
        0x42280000    # 42.0f
        0x42640000    # 57.0f
    .end array-data

    :array_17c
    .array-data 4
        0x422c0000    # 43.0f
        0x42280000    # 42.0f
        0x42640000    # 57.0f
    .end array-data

    :array_186
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_190
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data
.end method


# virtual methods
.method protected getInputColor()[[[F
    .registers 2

    .line 73
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/silver/SmokeSilverSystem;->inputColor:[[[F

    return-object v0
.end method

.method protected getInputHeight()F
    .registers 2

    .line 78
    const/high16 v0, 0x45390000    # 2960.0f

    return v0
.end method

.method protected getInputPosition()[[F
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/android/systemui/infinity/theme/silver/SmokeSilverSystem;->inputPosition:[[F

    return-object v0
.end method
