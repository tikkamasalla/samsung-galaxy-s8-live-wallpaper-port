.class public abstract Lcom/android/systemui/infinity/tangram/TangramSystem;
.super Ljava/lang/Object;
.source "TangramSystem.java"


# static fields
.field public static ONE_DIRECTION_TILT:Z


# instance fields
.field protected beforeTime:J

.field calculateHelper:Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

.field context:Landroid/content/Context;

.field protected datas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/infinity/tangram/TangramData;",
            ">;"
        }
    .end annotation
.end field

.field protected gyroMultiple:F

.field protected hideAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field protected hideingProgress:F

.field protected isLeft:Z

.field private mGlSurfaceView:Landroid/opengl/GLSurfaceView;

.field protected maxMoveDistance:F

.field protected maxMoveSpeed:F

.field protected now:J

.field protected overallAlpha:F

.field protected overallScale:F

.field protected plusTangramAlpha:F

.field protected plusXDirectionForInitAnimation:F

.field protected plusXDistanceForInitAnimation:F

.field protected rotateMaxBottom:F

.field protected rotateMaxTop:F

.field protected showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field protected showEasing:F

.field protected showingProgress:F

.field protected speedAcc:F

.field protected tagrams:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/infinity/tangram/Tangram;",
            ">;"
        }
    .end annotation
.end field

.field protected tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

.field protected targetGyroValue:F

.field public term:F

.field protected textureMap:I

.field protected textureProgram:Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;

.field protected tiltEasing:F

