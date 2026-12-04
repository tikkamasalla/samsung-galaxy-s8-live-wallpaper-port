.class public Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;
.super Lcom/android/systemui/infinity/tangram/TangramSystem;
.source "TangramPinkSystem.java"


# static fields
.field private static final PSD_VERTEX_DATA:[[F

.field private static final VERTEX_DATA:[[F

.field public static final hidePosition:[[F

.field public static final mapHeight:F = 3142.0f

.field public static final mapWidth:F = 2838.0f

.field public static final previewHeight:F = 2960.0f

.field public static final previewWidth:F = 1440.0f

.field public static final textureId:I = 0x7f080362


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .line 19
    const/16 v0, 0xa

    new-array v1, v0, [[F

    const/16 v2, 0x18

    new-array v3, v2, [F

    fill-array-data v3, :array_b6

    const/4 v4, 0x0

    aput-object v3, v1, v4

    new-array v3, v2, [F

    fill-array-data v3, :array_ea

    const/4 v5, 0x1

    aput-object v3, v1, v5

    new-array v3, v2, [F

    fill-array-data v3, :array_11e

    const/4 v6, 0x2

    aput-object v3, v1, v6

    new-array v3, v2, [F

    fill-array-data v3, :array_152

    const/4 v7, 0x3

    aput-object v3, v1, v7

    new-array v3, v2, [F

    fill-array-data v3, :array_186

    const/4 v8, 0x4

    aput-object v3, v1, v8

    new-array v3, v2, [F

    fill-array-data v3, :array_1ba

    const/4 v9, 0x5

    aput-object v3, v1, v9

    new-array v3, v2, [F

    fill-array-data v3, :array_1ee

    const/4 v10, 0x6

    aput-object v3, v1, v10

    new-array v3, v2, [F

    fill-array-data v3, :array_222

    const/4 v11, 0x7

    aput-object v3, v1, v11

    new-array v3, v2, [F

    fill-array-data v3, :array_256

    const/16 v12, 0x8

    aput-object v3, v1, v12

    new-array v3, v2, [F

    fill-array-data v3, :array_28a

    const/16 v13, 0x9

    aput-object v3, v1, v13

    sput-object v1, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->PSD_VERTEX_DATA:[[F

    .line 34
    sget-object v1, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->PSD_VERTEX_DATA:[[F

    array-length v1, v1

    filled-new-array {v1, v2}, [I

    move-result-object v1

    const-class v2, F

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    sput-object v1, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->VERTEX_DATA:[[F

    .line 36
    new-array v0, v0, [[F

    new-array v1, v6, [F

    fill-array-data v1, :array_2be

    aput-object v1, v0, v4

    new-array v1, v6, [F

    fill-array-data v1, :array_2c6

    aput-object v1, v0, v5

    new-array v1, v6, [F

    fill-array-data v1, :array_2ce

    aput-object v1, v0, v6

    new-array v1, v6, [F

    fill-array-data v1, :array_2d6

    aput-object v1, v0, v7

    new-array v1, v6, [F

    fill-array-data v1, :array_2de

    aput-object v1, v0, v8

    new-array v1, v6, [F

    fill-array-data v1, :array_2e6

    aput-object v1, v0, v9

    new-array v1, v6, [F

    fill-array-data v1, :array_2ee

    aput-object v1, v0, v10

    new-array v1, v6, [F

    fill-array-data v1, :array_2f6

    aput-object v1, v0, v11

    new-array v1, v6, [F

    fill-array-data v1, :array_2fe

    aput-object v1, v0, v12

    new-array v1, v6, [F

    fill-array-data v1, :array_306

    aput-object v1, v0, v13

    sput-object v0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->hidePosition:[[F

    return-void

    :array_b6
    .array-data 4
        0x43e40000    # 456.0f
        0x44768000    # 986.0f
        0x45103000    # 2307.0f
        0x44768000    # 986.0f
        -0x3d680000    # -76.0f
        0x44f68000    # 1972.0f
        0x44dde000    # 1775.0f
        0x44f68000    # 1972.0f
        0x4476c000    # 987.0f
        0x44f68000    # 1972.0f
        0x45316000    # 2838.0f
        0x44f68000    # 1972.0f
        0x4476c000    # 987.0f
        0x0
        0x45316000    # 2838.0f
        0x0
        -0x3d680000    # -76.0f
        0x0
        0x44dde000    # 1775.0f
        0x0
        -0x3d680000    # -76.0f
        0x44f68000    # 1972.0f
        0x44dde000    # 1775.0f
        0x44f68000    # 1972.0f
    .end array-data

    :array_ea
    .array-data 4
        0x4423c000    # 655.0f
        0x448da000    # 1133.0f
        0x44a30000    # 1304.0f
        0x446ec000    # 955.0f
        0x43380000    # 184.0f
        0x45028000    # 2088.0f
        0x44504000    # 833.0f
        0x44eec000    # 1910.0f
        0x448cc000    # 1126.0f
        0x45028000    # 2088.0f
        0x44dde000    # 1775.0f
        0x44eec000    # 1910.0f
        0x448cc000    # 1126.0f
        0x43320000    # 178.0f
        0x44dde000    # 1775.0f
        0x0
        0x43380000    # 184.0f
        0x43320000    # 178.0f
        0x44504000    # 833.0f
        0x0
        0x43380000    # 184.0f
        0x45028000    # 2088.0f
        0x44504000    # 833.0f
        0x44eec000    # 1910.0f
    .end array-data

    :array_11e
    .array-data 4
        0x44498000    # 806.0f
        0x44a84000    # 1346.0f
        0x43d08000    # 417.0f
        0x44530000    # 844.0f
        0x43c28000    # 389.0f
        0x4508e000    # 2190.0f
        0x0
        0x44d30000    # 1688.0f
        0x4498c000    # 1222.0f
        0x4508e000    # 2190.0f
        0x44504000    # 833.0f
        0x44d30000    # 1688.0f
        0x4498c000    # 1222.0f
        0x43fb0000    # 502.0f
        0x44504000    # 833.0f
        0x0
        0x43c28000    # 389.0f
        0x43fb0000    # 502.0f
        0x0
        0x0
        0x43c28000    # 389.0f
        0x4508e000    # 2190.0f
        0x0
        0x44d30000    # 1688.0f
    .end array-data

    :array_152
    .array-data 4
        0x44638000    # 910.0f
        0x44c34000    # 1562.0f
        0x43b08000    # 353.0f
        0x4516f000    # 2415.0f
        0x440b4000    # 557.0f
        0x450f1000    # 2289.0f
        0x0
        0x45446000    # 3142.0f
        0x449dc000    # 1262.0f
        0x450f1000    # 2289.0f
        0x44304000    # 705.0f
        0x45446000    # 3142.0f
        0x449dc000    # 1262.0f
        0x4450c000    # 835.0f
        0x44304000    # 705.0f
        0x44d30000    # 1688.0f
        0x440b4000    # 557.0f
        0x4450c000    # 835.0f
        0x0
        0x44d30000    # 1688.0f
        0x440b4000    # 557.0f
        0x450f1000    # 2289.0f
        0x0
        0x45446000    # 3142.0f
    .end array-data

    :array_186
    .array-data 4
        0x447c0000    # 1008.0f
        0x44ddc000    # 1774.0f
        0x447a8000    # 1002.0f
        0x451dd000    # 2525.0f
        0x4431c000    # 711.0f
        0x45154000    # 2388.0f
        0x44304000    # 705.0f
        0x45443000    # 3139.0f
        0x44a32000    # 1305.0f
        0x45154000    # 2388.0f
        0x44a26000    # 1299.0f
        0x45443000    # 3139.0f
        0x44a32000    # 1305.0f
        0x4490e000    # 1159.0f
        0x44a26000    # 1299.0f
        0x44eec000    # 1910.0f
        0x4431c000    # 711.0f
        0x4490e000    # 1159.0f
        0x44304000    # 705.0f
        0x44eec000    # 1910.0f
        0x4431c000    # 711.0f
        0x45154000    # 2388.0f
        0x44304000    # 705.0f
        0x45443000    # 3139.0f
    .end array-data

    :array_1ba
    .array-data 4
        0x448a0000    # 1104.0f
        0x44f12000    # 1929.0f
        0x44c0c000    # 1542.0f
        0x45162000    # 2402.0f
        0x44574000    # 861.0f
        0x45175000    # 2421.0f
        0x44a26000    # 1299.0f
        0x4534e000    # 2894.0f
        0x44a86000    # 1347.0f
        0x45175000    # 2421.0f
        0x44df2000    # 1785.0f
        0x4534e000    # 2894.0f
        0x44a86000    # 1347.0f
        0x44b3a000    # 1437.0f
        0x44df2000    # 1785.0f
        0x44eec000    # 1910.0f
        0x44574000    # 861.0f
        0x44b3a000    # 1437.0f
        0x44a26000    # 1299.0f
        0x44eec000    # 1910.0f
        0x44574000    # 861.0f
        0x45175000    # 2421.0f
        0x44a26000    # 1299.0f
        0x4534e000    # 2894.0f
    .end array-data

    :array_1ee
    .array-data 4
        0x4492c000    # 1174.0f
        0x4502b000    # 2091.0f
        0x44f5e000    # 1967.0f
        0x45130000    # 2352.0f
        0x44780000    # 992.0f
        0x451a6000    # 2470.0f
        0x44df2000    # 1785.0f
        0x452ab000    # 2731.0f
        0x44a96000    # 1355.0f
        0x451a6000    # 2470.0f
        0x45064000    # 2148.0f
        0x452ab000    # 2731.0f
        0x44a96000    # 1355.0f
        0x44d5e000    # 1711.0f
        0x45064000    # 2148.0f
        0x44f68000    # 1972.0f
        0x44780000    # 992.0f
        0x44d5e000    # 1711.0f
        0x44df2000    # 1785.0f
        0x44f68000    # 1972.0f
        0x44780000    # 992.0f
        0x451a6000    # 2470.0f
        0x44df2000    # 1785.0f
        0x452ab000    # 2731.0f
    .end array-data

    :array_222
    .array-data 4
        0x449b8000    # 1244.0f
        0x450a8000    # 2216.0f
        0x450f6000    # 2294.0f
        0x450d6000    # 2262.0f
        0x44894000    # 1098.0f
        0x451ca000    # 2506.0f
        0x45064000    # 2148.0f
        0x451f8000    # 2552.0f
        0x44adc000    # 1390.0f
        0x451ca000    # 2506.0f
        0x45188000    # 2440.0f
        0x451f8000    # 2552.0f
        0x44adc000    # 1390.0f
        0x44f0c000    # 1926.0f
        0x45188000    # 2440.0f
        0x44f68000    # 1972.0f
        0x44894000    # 1098.0f
        0x44f0c000    # 1926.0f
        0x45064000    # 2148.0f
        0x44f68000    # 1972.0f
        0x44894000    # 1098.0f
        0x451ca000    # 2506.0f
        0x45064000    # 2148.0f
        0x451f8000    # 2552.0f
    .end array-data

    :array_256
    .array-data 4
        0x44a1a000    # 1293.0f
        0x45118000    # 2328.0f
        0x451f5000    # 2549.0f
        0x4508c000    # 2188.0f
        0x44940000    # 1184.0f
        0x451ef000    # 2543.0f
        0x45188000    # 2440.0f
        0x45163000    # 2403.0f
        0x44af4000    # 1402.0f
        0x451ef000    # 2543.0f
        0x45262000    # 2658.0f
        0x45163000    # 2403.0f
        0x44af4000    # 1402.0f
        0x45040000    # 2112.0f
        0x45262000    # 2658.0f
        0x44f68000    # 1972.0f
        0x44940000    # 1184.0f
        0x45040000    # 2112.0f
        0x45188000    # 2440.0f
        0x44f68000    # 1972.0f
        0x44940000    # 1184.0f
        0x451ef000    # 2543.0f
        0x45188000    # 2440.0f
        0x45163000    # 2403.0f
    .end array-data

    :array_28a
    .array-data 4
        0x44a60000    # 1328.0f
        0x45164000    # 2404.0f
        0x4524b000    # 2635.0f
        0x4534e000    # 2894.0f
        0x449b4000    # 1242.0f
        0x45203000    # 2563.0f
        0x451f5000    # 2549.0f
        0x453ed000    # 3053.0f
        0x44b0c000    # 1414.0f
        0x45203000    # 2563.0f
        0x452a1000    # 2721.0f
        0x453ed000    # 3053.0f
        0x44b0c000    # 1414.0f
        0x450c5000    # 2245.0f
        0x452a1000    # 2721.0f
        0x452af000    # 2735.0f
        0x449b4000    # 1242.0f
        0x450c5000    # 2245.0f
        0x451f5000    # 2549.0f
        0x452af000    # 2735.0f
        0x449b4000    # 1242.0f
        0x45203000    # 2563.0f
        0x451f5000    # 2549.0f
        0x453ed000    # 3053.0f
    .end array-data

    :array_2be
    .array-data 4
        -0x400ccccd
        -0x42b33333
    .end array-data

    :array_2c6
    .array-data 4
        -0x40733333
        0x3e99999a
    .end array-data

    :array_2ce
    .array-data 4
        -0x40bae148
        0x3cf5c28f
    .end array-data

    :array_2d6
    .array-data 4
        -0x41147ae1
        0x3f400000    # 0.75f
    .end array-data

    :array_2de
    .array-data 4
        0x3ea8f5c3
        -0x41dc28f6
    .end array-data

    :array_2e6
    .array-data 4
        0x3f000000    # 0.5f
        0x3f19999a
    .end array-data

    :array_2ee
    .array-data 4
        0x3f4ccccd
        0x3c23d70a
    .end array-data

    :array_2f6
    .array-data 4
        0x3f6147ae
        0x3e23d70a
    .end array-data

    :array_2fe
    .array-data 4
        0x3f851eb8
        0x0
    .end array-data

    :array_306
    .array-data 4
        0x3f9eb852
        0x3da3d70a
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 61
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/tangram/TangramSystem;-><init>(Landroid/content/Context;)V

    .line 62
    const v0, 0x3f4ccccd

    iput v0, p0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->speedAcc:F

    .line 63
    const v0, -0x415c28f6

    iput v0, p0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->plusTangramAlpha:F

    .line 64
    const v0, 0x3e99999a

    iput v0, p0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->plusXDistanceForInitAnimation:F

    .line 66
    return-void
.end method


# virtual methods
.method protected calculateFrame()V
    .registers 2

    .line 114
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->checkIsDoneShowing()Z

    move-result v0

    if-nez v0, :cond_f

    .line 115
    iget v0, p0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->showEasing:F

    invoke-virtual {p0, v0}, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->setTangramEasing(F)V

    .line 116
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->moveProgress()V

    goto :goto_17

    .line 118
    :cond_f
    iget v0, p0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->tiltEasing:F

    invoke-virtual {p0, v0}, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->setTangramEasing(F)V

    .line 120
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->moveLeft()V

    .line 123
    :goto_17
    return-void
.end method

.method protected getTextureMapData()Lcom/android/systemui/infinity/tangram/TangramMapData;
    .registers 13

    .line 81
    new-instance v0, Lcom/android/systemui/infinity/tangram/TangramMapData;

    invoke-direct {v0}, Lcom/android/systemui/infinity/tangram/TangramMapData;-><init>()V

    .line 82
    .local v0, "data":Lcom/android/systemui/infinity/tangram/TangramMapData;
    const v1, 0x7f080362

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapId:I

    .line 83
    const v1, 0x45316000    # 2838.0f

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapWidth:F

    .line 84
    const v2, 0x45446000    # 3142.0f

    iput v2, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapHeight:F

    .line 85
    const/high16 v3, 0x45390000    # 2960.0f

    iput v3, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->previewHeight:F

    .line 86
    const/high16 v4, 0x44b40000    # 1440.0f

    iput v4, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->previewWidth:F

    .line 87
    sget-object v5, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->VERTEX_DATA:[[F

    iput-object v5, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    .line 89
    const v5, 0x40038e39

    .line 91
    .local v5, "ratio":F
    const/4 v6, 0x0

    move v7, v6

    .local v7, "i":I
    :goto_25
    sget-object v8, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->PSD_VERTEX_DATA:[[F

    array-length v8, v8

    if-ge v7, v8, :cond_84

    .line 92
    move v8, v6

    .local v8, "j":I
    :goto_2b
    sget-object v9, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->PSD_VERTEX_DATA:[[F

    aget-object v9, v9, v7

    array-length v9, v9

    if-ge v8, v9, :cond_81

    .line 93
    rem-int/lit8 v9, v8, 0x4

    const/high16 v10, 0x3f000000    # 0.5f

    if-nez v9, :cond_46

    .line 94
    iget-object v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v9, v9, v7

    sget-object v11, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->PSD_VERTEX_DATA:[[F

    aget-object v11, v11, v7

    aget v11, v11, v8

    div-float/2addr v11, v4

    sub-float/2addr v11, v10

    aput v11, v9, v8

    .line 96
    :cond_46
    rem-int/lit8 v9, v8, 0x4

    const/4 v11, 0x1

    if-ne v9, v11, :cond_5a

    .line 97
    iget-object v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v9, v9, v7

    sget-object v11, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->PSD_VERTEX_DATA:[[F

    aget-object v11, v11, v7

    aget v11, v11, v8

    div-float/2addr v11, v3

    sub-float/2addr v10, v11

    mul-float/2addr v10, v5

    aput v10, v9, v8

    .line 99
    :cond_5a
    rem-int/lit8 v9, v8, 0x4

    const/4 v10, 0x2

    if-ne v9, v10, :cond_6c

    .line 100
    iget-object v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v9, v9, v7

    sget-object v10, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->PSD_VERTEX_DATA:[[F

    aget-object v10, v10, v7

    aget v10, v10, v8

    div-float/2addr v10, v1

    aput v10, v9, v8

    .line 102
    :cond_6c
    rem-int/lit8 v9, v8, 0x4

    const/4 v10, 0x3

    if-ne v9, v10, :cond_7e

    .line 103
    iget-object v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v9, v9, v7

    sget-object v10, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->PSD_VERTEX_DATA:[[F

    aget-object v10, v10, v7

    aget v10, v10, v8

    div-float/2addr v10, v2

    aput v10, v9, v8

    .line 92
    :cond_7e
    add-int/lit8 v8, v8, 0x1

    goto :goto_2b

    .line 91
    .end local v8    # "j":I
    :cond_81
    add-int/lit8 v7, v7, 0x1

    goto :goto_25

    .line 107
    .end local v7    # "i":I
    :cond_84
    const/4 v1, 0x4

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    .line 108
    return-object v0
.end method

.method public onSurfaceCreated()V
    .registers 6

    .line 70
    invoke-super {p0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->onSurfaceCreated()V

    .line 73
    const/4 v0, 0x0

    move v1, v0

    .local v1, "i":I
    :goto_5
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_31

    .line 74
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    sget-object v3, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->hidePosition:[[F

    aget-object v3, v3, v1

    aget v3, v3, v0

    iput v3, v2, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveX:F

    .line 75
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    sget-object v3, Lcom/android/systemui/infinity/theme/pink/TangramPinkSystem;->hidePosition:[[F

    aget-object v3, v3, v1

    const/4 v4, 0x1

    aget v3, v3, v4

    iput v3, v2, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveY:F

    .line 73
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 77
    .end local v1    # "i":I
    :cond_31
    return-void
.end method
