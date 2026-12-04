.class public Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;
.super Lcom/android/systemui/infinity/tangram/TangramSystem;
.source "TangramBlueSystem.java"


# static fields
.field private static final PSD_VERTEX_DATA:[[F

.field private static final VERTEX_DATA:[[F

.field public static final hidePosition:[[F

.field public static final mapHeight:F = 2010.0f

.field public static final mapWidth:F = 3841.0f

.field public static final previewHeight:F = 2960.0f

.field public static final previewWidth:F = 1440.0f

.field public static final textureId:I = 0x7f08035f


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 19
    const/16 v0, 0x8

    new-array v1, v0, [[F

    const/4 v2, 0x2

    new-array v3, v2, [F

    fill-array-data v3, :array_96

    const/4 v4, 0x0

    aput-object v3, v1, v4

    new-array v3, v2, [F

    fill-array-data v3, :array_9e

    const/4 v5, 0x1

    aput-object v3, v1, v5

    new-array v3, v2, [F

    fill-array-data v3, :array_a6

    aput-object v3, v1, v2

    new-array v3, v2, [F

    fill-array-data v3, :array_ae

    const/4 v6, 0x3

    aput-object v3, v1, v6

    new-array v3, v2, [F

    fill-array-data v3, :array_b6

    const/4 v7, 0x4

    aput-object v3, v1, v7

    new-array v3, v2, [F

    fill-array-data v3, :array_be

    const/4 v8, 0x5

    aput-object v3, v1, v8

    new-array v3, v2, [F

    fill-array-data v3, :array_c6

    const/4 v9, 0x6

    aput-object v3, v1, v9

    new-array v3, v2, [F

    fill-array-data v3, :array_ce

    const/4 v10, 0x7

    aput-object v3, v1, v10

    sput-object v1, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->hidePosition:[[F

    .line 39
    new-array v0, v0, [[F

    const/16 v1, 0x18

    new-array v3, v1, [F

    fill-array-data v3, :array_d6

    aput-object v3, v0, v4

    new-array v3, v1, [F

    fill-array-data v3, :array_10a

    aput-object v3, v0, v5

    new-array v3, v1, [F

    fill-array-data v3, :array_13e

    aput-object v3, v0, v2

    new-array v2, v1, [F

    fill-array-data v2, :array_172

    aput-object v2, v0, v6

    new-array v2, v1, [F

    fill-array-data v2, :array_1a6

    aput-object v2, v0, v7

    new-array v2, v1, [F

    fill-array-data v2, :array_1da

    aput-object v2, v0, v8

    new-array v2, v1, [F

    fill-array-data v2, :array_20e

    aput-object v2, v0, v9

    new-array v2, v1, [F

    fill-array-data v2, :array_242

    aput-object v2, v0, v10

    sput-object v0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->PSD_VERTEX_DATA:[[F

    .line 52
    sget-object v0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->PSD_VERTEX_DATA:[[F

    array-length v0, v0

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-class v1, F

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    sput-object v0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->VERTEX_DATA:[[F

    return-void

    :array_96
    .array-data 4
        0x3ef5c28f
        0x3ecccccd
    .end array-data

    :array_9e
    .array-data 4
        0x3da3d70a
        0x3f428f5c
    .end array-data

    :array_a6
    .array-data 4
        0x3ecccccd
        0x3e8f5c29
    .end array-data

    :array_ae
    .array-data 4
        0x3ea3d70a
        0x3e8f5c29
    .end array-data

    :array_b6
    .array-data 4
        0x3e3851ec
        0x3e0f5c29
    .end array-data

    :array_be
    .array-data 4
        -0x418a3d71
        -0x41b33333
    .end array-data

    :array_c6
    .array-data 4
        -0x420a3d71
        -0x40f0a3d7
    .end array-data

    :array_ce
    .array-data 4
        -0x4147ae14
        -0x4147ae14
    .end array-data

    :array_d6
    .array-data 4
        0x43948000    # 297.0f
        0x43550000    # 213.0f
        0x449ee000    # 1271.0f
        0x44460000    # 792.0f
        -0x3cab0000    # -213.0f
        0x4470c000    # 963.0f
        0x443e4000    # 761.0f
        0x44c0c000    # 1542.0f
        0x444c4000    # 817.0f
        -0x3c718000    # -285.0f
        0x44dfe000    # 1791.0f
        0x43930000    # 294.0f
        0x444c4000    # 817.0f
        -0x3bef4000    # -579.0f
        0x44dfe000    # 1791.0f
        0x0
        -0x3cab0000    # -213.0f
        0x44244000    # 657.0f
        0x443e4000    # 761.0f
        0x449a8000    # 1236.0f
        -0x3cab0000    # -213.0f
        0x4470c000    # 963.0f
        0x443e4000    # 761.0f
        0x44c0c000    # 1542.0f
    .end array-data

    :array_10a
    .array-data 4
        0x43e28000    # 453.0f
        0x44320000    # 712.0f
        0x44bde000    # 1519.0f
        0x44768000    # 986.0f
        -0x3d5a0000    # -83.0f
        0x44d46000    # 1699.0f
        0x4475c000    # 983.0f
        0x44f6a000    # 1973.0f
        0x44774000    # 989.0f
        0x43ca0000    # 404.0f
        0x45007000    # 2055.0f
        0x44298000    # 678.0f
        0x44774000    # 989.0f
        -0x3c770000    # -274.0f
        0x45007000    # 2055.0f
        0x0
        -0x3d5a0000    # -83.0f
        0x447f4000    # 1021.0f
        0x4475c000    # 983.0f
        0x44a1e000    # 1295.0f
        -0x3d5a0000    # -83.0f
        0x44d46000    # 1699.0f
        0x4475c000    # 983.0f
        0x44f6a000    # 1973.0f
    .end array-data

    :array_13e
    .array-data 4
        0x441bc000    # 623.0f
        0x43a80000    # 336.0f
        0x45026000    # 2086.0f
        0x4424c000    # 659.0f
        0x42880000    # 68.0f
        0x4478c000    # 995.0f
        0x44bf6000    # 1531.0f
        0x44a4c000    # 1318.0f
        0x43a68000    # 333.0f
        0x4478c000    # 995.0f
        0x44e08000    # 1796.0f
        0x44a4c000    # 1318.0f
        0x44934000    # 1178.0f
        -0x3e180000    # -29.0f
        0x45251000    # 2641.0f
        0x43930000    # 294.0f
        0x44934000    # 1178.0f
        -0x3c5e8000    # -323.0f
        0x45251000    # 2641.0f
        0x0
        0x42880000    # 68.0f
        0x4478c000    # 995.0f
        0x44bf6000    # 1531.0f
        0x44a4c000    # 1318.0f
    .end array-data

    :array_172
    .array-data 4
        0x446bc000    # 943.0f
        0x43808000    # 257.0f
        0x45004000    # 2052.0f
        0x447b4000    # 1005.0f
        0x42c80000    # 100.0f
        0x449dc000    # 1262.0f
        0x44972000    # 1209.0f
        0x44fb4000    # 2010.0f
        0x43e60000    # 460.0f
        0x449dc000    # 1262.0f
        0x44c42000    # 1569.0f
        0x44fb4000    # 2010.0f
        0x44df6000    # 1787.0f
        -0x3c520000    # -348.0f
        0x45350000    # 2896.0f
        0x43c80000    # 400.0f
        0x44df6000    # 1787.0f
        -0x3bc50000    # -748.0f
        0x45350000    # 2896.0f
        0x0
        0x42c80000    # 100.0f
        0x449dc000    # 1262.0f
        0x44972000    # 1209.0f
        0x44fb4000    # 2010.0f
    .end array-data

    :array_1a6
    .array-data 4
        0x44478000    # 798.0f
        0x44714000    # 965.0f
        0x45183000    # 2435.0f
        0x448c6000    # 1123.0f
        0x428c0000    # 70.0f
        0x44d30000    # 1688.0f
        0x44d56000    # 1707.0f
        0x44e6c000    # 1846.0f
        0x44278000    # 670.0f
        0x44d30000    # 1688.0f
        0x45103000    # 2307.0f
        0x44e6c000    # 1846.0f
        0x44c78000    # 1596.0f
        0x440c0000    # 560.0f
        0x454a1000    # 3233.0f
        0x44338000    # 718.0f
        0x44c78000    # 1596.0f
        -0x3ce20000    # -158.0f
        0x454a1000    # 3233.0f
        0x0
        0x428c0000    # 70.0f
        0x44d30000    # 1688.0f
        0x44d56000    # 1707.0f
        0x44e6c000    # 1846.0f
    .end array-data

    :array_1da
    .array-data 4
        0x44600000    # 896.0f
        0x44956000    # 1195.0f
        0x4549f000    # 3231.0f
        0x4471c000    # 967.0f
        0x42600000    # 56.0f
        0x4506b000    # 2155.0f
        0x45157000    # 2391.0f
        0x44f0e000    # 1927.0f
        0x44bc4000    # 1506.0f
        0x4506b000    # 2155.0f
        0x45701000    # 3841.0f
        0x44f0e000    # 1927.0f
        0x44bc4000    # 1506.0f
        0x43630000    # 227.0f
        0x45701000    # 3841.0f
        -0x40800000    # -1.0f
        0x42600000    # 56.0f
        0x44f78000    # 1980.0f
        0x45157000    # 2391.0f
        0x44db0000    # 1752.0f
        0x42600000    # 56.0f
        0x4506b000    # 2155.0f
        0x45157000    # 2391.0f
        0x44f0e000    # 1927.0f
    .end array-data

    :array_20e
    .array-data 4
        0x449ec000    # 1270.0f
        0x44a60000    # 1328.0f
        0x444c8000    # 818.0f
        0x440b8000    # 558.0f
        0x4425c000    # 663.0f
        0x44f48000    # 1956.0f
        0x43530000    # 211.0f
        0x4497e000    # 1215.0f
        0x44604000    # 897.0f
        0x44f48000    # 1956.0f
        0x43de8000    # 445.0f
        0x4497e000    # 1215.0f
        0x44d08000    # 1668.0f
        0x44800000    # 1024.0f
        0x44980000    # 1216.0f
        0x437e0000    # 254.0f
        0x44d08000    # 1668.0f
        0x44394000    # 741.0f
        0x44980000    # 1216.0f
        -0x3e180000    # -29.0f
        0x4425c000    # 663.0f
        0x44f48000    # 1956.0f
        0x43530000    # 211.0f
        0x4497e000    # 1215.0f
    .end array-data

    :array_242
    .array-data 4
        0x44a3c000    # 1310.0f
        0x44b88000    # 1476.0f
        0x448ec000    # 1142.0f
        0x440e8000    # 570.0f
        0x43280000    # 168.0f
        0x4526e000    # 2670.0f
        0x0
        0x44dc8000    # 1764.0f
        0x43f50000    # 490.0f
        0x4526e000    # 2670.0f
        0x43a10000    # 322.0f
        0x44dc8000    # 1764.0f
        0x44cb6000    # 1627.0f
        0x44a20000    # 1296.0f
        0x44b66000    # 1459.0f
        0x43c30000    # 390.0f
        0x44cb6000    # 1627.0f
        0x44628000    # 906.0f
        0x44b66000    # 1459.0f
        0x0
        0x43280000    # 168.0f
        0x4526e000    # 2670.0f
        0x0
        0x44dc8000    # 1764.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/tangram/TangramSystem;-><init>(Landroid/content/Context;)V

    .line 57
    const v0, -0x4170a3d7

    iput v0, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->plusTangramAlpha:F

    .line 59
    const/4 v0, 0x0

    move v1, v0

    .local v1, "i":I
    :goto_a
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_20

    .line 60
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    const/4 v3, 0x0

    iput v3, v2, Lcom/android/systemui/infinity/tangram/TangramData;->rotateY:F

    .line 59
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 64
    .end local v1    # "i":I
    :cond_20
    move v1, v0

    .restart local v1    # "i":I
    :goto_21
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4d

    .line 65
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    sget-object v3, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->hidePosition:[[F

    aget-object v3, v3, v1

    aget v3, v3, v0

    iput v3, v2, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveX:F

    .line 66
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    sget-object v3, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->hidePosition:[[F

    aget-object v3, v3, v1

    const/4 v4, 0x1

    aget v3, v3, v4

    iput v3, v2, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveY:F

    .line 64
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 68
    .end local v1    # "i":I
    :cond_4d
    return-void
.end method


# virtual methods
.method protected calculateFrame()V
    .registers 2

    .line 116
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->checkIsDoneShowing()Z

    move-result v0

    if-nez v0, :cond_f

    .line 117
    iget v0, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->showEasing:F

    invoke-virtual {p0, v0}, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->setTangramEasing(F)V

    .line 118
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->moveProgress()V

    goto :goto_1f

    .line 120
    :cond_f
    iget v0, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->tiltEasing:F

    invoke-virtual {p0, v0}, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->setTangramEasing(F)V

    .line 122
    iget-boolean v0, p0, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->isLeft:Z

    if-eqz v0, :cond_1c

    .line 123
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->moveLeft()V

    goto :goto_1f

    .line 125
    :cond_1c
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->moveRight()V

    .line 129
    :goto_1f
    return-void
.end method

.method protected getTextureMapData()Lcom/android/systemui/infinity/tangram/TangramMapData;
    .registers 14

    .line 72
    new-instance v0, Lcom/android/systemui/infinity/tangram/TangramMapData;

    invoke-direct {v0}, Lcom/android/systemui/infinity/tangram/TangramMapData;-><init>()V

    .line 73
    .local v0, "data":Lcom/android/systemui/infinity/tangram/TangramMapData;
    const v1, 0x7f08035f

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapId:I

    .line 74
    const v1, 0x45701000    # 3841.0f

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapWidth:F

    .line 75
    const v2, 0x44fb4000    # 2010.0f

    iput v2, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapHeight:F

    .line 76
    const/high16 v3, 0x45390000    # 2960.0f

    iput v3, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->previewHeight:F

    .line 77
    const/high16 v4, 0x44b40000    # 1440.0f

    iput v4, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->previewWidth:F

    .line 78
    sget-object v5, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->VERTEX_DATA:[[F

    iput-object v5, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    .line 80
    const v5, 0x40038e39

    .line 82
    .local v5, "ratio":F
    const/4 v6, 0x0

    move v7, v6

    .local v7, "i":I
    :goto_25
    sget-object v8, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->PSD_VERTEX_DATA:[[F

    array-length v8, v8

    const/4 v9, 0x2

    if-ge v7, v8, :cond_84

    .line 83
    move v8, v6

    .local v8, "j":I
    :goto_2c
    sget-object v10, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->PSD_VERTEX_DATA:[[F

    aget-object v10, v10, v7

    array-length v10, v10

    if-ge v8, v10, :cond_81

    .line 84
    rem-int/lit8 v10, v8, 0x4

    const/high16 v11, 0x3f000000    # 0.5f

    if-nez v10, :cond_47

    .line 85
    iget-object v10, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v10, v10, v7

    sget-object v12, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->PSD_VERTEX_DATA:[[F

    aget-object v12, v12, v7

    aget v12, v12, v8

    div-float/2addr v12, v4

    sub-float/2addr v12, v11

    aput v12, v10, v8

    .line 87
    :cond_47
    rem-int/lit8 v10, v8, 0x4

    const/4 v12, 0x1

    if-ne v10, v12, :cond_5b

    .line 88
    iget-object v10, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v10, v10, v7

    sget-object v12, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->PSD_VERTEX_DATA:[[F

    aget-object v12, v12, v7

    aget v12, v12, v8

    div-float/2addr v12, v3

    sub-float/2addr v11, v12

    mul-float/2addr v11, v5

    aput v11, v10, v8

    .line 90
    :cond_5b
    rem-int/lit8 v10, v8, 0x4

    if-ne v10, v9, :cond_6c

    .line 91
    iget-object v10, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v10, v10, v7

    sget-object v11, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->PSD_VERTEX_DATA:[[F

    aget-object v11, v11, v7

    aget v11, v11, v8

    div-float/2addr v11, v1

    aput v11, v10, v8

    .line 93
    :cond_6c
    rem-int/lit8 v10, v8, 0x4

    const/4 v11, 0x3

    if-ne v10, v11, :cond_7e

    .line 94
    iget-object v10, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v10, v10, v7

    sget-object v11, Lcom/android/systemui/infinity/theme/blue/TangramBlueSystem;->PSD_VERTEX_DATA:[[F

    aget-object v11, v11, v7

    aget v11, v11, v8

    div-float/2addr v11, v2

    aput v11, v10, v8

    .line 83
    :cond_7e
    add-int/lit8 v8, v8, 0x1

    goto :goto_2c

    .line 82
    .end local v8    # "j":I
    :cond_81
    add-int/lit8 v7, v7, 0x1

    goto :goto_25

    .line 98
    .end local v7    # "i":I
    :cond_84
    iput v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    .line 100
    return-object v0
.end method

.method public hide(Z)V
    .registers 2
    .param p1, "withAnimation"    # Z

    .line 110
    invoke-super {p0, p1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->hide(Z)V

    .line 111
    return-void
.end method

.method public show(Z)V
    .registers 2
    .param p1, "withAnimation"    # Z

    .line 105
    invoke-super {p0, p1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->show(Z)V

    .line 106
    return-void
.end method
