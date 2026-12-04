.class public Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;
.super Lcom/android/systemui/infinity/tangram/TangramSystem;
.source "TangramSilverSystem.java"


# static fields
.field private static final PSD_VERTEX_DATA:[[F

.field private static final VERTEX_DATA:[[F

.field public static final hidePosition:[[F

.field public static final mapHeight:F = 2230.0f

.field public static final mapWidth:F = 4090.0f

.field public static final previewHeight:F = 2960.0f

.field public static final previewWidth:F = 1440.0f

.field public static final textureId:I = 0x7f080363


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

    sput-object v1, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->PSD_VERTEX_DATA:[[F

    .line 34
    sget-object v1, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->PSD_VERTEX_DATA:[[F

    array-length v1, v1

    filled-new-array {v1, v2}, [I

    move-result-object v1

    const-class v2, F

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    sput-object v1, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->VERTEX_DATA:[[F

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

    sput-object v0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->hidePosition:[[F

    return-void

    :array_b6
    .array-data 4
        0x447f8000    # 1022.0f
        0x44784000    # 993.0f
        0x44020000    # 520.0f
        0x44784000    # 993.0f
        0x43fb0000    # 502.0f
        0x44f82000    # 1985.0f
        0x0
        0x44f82000    # 1985.0f
        0x44c0a000    # 1541.0f
        0x44f82000    # 1985.0f
        0x4481e000    # 1039.0f
        0x44f82000    # 1985.0f
        0x44c0a000    # 1541.0f
        0x0
        0x4481e000    # 1039.0f
        0x0
        0x43fb0000    # 502.0f
        0x0
        0x0
        0x0
        0x43fb0000    # 502.0f
        0x44f82000    # 1985.0f
        0x0
        0x44f82000    # 1985.0f
    .end array-data

    :array_ea
    .array-data 4
        0x444d4000    # 821.0f
        0x448a4000    # 1106.0f
        0x44bb4000    # 1498.0f
        0x44680000    # 928.0f
        0x43b50000    # 362.0f
        0x44fe2000    # 2033.0f
        0x4481e000    # 1039.0f
        0x44e7e000    # 1855.0f
        0x449fe000    # 1279.0f
        0x44fe2000    # 2033.0f
        0x44f48000    # 1956.0f
        0x44e7e000    # 1855.0f
        0x449fe000    # 1279.0f
        0x43320000    # 178.0f
        0x44f48000    # 1956.0f
        0x0
        0x43b50000    # 362.0f
        0x43320000    # 178.0f
        0x4481e000    # 1039.0f
        0x0
        0x43b50000    # 362.0f
        0x44fe2000    # 2033.0f
        0x4481e000    # 1039.0f
        0x44e7e000    # 1855.0f
    .end array-data

    :array_11e
    .array-data 4
        0x44274000    # 669.0f
        0x44a6e000    # 1335.0f
        0x4513a000    # 2362.0f
        0x44500000    # 832.0f
        0x43838000    # 263.0f
        0x45077000    # 2167.0f
        0x44f48000    # 1956.0f
        0x44d00000    # 1664.0f
        0x44864000    # 1074.0f
        0x45077000    # 2167.0f
        0x452cf000    # 2767.0f
        0x44d00000    # 1664.0f
        0x44864000    # 1074.0f
        0x43fb8000    # 503.0f
        0x452cf000    # 2767.0f
        0x0
        0x43838000    # 263.0f
        0x43fb8000    # 503.0f
        0x44f48000    # 1956.0f
        0x0
        0x43838000    # 263.0f
        0x45077000    # 2167.0f
        0x44f48000    # 1956.0f
        0x44d00000    # 1664.0f
    .end array-data

    :array_152
    .array-data 4
        0x44080000    # 544.0f
        0x44c42000    # 1569.0f
        0x4543a000    # 3130.0f
        0x44378000    # 734.0f
        0x43350000    # 181.0f
        0x450ff000    # 2303.0f
        0x452cf000    # 2767.0f
        0x44b78000    # 1468.0f
        0x4462c000    # 907.0f
        0x450ff000    # 2303.0f
        0x455a5000    # 3493.0f
        0x44b78000    # 1468.0f
        0x4462c000    # 907.0f
        0x4450c000    # 835.0f
        0x455a5000    # 3493.0f
        0x0
        0x43350000    # 181.0f
        0x4450c000    # 835.0f
        0x452cf000    # 2767.0f
        0x0
        0x43350000    # 181.0f
        0x450ff000    # 2303.0f
        0x452cf000    # 2767.0f
        0x44b78000    # 1468.0f
    .end array-data

    :array_186
    .array-data 4
        0x43e68000    # 461.0f
        0x44dde000    # 1775.0f
        0x456ce000    # 3790.0f
        0x441a0000    # 616.0f
        0x43240000    # 164.0f
        0x45156000    # 2390.0f
        0x455a5000    # 3493.0f
        0x4499e000    # 1231.0f
        0x443d4000    # 757.0f
        0x45156000    # 2390.0f
        0x457f6000    # 4086.0f
        0x4499e000    # 1231.0f
        0x443d4000    # 757.0f
        0x4490e000    # 1159.0f
        0x457f6000    # 4086.0f
        0x0
        0x43240000    # 164.0f
        0x4490e000    # 1159.0f
        0x455a5000    # 3493.0f
        0x0
        0x43240000    # 164.0f
        0x45156000    # 2390.0f
        0x455a5000    # 3493.0f
        0x4499e000    # 1231.0f
    .end array-data

    :array_1ba
    .array-data 4
        0x43b40000    # 360.0f
        0x44f0a000    # 1925.0f
        0x45708000    # 3848.0f
        0x44d9e000    # 1743.0f
        0x42ec0000    # 118.0f
        0x4516c000    # 2412.0f
        0x45616000    # 3606.0f
        0x450b6000    # 2230.0f
        0x44168000    # 602.0f
        0x4516c000    # 2412.0f
        0x457fa000    # 4090.0f
        0x450b6000    # 2230.0f
        0x44168000    # 602.0f
        0x44b3a000    # 1437.0f
        0x457fa000    # 4090.0f
        0x449ce000    # 1255.0f
        0x42ec0000    # 118.0f
        0x44b3a000    # 1437.0f
        0x45616000    # 3606.0f
        0x449ce000    # 1255.0f
        0x42ec0000    # 118.0f
        0x4516c000    # 2412.0f
        0x45616000    # 3606.0f
        0x450b6000    # 2230.0f
    .end array-data

    :array_1ee
    .array-data 4
        0x438d8000    # 283.0f
        0x45029000    # 2089.0f
        0x45559000    # 3417.0f
        0x44e78000    # 1852.0f
        0x42bc0000    # 94.0f
        0x451a3000    # 2467.0f
        0x4549c000    # 3228.0f
        0x450b6000    # 2230.0f
        0x43ec0000    # 472.0f
        0x451a3000    # 2467.0f
        0x45616000    # 3606.0f
        0x450b6000    # 2230.0f
        0x43ec0000    # 472.0f
        0x44d5e000    # 1711.0f
        0x45616000    # 3606.0f
        0x44b84000    # 1474.0f
        0x42bc0000    # 94.0f
        0x44d5e000    # 1711.0f
        0x4549c000    # 3228.0f
        0x44b84000    # 1474.0f
        0x42bc0000    # 94.0f
        0x451a3000    # 2467.0f
        0x4549c000    # 3228.0f
        0x450b6000    # 2230.0f
    .end array-data

    :array_222
    .array-data 4
        0x435d0000    # 221.0f
        0x450a0000    # 2208.0f
        0x4540a000    # 3082.0f
        0x44f38000    # 1948.0f
        0x42960000    # 75.0f
        0x451ba000    # 2490.0f
        0x45378000    # 2936.0f
        0x450b6000    # 2230.0f
        0x43b78000    # 367.0f
        0x451ba000    # 2490.0f
        0x4549c000    # 3228.0f
        0x450b6000    # 2230.0f
        0x43b78000    # 367.0f
        0x44f0c000    # 1926.0f
        0x4549c000    # 3228.0f
        0x44d04000    # 1666.0f
        0x42960000    # 75.0f
        0x44f0c000    # 1926.0f
        0x45378000    # 2936.0f
        0x44d04000    # 1666.0f
        0x42960000    # 75.0f
        0x451ba000    # 2490.0f
        0x45378000    # 2936.0f
        0x450b6000    # 2230.0f
    .end array-data

    :array_256
    .array-data 4
        0x432b0000    # 171.0f
        0x45116000    # 2326.0f
        0x45262000    # 2658.0f
        0x44fc0000    # 2016.0f
        0x42780000    # 62.0f
        0x451ec000    # 2540.0f
        0x451f5000    # 2549.0f
        0x450b6000    # 2230.0f
        0x438c0000    # 280.0f
        0x451ec000    # 2540.0f
        0x452cf000    # 2767.0f
        0x450b6000    # 2230.0f
        0x438c0000    # 280.0f
        0x45040000    # 2112.0f
        0x452cf000    # 2767.0f
        0x44e14000    # 1802.0f
        0x42780000    # 62.0f
        0x45040000    # 2112.0f
        0x451f5000    # 2549.0f
        0x44e14000    # 1802.0f
        0x42780000    # 62.0f
        0x451ec000    # 2540.0f
        0x451f5000    # 2549.0f
        0x450b6000    # 2230.0f
    .end array-data

    :array_28a
    .array-data 4
        0x43090000    # 137.0f
        0x45161000    # 2401.0f
        0x450f7000    # 2295.0f
        0x4501b000    # 2075.0f
        0x424c0000    # 51.0f
        0x451fc000    # 2556.0f
        0x450a1000    # 2209.0f
        0x450b6000    # 2230.0f
        0x435e0000    # 222.0f
        0x451fc000    # 2556.0f
        0x4514c000    # 2380.0f
        0x450b6000    # 2230.0f
        0x435e0000    # 222.0f
        0x450c5000    # 2245.0f
        0x4514c000    # 2380.0f
        0x44efe000    # 1919.0f
        0x424c0000    # 51.0f
        0x450c5000    # 2245.0f
        0x450a1000    # 2209.0f
        0x44efe000    # 1919.0f
        0x424c0000    # 51.0f
        0x451fc000    # 2556.0f
        0x450a1000    # 2209.0f
        0x450b6000    # 2230.0f
    .end array-data

    :array_2be
    .array-data 4
        0x3ff1eb85
        -0x41b33333
    .end array-data

    :array_2c6
    .array-data 4
        0x3f8b851f
        0x3ea3d70a
    .end array-data

    :array_2ce
    .array-data 4
        0x3f428f5c
        0x3ca3d70a
    .end array-data

    :array_2d6
    .array-data 4
        0x3eeb851f
        0x3f3d70a4
    .end array-data

    :array_2de
    .array-data 4
        -0x415c28f6
        -0x41dc28f6
    .end array-data

    :array_2e6
    .array-data 4
        -0x41051eb8
        0x3f19999a
    .end array-data

    :array_2ee
    .array-data 4
        -0x40b33333
        0x3db851ec
    .end array-data

    :array_2f6
    .array-data 4
        0x3f6147ae
        0x3c23d70a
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

    .line 63
    const v0, 0x3f4ccccd

    iput v0, p0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->speedAcc:F

    .line 64
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->plusXDirectionForInitAnimation:F

    .line 65
    const v0, -0x41b33333

    iput v0, p0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->plusTangramAlpha:F

    .line 67
    return-void
.end method


# virtual methods
.method protected calculateFrame()V
    .registers 2

    .line 115
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->checkIsDoneShowing()Z

    move-result v0

    if-nez v0, :cond_f

    .line 116
    iget v0, p0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->showEasing:F

    invoke-virtual {p0, v0}, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->setTangramEasing(F)V

    .line 117
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->moveProgress()V

    goto :goto_17

    .line 119
    :cond_f
    iget v0, p0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->tiltEasing:F

    invoke-virtual {p0, v0}, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->setTangramEasing(F)V

    .line 120
    invoke-virtual {p0}, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->moveRight()V

    .line 123
    :goto_17
    return-void
.end method

.method protected getTextureMapData()Lcom/android/systemui/infinity/tangram/TangramMapData;
    .registers 13

    .line 82
    new-instance v0, Lcom/android/systemui/infinity/tangram/TangramMapData;

    invoke-direct {v0}, Lcom/android/systemui/infinity/tangram/TangramMapData;-><init>()V

    .line 83
    .local v0, "data":Lcom/android/systemui/infinity/tangram/TangramMapData;
    const v1, 0x7f080363

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapId:I

    .line 84
    const v1, 0x457fa000    # 4090.0f

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapWidth:F

    .line 85
    const v2, 0x450b6000    # 2230.0f

    iput v2, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapHeight:F

    .line 86
    const/high16 v3, 0x45390000    # 2960.0f

    iput v3, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->previewHeight:F

    .line 87
    const/high16 v4, 0x44b40000    # 1440.0f

    iput v4, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->previewWidth:F

    .line 88
    sget-object v5, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->VERTEX_DATA:[[F

    iput-object v5, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    .line 90
    const v5, 0x40038e39

    .line 92
    .local v5, "ratio":F
    const/4 v6, 0x0

    move v7, v6

    .local v7, "i":I
    :goto_25
    sget-object v8, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->PSD_VERTEX_DATA:[[F

    array-length v8, v8

    if-ge v7, v8, :cond_84

    .line 93
    move v8, v6

    .local v8, "j":I
    :goto_2b
    sget-object v9, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->PSD_VERTEX_DATA:[[F

    aget-object v9, v9, v7

    array-length v9, v9

    if-ge v8, v9, :cond_81

    .line 94
    rem-int/lit8 v9, v8, 0x4

    const/high16 v10, 0x3f000000    # 0.5f

    if-nez v9, :cond_46

    .line 95
    iget-object v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v9, v9, v7

    sget-object v11, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->PSD_VERTEX_DATA:[[F

    aget-object v11, v11, v7

    aget v11, v11, v8

    div-float/2addr v11, v4

    sub-float/2addr v11, v10

    aput v11, v9, v8

    .line 97
    :cond_46
    rem-int/lit8 v9, v8, 0x4

    const/4 v11, 0x1

    if-ne v9, v11, :cond_5a

    .line 98
    iget-object v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v9, v9, v7

    sget-object v11, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->PSD_VERTEX_DATA:[[F

    aget-object v11, v11, v7

    aget v11, v11, v8

    div-float/2addr v11, v3

    sub-float/2addr v10, v11

    mul-float/2addr v10, v5

    aput v10, v9, v8

    .line 100
    :cond_5a
    rem-int/lit8 v9, v8, 0x4

    const/4 v10, 0x2

    if-ne v9, v10, :cond_6c

    .line 101
    iget-object v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v9, v9, v7

    sget-object v10, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->PSD_VERTEX_DATA:[[F

    aget-object v10, v10, v7

    aget v10, v10, v8

    div-float/2addr v10, v1

    aput v10, v9, v8

    .line 103
    :cond_6c
    rem-int/lit8 v9, v8, 0x4

    const/4 v10, 0x3

    if-ne v9, v10, :cond_7e

    .line 104
    iget-object v9, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v9, v9, v7

    sget-object v10, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->PSD_VERTEX_DATA:[[F

    aget-object v10, v10, v7

    aget v10, v10, v8

    div-float/2addr v10, v2

    aput v10, v9, v8

    .line 93
    :cond_7e
    add-int/lit8 v8, v8, 0x1

    goto :goto_2b

    .line 92
    .end local v8    # "j":I
    :cond_81
    add-int/lit8 v7, v7, 0x1

    goto :goto_25

    .line 108
    .end local v7    # "i":I
    :cond_84
    const/4 v1, 0x5

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    .line 109
    return-object v0
.end method

.method public onSurfaceCreated()V
    .registers 6

    .line 71
    invoke-super {p0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->onSurfaceCreated()V

    .line 74
    const/4 v0, 0x0

    move v1, v0

    .local v1, "i":I
    :goto_5
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_31

    .line 75
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    sget-object v3, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->hidePosition:[[F

    aget-object v3, v3, v1

    aget v3, v3, v0

    iput v3, v2, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveX:F

    .line 76
    iget-object v2, p0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    sget-object v3, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;->hidePosition:[[F

    aget-object v3, v3, v1

    const/4 v4, 0x1

    aget v3, v3, v4

    iput v3, v2, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveY:F

    .line 74
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 78
    .end local v1    # "i":I
    :cond_31
    return-void
.end method
