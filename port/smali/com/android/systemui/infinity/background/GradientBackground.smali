.class public Lcom/android/systemui/infinity/background/GradientBackground;
.super Ljava/lang/Object;
.source "GradientBackground.java"


# static fields
.field private static final COLOR_COMPONENT_COUNT:I = 0x3

.field private static final POSITION_COMPONENT_COUNT:I = 0x2

.field private static final STRIDE:I = 0x14


# instance fields
.field private gridentData:[F

.field imageHeight:F

.field private inputColor:[[F

.field private inputPosition:[F

.field private final vertexArray:Lcom/android/systemui/infinity/common/VertexArray;


# direct methods
.method public constructor <init>([F[[FF)V
    .registers 6
    .param p1, "inputPosition"    # [F
    .param p2, "inputColor"    # [[F
    .param p3, "imageHeight"    # F

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const/high16 v0, 0x45390000    # 2960.0f

    iput v0, p0, Lcom/android/systemui/infinity/background/GradientBackground;->imageHeight:F

    .line 101
    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    .line 102
    invoke-virtual {p2}, [[F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    .line 103
    iput p3, p0, Lcom/android/systemui/infinity/background/GradientBackground;->imageHeight:F

    .line 104
    invoke-direct {p0}, Lcom/android/systemui/infinity/background/GradientBackground;->transformGrident()V

    .line 105
    new-instance v0, Lcom/android/systemui/infinity/common/VertexArray;

    iget-object v1, p0, Lcom/android/systemui/infinity/background/GradientBackground;->gridentData:[F

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/common/VertexArray;-><init>([F)V

    iput-object v0, p0, Lcom/android/systemui/infinity/background/GradientBackground;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    .line 106
    return-void
.end method

.method private transformGrident()V
    .registers 19

    .line 26
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x5

    mul-int/2addr v1, v3

    const/4 v4, 0x6

    mul-int/2addr v1, v4

    new-array v1, v1, [F

    iput-object v1, v0, Lcom/android/systemui/infinity/background/GradientBackground;->gridentData:[F

    .line 28
    const/4 v1, 0x0

    move v5, v1

    .local v5, "i":I
    :goto_11
    iget-object v6, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    array-length v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    if-ge v5, v6, :cond_2a

    .line 29
    iget-object v6, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    const/high16 v8, 0x3f800000    # 1.0f

    iget-object v9, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    aget v9, v9, v5

    iget v10, v0, Lcom/android/systemui/infinity/background/GradientBackground;->imageHeight:F

    div-float/2addr v9, v10

    mul-float/2addr v9, v7

    sub-float/2addr v8, v9

    aput v8, v6, v5

    .line 28
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 32
    .end local v5    # "i":I
    :cond_2a
    move v5, v1

    .restart local v5    # "i":I
    :goto_2b
    iget-object v6, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    array-length v6, v6

    if-ge v5, v6, :cond_4d

    .line 33
    iget-object v6, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v6, v6, v5

    .line 34
    .local v6, "temp":[F
    move v8, v1

    .local v8, "j":I
    :goto_35
    array-length v9, v6

    if-ge v8, v9, :cond_4a

    .line 35
    iget-object v9, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v9, v9, v5

    iget-object v10, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v10, v10, v5

    aget v10, v10, v8

    const/high16 v11, 0x437f0000    # 255.0f

    div-float/2addr v10, v11

    aput v10, v9, v8

    .line 34
    add-int/lit8 v8, v8, 0x1

    goto :goto_35

    .line 32
    .end local v6    # "temp":[F
    .end local v8    # "j":I
    :cond_4a
    add-int/lit8 v5, v5, 0x1

    goto :goto_2b

    .line 39
    .end local v5    # "i":I
    :cond_4d
    move v5, v1

    .restart local v5    # "i":I
    :goto_4e
    iget-object v6, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    array-length v6, v6

    sub-int/2addr v6, v2

    if-ge v5, v6, :cond_1a7

    .line 41
    move v6, v1

    .local v6, "j":I
    :goto_55
    if-ge v6, v4, :cond_1a2

    .line 43
    const/high16 v8, 0x3f000000    # 0.5f

    .line 44
    .local v8, "positionX":F
    const/4 v9, 0x0

    .line 46
    .local v9, "positionY":F
    const/4 v10, 0x0

    .line 47
    .local v10, "colorR":F
    const/4 v11, 0x0

    .line 48
    .local v11, "colorG":F
    const/4 v12, 0x0

    .line 51
    .local v12, "colorB":F
    const/4 v13, 0x2

    if-nez v6, :cond_a3

    .line 52
    const/4 v8, 0x0

    .line 53
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    add-int/lit8 v15, v5, 0x1

    aget v14, v14, v15

    iget-object v15, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    aget v15, v15, v5

    add-float/2addr v14, v15

    div-float v9, v14, v7

    .line 54
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v14, v14, v1

    iget-object v15, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v16, v5, 0x1

    aget-object v15, v15, v16

    aget v15, v15, v1

    add-float/2addr v14, v15

    div-float v10, v14, v7

    .line 55
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v14, v14, v2

    iget-object v15, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v16, v5, 0x1

    aget-object v15, v15, v16

    aget v15, v15, v2

    add-float/2addr v14, v15

    div-float v11, v14, v7

    .line 56
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v14, v14, v13

    iget-object v15, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v16, v5, 0x1

    aget-object v15, v15, v16

    aget v13, v15, v13

    add-float/2addr v14, v13

    div-float v12, v14, v7

    goto/16 :goto_123

    .line 57
    :cond_a3
    if-eq v6, v2, :cond_103

    if-ne v6, v3, :cond_a8

    goto :goto_103

    .line 63
    :cond_a8
    if-ne v6, v13, :cond_cb

    .line 64
    const/high16 v8, 0x3f800000    # 1.0f

    .line 65
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    add-int/lit8 v15, v5, 0x1

    aget v9, v14, v15

    .line 66
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v15, v5, 0x1

    aget-object v14, v14, v15

    aget v10, v14, v1

    .line 67
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v15, v5, 0x1

    aget-object v14, v14, v15

    aget v11, v14, v2

    .line 68
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v15, v5, 0x1

    aget-object v14, v14, v15

    aget v12, v14, v13

    goto :goto_123

    .line 69
    :cond_cb
    const/4 v14, 0x3

    if-ne v6, v14, :cond_e7

    .line 70
    const/high16 v8, 0x3f800000    # 1.0f

    .line 71
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    aget v9, v14, v5

    .line 72
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v10, v14, v1

    .line 73
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v11, v14, v2

    .line 74
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v12, v14, v13

    goto :goto_123

    .line 75
    :cond_e7
    const/4 v14, 0x4

    if-ne v6, v14, :cond_123

    .line 76
    const/high16 v8, -0x40800000    # -1.0f

    .line 77
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    aget v9, v14, v5

    .line 78
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v10, v14, v1

    .line 79
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v11, v14, v2

    .line 80
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    aget-object v14, v14, v5

    aget v12, v14, v13

    goto :goto_123

    .line 58
    :cond_103
    :goto_103
    const/high16 v8, -0x40800000    # -1.0f

    .line 59
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputPosition:[F

    add-int/lit8 v15, v5, 0x1

    aget v9, v14, v15

    .line 60
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v15, v5, 0x1

    aget-object v14, v14, v15

    aget v10, v14, v1

    .line 61
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v15, v5, 0x1

    aget-object v14, v14, v15

    aget v11, v14, v2

    .line 62
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->inputColor:[[F

    add-int/lit8 v15, v5, 0x1

    aget-object v14, v14, v15

    aget v12, v14, v13

    .line 83
    :cond_123
    :goto_123
    mul-int/lit8 v13, v6, 0x5

    mul-int/lit8 v14, v5, 0x6

    mul-int/2addr v14, v3

    add-int/2addr v13, v14

    .line 84
    .local v13, "index":I
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->gridentData:[F

    aput v8, v14, v13

    .line 85
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->gridentData:[F

    add-int/lit8 v15, v13, 0x1

    aput v9, v14, v15

    .line 86
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->gridentData:[F

    add-int/lit8 v15, v13, 0x2

    aput v10, v14, v15

    .line 87
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->gridentData:[F

    add-int/lit8 v15, v13, 0x3

    aput v11, v14, v15

    .line 88
    iget-object v14, v0, Lcom/android/systemui/infinity/background/GradientBackground;->gridentData:[F

    add-int/lit8 v15, v13, 0x4

    aput v12, v14, v15

    .line 90
    const-string v14, "color"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "index = "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    const-string v1, "color"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "gridentData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v1, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    const-string v1, "color"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "gridentData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v1, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    const-string v1, "color"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "gridentData = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v1, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    .end local v8    # "positionX":F
    .end local v9    # "positionY":F
    .end local v10    # "colorR":F
    .end local v11    # "colorG":F
    .end local v12    # "colorB":F
    .end local v13    # "index":I
    add-int/lit8 v6, v6, 0x1

    const/4 v1, 0x0

    goto/16 :goto_55

    .line 39
    .end local v6    # "j":I
    :cond_1a2
    add-int/lit8 v5, v5, 0x1

    const/4 v1, 0x0

    goto/16 :goto_4e

    .line 96
    .end local v5    # "i":I
    :cond_1a7
    return-void
.end method


# virtual methods
.method public bindData(Lcom/android/systemui/infinity/common/ColorShaderProgram;)V
    .registers 7
    .param p1, "colorProgram"    # Lcom/android/systemui/infinity/common/ColorShaderProgram;

    .line 109
    iget-object v0, p0, Lcom/android/systemui/infinity/background/GradientBackground;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    invoke-virtual {p1}, Lcom/android/systemui/infinity/common/ColorShaderProgram;->getPositionAttributeLocation()I

    move-result v1

    const/16 v2, 0x14

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v3, v2}, Lcom/android/systemui/infinity/common/VertexArray;->setVertexAttribPointer(IIII)V

    .line 112
    iget-object v0, p0, Lcom/android/systemui/infinity/background/GradientBackground;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    .line 113
    invoke-virtual {p1}, Lcom/android/systemui/infinity/common/ColorShaderProgram;->getColorAttributeLocation()I

    move-result v1

    .line 112
    const/4 v4, 0x3

    invoke-virtual {v0, v3, v1, v4, v2}, Lcom/android/systemui/infinity/common/VertexArray;->setVertexAttribPointer(IIII)V

    .line 114
    return-void
.end method

.method public draw()V
    .registers 5

    .line 118
    iget-object v0, p0, Lcom/android/systemui/infinity/background/GradientBackground;->gridentData:[F

    array-length v0, v0

    div-int/lit8 v0, v0, 0x5

    const/4 v1, 0x6

    div-int/2addr v0, v1

    .line 119
    .local v0, "rectCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8
    if-ge v2, v0, :cond_12

    .line 120
    mul-int/lit8 v3, v2, 0x6

    invoke-static {v1, v3, v1}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 119
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 122
    .end local v2    # "i":I
    :cond_12
    return-void
.end method