.field protected vertexData:[[F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 73
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->ONE_DIRECTION_TILT:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const/high16 v0, 0x42a00000    # 80.0f

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxTop:F

    .line 40
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxBottom:F

    .line 43
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->term:F

    .line 45
    const v1, 0x3dcccccd

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveDistance:F

    .line 46
    const v1, 0x3b902de0

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveSpeed:F

    .line 47
    const v1, 0x3e4ccccd

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showEasing:F

    .line 48
    const v1, 0x3db851ec

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tiltEasing:F

    .line 49
    const v1, 0x3fa66666

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->gyroMultiple:F

    .line 50
    const/high16 v1, 0x41200000    # 10.0f

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->speedAcc:F

    .line 52
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallAlpha:F

    .line 53
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallScale:F

    .line 54
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showingProgress:F

    .line 55
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideingProgress:F

    .line 57
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->isLeft:Z

    .line 58
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    .line 63
    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->plusXDirectionForInitAnimation:F

    .line 64
    const v1, 0x3e99999a

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->plusXDistanceForInitAnimation:F

    .line 67
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->plusTangramAlpha:F

    .line 77
    iput-object p1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->context:Landroid/content/Context;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tagrams:Ljava/util/ArrayList;

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 80
    invoke-virtual {p0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getTextureMapData()Lcom/android/systemui/infinity/tangram/TangramMapData;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    .line 82
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget-object v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    iput-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->vertexData:[[F

    .line 85
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createCalculateHelper()Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->calculateHelper:Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    .line 86
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->calculateHelper:Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    new-instance v1, Lcom/android/systemui/infinity/tangram/TangramSystem$1;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/tangram/TangramSystem$1;-><init>(Lcom/android/systemui/infinity/tangram/TangramSystem;)V

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLCalculateUpdateListener;)Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    .line 108
    return-void
.end method

.method static synthetic access$000(Lcom/android/systemui/infinity/tangram/TangramSystem;)V
    .registers 1
    .param p0, "x0"    # Lcom/android/systemui/infinity/tangram/TangramSystem;

    .line 32
    invoke-direct {p0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->invalidate()V

    return-void
.end method

.method private invalidate()V
    .registers 2

    .line 528
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_9

    .line 529
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 531
    :cond_9
    return-void
.end method


# virtual methods
.method protected abstract calculateFrame()V
.end method

.method protected checkIsDoneShowing()Z
    .registers 5

    .line 178
    const/4 v0, 0x1

    .line 179
    .local v0, "result":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 180
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, v2, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_1c

    .line 181
    const/4 v0, 0x0

    .line 182
    goto :goto_1f

    .line 179
    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 185
    .end local v1    # "i":I
    :cond_1f
    :goto_1f
    return v0
.end method

.method public draw([F[F[FFFF)V
    .registers 29
    .param p1, "modelViewProjectionMatrix"    # [F
    .param p2, "viewMatrix"    # [F
    .param p3, "projectionMatrix"    # [F
    .param p4, "scale"    # F
    .param p5, "translationX"    # F
    .param p6, "translationY"    # F

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    .line 482
    const/4 v9, 0x0

    move v1, v9

    .local v1, "i":I
    :goto_8
    move v10, v1

    .end local v1    # "i":I
    .local v10, "i":I
    iget-object v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tagrams:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v10, v1, :cond_b9

    .line 483
    iget-object v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tagrams:Ljava/util/ArrayList;

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/android/systemui/infinity/tangram/Tangram;

    .line 484
    .local v11, "triangle":Lcom/android/systemui/infinity/tangram/Tangram;
    iget-object v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/android/systemui/infinity/tangram/TangramData;

    .line 486
    .local v12, "data":Lcom/android/systemui/infinity/tangram/TangramData;
    iget v13, v12, Lcom/android/systemui/infinity/tangram/TangramData;->pivotX:F

    .line 488
    .local v13, "pivotPoint":F
    iget v1, v12, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v1, v14, v1

    iget v2, v12, Lcom/android/systemui/infinity/tangram/TangramData;->rotateY:F

    mul-float v15, v1, v2

    .line 489
    .local v15, "targetDegree":F
    iget-object v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->plusXDirectionForInitAnimation:F

    iget v3, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->plusXDistanceForInitAnimation:F

    mul-float/2addr v2, v3

    iget v3, v12, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v3, v14, v3

    mul-float/2addr v2, v3

    iput v2, v1, Lcom/android/systemui/infinity/tangram/TangramData;->plusMoveX:F

    .line 491
    iget v1, v12, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget v2, v12, Lcom/android/systemui/infinity/tangram/TangramData;->plusMoveX:F

    add-float/2addr v1, v2

    iget v2, v12, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveX:F

    iget v3, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideingProgress:F

    mul-float/2addr v2, v3

    add-float v16, v1, v2

    .line 493
    .local v16, "movementX":F
    iget v1, v12, Lcom/android/systemui/infinity/tangram/TangramData;->plusHideMoveY:F

    iget v2, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideingProgress:F

    mul-float v17, v1, v2

    .line 495
    .local v17, "movementY":F
    nop

    .line 499
    iget v1, v12, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    iget v2, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallAlpha:F

    mul-float v18, v1, v2

    .line 501
    .local v18, "alpha":F
    invoke-static {v8, v9}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 502
    const/high16 v1, -0x3f400000    # -6.0f

    const/4 v6, 0x0

    invoke-static {v8, v9, v6, v6, v1}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 503
    move/from16 v5, p4

    invoke-static {v8, v9, v5, v5, v14}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    .line 505
    invoke-static {v8, v9, v13, v6, v6}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 506
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x0

    move-object v1, v8

    move v3, v15

    move/from16 v5, v19

    move v14, v6

    move/from16 v6, v20

    invoke-static/range {v1 .. v6}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    .line 507
    neg-float v1, v13

    invoke-static {v8, v9, v1, v14, v14}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 509
    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, v7

    move-object/from16 v3, p3

    move-object v5, v8

    invoke-static/range {v1 .. v6}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 510
    iget v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallScale:F

    iget v2, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallScale:F

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v7, v9, v1, v2, v3}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    .line 511
    move/from16 v6, p5

    move/from16 v5, p6

    invoke-static {v7, v9, v6, v5, v14}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 513
    iget-object v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->textureProgram:Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;

    invoke-virtual {v1}, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->useProgram()V

    .line 514
    iget-object v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->textureProgram:Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;

    iget v3, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->textureMap:I

    move-object v2, v7

    move/from16 v4, v16

    move/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v1 .. v6}, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->setUniforms([FIFFF)V

    .line 516
    iget-object v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->textureProgram:Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;

    invoke-virtual {v11, v1}, Lcom/android/systemui/infinity/tangram/Tangram;->bindData(Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;)V

    .line 518
    invoke-virtual {v11}, Lcom/android/systemui/infinity/tangram/Tangram;->drawRect()V

    .line 482
    .end local v11    # "triangle":Lcom/android/systemui/infinity/tangram/Tangram;
    .end local v12    # "data":Lcom/android/systemui/infinity/tangram/TangramData;
    .end local v13    # "pivotPoint":F
    .end local v15    # "targetDegree":F
    .end local v16    # "movementX":F
    .end local v17    # "movementY":F
    .end local v18    # "alpha":F
    add-int/lit8 v1, v10, 0x1

    .end local v10    # "i":I
    .restart local v1    # "i":I
    goto/16 :goto_8

    .line 521
    .end local v1    # "i":I
    :cond_b9
    return-void
.end method

.method public getLinearTargetPosition(FF)F
    .registers 6
    .param p1, "targetPosition"    # F
    .param p2, "currentPosition"    # F

    .line 197
    sub-float v0, p1, p2

    const v1, 0x3ba3d70a

    mul-float/2addr v0, v1

    .line 198
    .local v0, "dx":F
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveSpeed:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1a

    .line 199
    iget v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveSpeed:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    div-float v2, v0, v2

    mul-float v0, v1, v2

    .line 202
    :cond_1a
    add-float v1, p2, v0

    .line 203
    .local v1, "result":F
    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveDistance:F

    neg-float v2, v2

    cmpg-float v2, v1, v2

    if-gez v2, :cond_26

    .line 204
    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveDistance:F

    neg-float v1, v2

    .line 207
    :cond_26
    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveDistance:F

    cmpl-float v2, v1, v2

    if-lez v2, :cond_2e

    .line 208
    iget v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveDistance:F

    .line 210
    :cond_2e
    return v1
.end method

.method protected abstract getTextureMapData()Lcom/android/systemui/infinity/tangram/TangramMapData;
.end method

.method public hide(Z)V
    .registers 5
    .param p1, "withAnimation"    # Z

    .line 264
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->calculateHelper:Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->stop()V

    .line 266
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_e

    .line 267
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 269
    :cond_e
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_17

    .line 270
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 273
    :cond_17
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_45

    .line 274
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideingProgress:F

    invoke-virtual {v1, v2, v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x2ee

    .line 275
    invoke-virtual {v0, v1, v2}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineOut33;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineOut33;-><init>()V

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/tangram/TangramSystem$3;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/tangram/TangramSystem$3;-><init>(Lcom/android/systemui/infinity/tangram/TangramSystem;)V

    .line 276
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 286
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    goto :goto_4f

    .line 288
    :cond_45
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideingProgress:F

    .line 289
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallAlpha:F

    .line 290
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallScale:F

    .line 291
    invoke-direct {p0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->invalidate()V

    .line 293
    :goto_4f
    return-void
.end method

.method protected makeTangramData()V
    .registers 10

    .line 137
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->vertexData:[[F

    array-length v0, v0

    .line 139
    .local v0, "rectCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    if-ge v1, v0, :cond_91

    .line 140
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->vertexData:[[F

    aget-object v2, v2, v1

    .line 141
    .local v2, "result":[F
    new-instance v3, Lcom/android/systemui/infinity/tangram/TangramData;

    invoke-direct {v3, v1}, Lcom/android/systemui/infinity/tangram/TangramData;-><init>(I)V

    .line 143
    .local v3, "aData":Lcom/android/systemui/infinity/tangram/TangramData;
    const/4 v4, 0x4

    aget v5, v2, v4

    iput v5, v3, Lcom/android/systemui/infinity/tangram/TangramData;->minX:F

    .line 144
    const/16 v5, 0x8

    aget v5, v2, v5

    iput v5, v3, Lcom/android/systemui/infinity/tangram/TangramData;->maxX:F

    .line 146
    iget v5, v3, Lcom/android/systemui/infinity/tangram/TangramData;->maxX:F

    iget v6, v3, Lcom/android/systemui/infinity/tangram/TangramData;->minX:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_2a

    .line 147
    iget v5, v3, Lcom/android/systemui/infinity/tangram/TangramData;->maxX:F

    .line 148
    .local v5, "temp":F
    iget v6, v3, Lcom/android/systemui/infinity/tangram/TangramData;->minX:F

    iput v6, v3, Lcom/android/systemui/infinity/tangram/TangramData;->maxX:F

    .line 149
    iput v5, v3, Lcom/android/systemui/infinity/tangram/TangramData;->minX:F

    .line 152
    .end local v5    # "temp":F
    :cond_2a
    iget v5, v3, Lcom/android/systemui/infinity/tangram/TangramData;->maxX:F

    iget v6, v3, Lcom/android/systemui/infinity/tangram/TangramData;->minX:F

    sub-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    iget v6, v3, Lcom/android/systemui/infinity/tangram/TangramData;->minX:F

    add-float/2addr v5, v6

    iput v5, v3, Lcom/android/systemui/infinity/tangram/TangramData;->pivotX:F

    .line 153
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/high16 v6, 0x42200000    # 40.0f

    const/high16 v7, 0x42700000    # 60.0f

    if-nez v5, :cond_4a

    .line 154
    iput v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxTop:F

    .line 155
    iput v7, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxBottom:F

    .line 156
    iget v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxTop:F

    iput v4, v3, Lcom/android/systemui/infinity/tangram/TangramData;->rotateY:F

    goto :goto_88

    .line 157
    :cond_4a
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v8, 0x1

    if-ne v5, v8, :cond_63

    .line 158
    iput v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxTop:F

    .line 159
    iput v7, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxBottom:F

    .line 160
    div-int/lit8 v4, v0, 0x2

    if-ge v1, v4, :cond_5e

    .line 161
    iget v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxTop:F

    iput v4, v3, Lcom/android/systemui/infinity/tangram/TangramData;->rotateY:F

    goto :goto_88

    .line 163
    :cond_5e
    iget v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->rotateMaxBottom:F

    iput v4, v3, Lcom/android/systemui/infinity/tangram/TangramData;->rotateY:F

    goto :goto_88

    .line 165
    :cond_63
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v6, 0x3

    if-eq v5, v6, :cond_85

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_72

    goto :goto_85

    .line 168
    :cond_72
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    if-ne v5, v4, :cond_7b

    .line 169
    iput v7, v3, Lcom/android/systemui/infinity/tangram/TangramData;->rotateY:F

    goto :goto_88

    .line 170
    :cond_7b
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_88

    .line 171
    iput v7, v3, Lcom/android/systemui/infinity/tangram/TangramData;->rotateY:F

    goto :goto_88

    .line 167
    :cond_85
    :goto_85
    const/4 v4, 0x0

    iput v4, v3, Lcom/android/systemui/infinity/tangram/TangramData;->rotateY:F

    .line 173
    :cond_88
    :goto_88
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    .end local v2    # "result":[F
    .end local v3    # "aData":Lcom/android/systemui/infinity/tangram/TangramData;
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_4

    .line 175
    .end local v1    # "i":I
    :cond_91
    return-void
.end method

.method protected moveLeft()V
    .registers 9

    .line 362
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v0, :cond_f7

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    if-ne v0, v3, :cond_11

    goto/16 :goto_f7

    .line 386
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v4, 0x3

    if-eq v0, v4, :cond_95

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    if-eq v0, v2, :cond_95

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_26

    goto :goto_95

    .line 403
    :cond_26
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1c9

    .line 405
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v3

    .local v0, "i":I
    :goto_34
    if-ltz v0, :cond_1c9

    .line 406
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v3

    if-ne v0, v1, :cond_5a

    .line 407
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 408
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 407
    invoke-virtual {p0, v2, v4}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getLinearTargetPosition(FF)F

    move-result v2

    iput v2, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    goto :goto_92

    .line 410
    :cond_5a
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 411
    .local v1, "targetPosition":F
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, v2, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    sub-float v2, v1, v2

    .line 412
    .local v2, "dx":F
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 413
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    iput v5, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 405
    .end local v1    # "targetPosition":F
    .end local v2    # "dx":F
    :goto_92
    add-int/lit8 v0, v0, -0x1

    goto :goto_34

    .line 390
    .end local v0    # "i":I
    :cond_95
    :goto_95
    nop

    .local v1, "i":I
    :goto_96
    move v0, v1

    .end local v1    # "i":I
    .restart local v0    # "i":I
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c9

    .line 391
    if-nez v0, :cond_bc

    .line 392
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 393
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v3, v3, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 392
    invoke-virtual {p0, v2, v3}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getLinearTargetPosition(FF)F

    move-result v2

    iput v2, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    goto :goto_f4

    .line 395
    :cond_bc
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 396
    .local v1, "targetPosition":F
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, v2, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    sub-float v2, v1, v2

    .line 397
    .restart local v2    # "dx":F
    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 398
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    iput v4, v3, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 390
    .end local v1    # "targetPosition":F
    .end local v2    # "dx":F
    :goto_f4
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "i":I
    .local v1, "i":I
    goto :goto_96

    .line 363
    .end local v1    # "i":I
    :cond_f7
    :goto_f7
    nop

    .restart local v1    # "i":I
    :goto_f8
    move v0, v1

    .end local v1    # "i":I
    .restart local v0    # "i":I
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    div-int/2addr v1, v2

    if-ge v0, v1, :cond_15a

    .line 364
    if-nez v0, :cond_11f

    .line 365
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 366
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 365
    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getLinearTargetPosition(FF)F

    move-result v4

    iput v4, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    goto :goto_157

    .line 368
    :cond_11f
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 369
    .local v1, "targetPosition":F
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    sub-float v4, v1, v4

    .line 370
    .local v4, "dx":F
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget-object v7, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 371
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v7, v7, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    iput v6, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 363
    .end local v1    # "targetPosition":F
    .end local v4    # "dx":F
    :goto_157
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "i":I
    .local v1, "i":I
    goto :goto_f8

    .line 374
    .end local v1    # "i":I
    :cond_15a
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v3

    .restart local v0    # "i":I
    :goto_161
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    div-int/2addr v1, v2

    if-lt v0, v1, :cond_1c9

    .line 375
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v3

    if-ne v0, v1, :cond_18e

    .line 376
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 377
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 376
    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getLinearTargetPosition(FF)F

    move-result v4

    iput v4, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    goto :goto_1c6

    .line 379
    :cond_18e
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 380
    .local v1, "targetPosition":F
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    sub-float v4, v1, v4

    .line 381
    .restart local v4    # "dx":F
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget-object v7, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 382
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v7, v7, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    iput v6, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 374
    .end local v1    # "targetPosition":F
    .end local v4    # "dx":F
    :goto_1c6
    add-int/lit8 v0, v0, -0x1

    goto :goto_161

    .line 417
    .end local v0    # "i":I
    :cond_1c9
    return-void
.end method

.method protected moveProgress()V
    .registers 10

    .line 297
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const v3, 0x3a83126f

    const/4 v4, 0x1

    if-eqz v0, :cond_11b

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    if-ne v0, v4, :cond_14

    goto/16 :goto_11b

    .line 326
    :cond_14
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    if-eq v0, v2, :cond_a9

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v2, 0x4

    if-eq v0, v2, :cond_a9

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_2a

    goto/16 :goto_a9

    .line 342
    :cond_2a
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_20d

    .line 344
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v4

    .local v0, "i":I
    :goto_38
    if-ltz v0, :cond_20d

    .line 345
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v4

    if-ne v0, v1, :cond_50

    .line 346
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showingProgress:F

    iput v2, v1, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    goto :goto_a6

    .line 348
    :cond_50
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 349
    .local v1, "targetProgress":F
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, v2, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v2, v1, v2

    .line 350
    .local v2, "dProgress":F
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    iget-object v7, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 351
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v7, v7, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v7, v2

    add-float/2addr v6, v7

    iput v6, v5, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 352
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v5, v1, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v5, v5, v3

    if-gez v5, :cond_a6

    .line 353
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iput v1, v5, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 344
    .end local v1    # "targetProgress":F
    .end local v2    # "dProgress":F
    :cond_a6
    :goto_a6
    add-int/lit8 v0, v0, -0x1

    goto :goto_38

    .line 329
    .end local v0    # "i":I
    :cond_a9
    :goto_a9
    nop

    .local v1, "i":I
    :goto_aa
    move v0, v1

    .end local v1    # "i":I
    .restart local v0    # "i":I
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_20d

    .line 330
    if-nez v0, :cond_c2

    .line 331
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showingProgress:F

    iput v2, v1, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    goto :goto_118

    .line 333
    :cond_c2
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 334
    .local v1, "targetProgress":F
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, v2, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v2, v1, v2

    .line 335
    .restart local v2    # "dProgress":F
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 336
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    iput v5, v4, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 337
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v4, v1, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v3

    if-gez v4, :cond_118

    .line 338
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iput v1, v4, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 329
    .end local v1    # "targetProgress":F
    .end local v2    # "dProgress":F
    :cond_118
    :goto_118
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "i":I
    .local v1, "i":I
    goto :goto_aa

    .line 299
    .end local v1    # "i":I
    :cond_11b
    :goto_11b
    nop

    .restart local v1    # "i":I
    :goto_11c
    move v0, v1

    .end local v1    # "i":I
    .restart local v0    # "i":I
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    div-int/2addr v1, v2

    if-ge v0, v1, :cond_18e

    .line 300
    if-nez v0, :cond_135

    .line 301
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showingProgress:F

    iput v5, v1, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    goto :goto_18b

    .line 303
    :cond_135
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v5, v0, -0x1

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 304
    .local v1, "targetProgress":F
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v5, v1, v5

    .line 305
    .local v5, "dProgress":F
    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v7, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v7, v7, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    iget-object v8, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 306
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v8, v8, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v8, v5

    add-float/2addr v7, v8

    iput v7, v6, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 307
    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v6, v1, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v3

    if-gez v6, :cond_18b

    .line 308
    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iput v1, v6, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 299
    .end local v1    # "targetProgress":F
    .end local v5    # "dProgress":F
    :cond_18b
    :goto_18b
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "i":I
    .local v1, "i":I
    goto :goto_11c

    .line 313
    .end local v1    # "i":I
    :cond_18e
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v4

    .restart local v0    # "i":I
    :goto_195
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    div-int/2addr v1, v2

    if-lt v0, v1, :cond_20d

    .line 314
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v4

    if-ne v0, v1, :cond_1b4

    .line 315
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showingProgress:F

    iput v5, v1, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    goto :goto_20a

    .line 317
    :cond_1b4
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v5, v0, 0x1

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 318
    .local v1, "targetProgress":F
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v5, v1, v5

    .line 319
    .restart local v5    # "dProgress":F
    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v7, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v7, v7, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    iget-object v8, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 320
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v8, v8, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v8, v5

    add-float/2addr v7, v8

    iput v7, v6, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 321
    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    sub-float v6, v1, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v3

    if-gez v6, :cond_20a

    .line 322
    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iput v1, v6, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 313
    .end local v1    # "targetProgress":F
    .end local v5    # "dProgress":F
    :cond_20a
    :goto_20a
    add-int/lit8 v0, v0, -0x1

    goto :goto_195

    .line 358
    .end local v0    # "i":I
    :cond_20d
    return-void
.end method

.method protected moveRight()V
    .registers 9

    .line 421
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_f5

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    if-ne v0, v2, :cond_10

    goto/16 :goto_f5

    .line 446
    :cond_10
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v3, 0x3

    if-eq v0, v3, :cond_8d

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    if-eq v0, v1, :cond_8d

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_25

    goto :goto_8d

    .line 462
    :cond_25
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramMapData;->objectType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1cd

    .line 464
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2d
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1cd

    .line 465
    if-nez v0, :cond_52

    .line 466
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 467
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v3, v3, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 466
    invoke-virtual {p0, v2, v3}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getLinearTargetPosition(FF)F

    move-result v2

    iput v2, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    goto :goto_8a

    .line 469
    :cond_52
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 470
    .local v1, "targetPosition":F
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, v2, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    sub-float v2, v1, v2

    .line 471
    .local v2, "dx":F
    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 472
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    iput v4, v3, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 464
    .end local v1    # "targetPosition":F
    .end local v2    # "dx":F
    :goto_8a
    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    .line 450
    .end local v0    # "i":I
    :cond_8d
    :goto_8d
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v2

    .restart local v0    # "i":I
    :goto_94
    if-ltz v0, :cond_1cd

    .line 451
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_ba

    .line 452
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 453
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 452
    invoke-virtual {p0, v3, v4}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getLinearTargetPosition(FF)F

    move-result v3

    iput v3, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    goto :goto_f2

    .line 455
    :cond_ba
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 456
    .restart local v1    # "targetPosition":F
    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v3, v3, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    sub-float v3, v1, v3

    .line 457
    .local v3, "dx":F
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 458
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    iput v5, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 450
    .end local v1    # "targetPosition":F
    .end local v3    # "dx":F
    :goto_f2
    add-int/lit8 v0, v0, -0x1

    goto :goto_94

    .line 423
    .end local v0    # "i":I
    :cond_f5
    :goto_f5
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    div-int/2addr v0, v1

    sub-int/2addr v0, v2

    .restart local v0    # "i":I
    :goto_fd
    if-ltz v0, :cond_15f

    .line 424
    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    div-int/2addr v3, v1

    sub-int/2addr v3, v2

    if-ne v0, v3, :cond_124

    .line 425
    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 426
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 425
    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getLinearTargetPosition(FF)F

    move-result v4

    iput v4, v3, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    goto :goto_15c

    .line 428
    :cond_124
    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v3, v3, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 429
    .local v3, "targetPosition":F
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    sub-float v4, v3, v4

    .line 430
    .local v4, "dx":F
    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget-object v7, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 431
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v7, v7, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    iput v6, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 423
    .end local v3    # "targetPosition":F
    .end local v4    # "dx":F
    :goto_15c
    add-int/lit8 v0, v0, -0x1

    goto :goto_fd

    .line 434
    .end local v0    # "i":I
    :cond_15f
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    div-int/2addr v0, v1

    .restart local v0    # "i":I
    :goto_166
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1cd

    .line 435
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    div-int/2addr v2, v1

    if-ne v0, v2, :cond_192

    .line 436
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 437
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v4, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 436
    invoke-virtual {p0, v3, v4}, Lcom/android/systemui/infinity/tangram/TangramSystem;->getLinearTargetPosition(FF)F

    move-result v3

    iput v3, v2, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    goto :goto_1ca

    .line 439
    :cond_192
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    add-int/lit8 v3, v0, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v2, v2, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 440
    .local v2, "targetPosition":F
    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v3, v3, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    sub-float v3, v2, v3

    .line 441
    .local v3, "dx":F
    iget-object v4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/infinity/tangram/TangramData;

    iget-object v5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v5, v5, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    iget-object v6, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    .line 442
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/infinity/tangram/TangramData;

    iget v6, v6, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    iput v5, v4, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 434
    .end local v2    # "targetPosition":F
    .end local v3    # "dx":F
    :goto_1ca
    add-int/lit8 v0, v0, 0x1

    goto :goto_166

    .line 477
    .end local v0    # "i":I
    :cond_1cd
    return-void
.end method

.method public onSurfaceCreated()V
    .registers 4

    .line 124
    invoke-virtual {p0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->makeTangramData()V

    .line 126
    new-instance v0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;

    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->textureProgram:Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;

    .line 127
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_d
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget-object v1, v1, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    array-length v1, v1

    if-ge v0, v1, :cond_27

    .line 128
    new-instance v1, Lcom/android/systemui/infinity/tangram/Tangram;

    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget-object v2, v2, Lcom/android/systemui/infinity/tangram/TangramMapData;->VERTEX_DATA:[[F

    aget-object v2, v2, v0

    invoke-direct {v1, v2}, Lcom/android/systemui/infinity/tangram/Tangram;-><init>([F)V

    .line 129
    .local v1, "triangle":Lcom/android/systemui/infinity/tangram/Tangram;
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tagrams:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    .end local v1    # "triangle":Lcom/android/systemui/infinity/tangram/Tangram;
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 131
    .end local v0    # "i":I
    :cond_27
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tangramMapData:Lcom/android/systemui/infinity/tangram/TangramMapData;

    iget v1, v1, Lcom/android/systemui/infinity/tangram/TangramMapData;->mapId:I

    invoke-static {v0, v1}, Lcom/android/systemui/infinity/common/TextureHelper;->loadTexture(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->textureMap:I

    .line 133
    return-void
.end method

.method public setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V
    .registers 2
    .param p1, "view"    # Landroid/opengl/GLSurfaceView;

    .line 524
    iput-object p1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    .line 525
    return-void
.end method

.method public setGyroMovement(F)V
    .registers 3
    .param p1, "value"    # F

    .line 189
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_21

    invoke-virtual {p0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->checkIsDoneShowing()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 190
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->gyroMultiple:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    .line 191
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_1e

    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    iput-boolean v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->isLeft:Z

    .line 193
    :cond_21
    return-void
.end method

.method public setTangramEasing(F)V
    .registers 4
    .param p1, "value"    # F

    .line 257
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_16

    .line 258
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/tangram/TangramData;

    iput p1, v1, Lcom/android/systemui/infinity/tangram/TangramData;->easing:F

    .line 257
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 260
    .end local v0    # "i":I
    :cond_16
    return-void
.end method

.method public setTiltOption(FFFFF)V
    .registers 6
    .param p1, "maxMoveDistance"    # F
    .param p2, "maxMoveSpeed"    # F
    .param p3, "showEasing"    # F
    .param p4, "tiltEasing"    # F
    .param p5, "gyroMultiple"    # F

    .line 113
    iput p1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveDistance:F

    .line 114
    iput p2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->maxMoveSpeed:F

    .line 115
    iput p3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showEasing:F

    .line 116
    iput p4, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->tiltEasing:F

    .line 117
    iput p5, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->gyroMultiple:F

    .line 119
    return-void
.end method

.method public show(Z)V
    .registers 5
    .param p1, "withAnimation"    # Z

    .line 215
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->calculateHelper:Lcom/altamirasoft/glanimationutil/GLCalculateHelper;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLCalculateHelper;->start()V

    .line 216
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideingProgress:F

    .line 218
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3c

    .line 219
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iput v0, v2, Lcom/android/systemui/infinity/tangram/TangramData;->plusMoveX:F

    .line 220
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iput v0, v2, Lcom/android/systemui/infinity/tangram/TangramData;->currentAlpha:F

    .line 221
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iput v0, v2, Lcom/android/systemui/infinity/tangram/TangramData;->showingProgress:F

    .line 222
    iget-object v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->datas:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/infinity/tangram/TangramData;

    iput v0, v2, Lcom/android/systemui/infinity/tangram/TangramData;->currentPosition:F

    .line 218
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 225
    .end local v1    # "i":I
    :cond_3c
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showingProgress:F

    .line 226
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallScale:F

    .line 227
    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallAlpha:F

    .line 229
    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->targetGyroValue:F

    .line 231
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_4f

    .line 232
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 234
    :cond_4f
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_58

    .line 235
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 238
    :cond_58
    if-eqz p1, :cond_84

    .line 239
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    iget v2, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showingProgress:F

    invoke-virtual {v0, v2, v1}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x28a

    .line 240
    invoke-virtual {v0, v1, v2}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineOut33;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineOut33;-><init>()V

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/tangram/TangramSystem$2;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/tangram/TangramSystem$2;-><init>(Lcom/android/systemui/infinity/tangram/TangramSystem;)V

    .line 241
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 249
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    goto :goto_89

    .line 251
    :cond_84
    iput v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem;->showingProgress:F

    .line 252
    invoke-direct {p0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->invalidate()V

    .line 254
    :goto_89
    return-void
.end method
