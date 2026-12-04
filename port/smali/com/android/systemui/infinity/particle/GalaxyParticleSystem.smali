.class public Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;
.super Ljava/lang/Object;
.source "GalaxyParticleSystem.java"


# static fields
.field private static final COLOR_COMPONENT_COUNT:I = 0x4

.field private static final HIDE_HOME_COMPONENT_COUNT:I = 0x1

.field private static final POSITION_COMPONENT_COUNT:I = 0x3

.field private static final SIZE_COMPONENT_COUNT:I = 0x1

.field private static final STRIDE:I = 0x24

.field private static final TOTAL_COMPONENT_COUNT:I = 0x9


# instance fields
.field private DEFAULT_WIDTH:F

.field autoResetAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field public color0:I

.field public color1:I

.field public color2:I

.field public color3:I

.field public color4:I

.field colorList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field context:Landroid/content/Context;

.field public count0:I

.field public count1:I

.field public count2:I

.field public count3:I

.field public count4:I

.field public currentAutoResetRotateValue:F

.field public currentDeviceUnlockRotateValue:F

.field public currentFlickValue:F

.field public currentGyroValue:F

.field public currentOffRotateValue:F

.field public currentOnRotateValue:F

.field public currentParticleAlphaValue:F

.field public currentParticleMaxDistance:F

.field public currentParticlePlusAlphaValue:F

.field public currentPlusValue:F

.field dataArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/infinity/particle/Geometry$Point;",
            ">;"
        }
    .end annotation
.end field

.field deviceUnlockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field easingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

.field flickRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field public isRight:Z

.field private mGlSurfaceView:Landroid/opengl/GLSurfaceView;

.field public maxDegree0:F

.field public maxDegree1:F

.field public maxDegree2:F

.field public maxDegree3:F

.field public maxDegree4:F

.field private final maxParticleCount:I

.field public maxParticleDistance:F

.field maxRotateDegree:F

.field public minParticleDistance:F

.field offRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field onRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field particleAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field particlePlusAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

.field private particleProgram:Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;

.field public particleRadius0:F

.field public particleRadius1:F

.field public particleRadius2:F

.field public particleRadius3:F

.field public particleRadius4:F

.field public particleSizeDegree:F

.field private final particles:[F

.field public radius0:F

.field public radius1:F

.field public radius2:F

.field public radius3:F

.field public radius4:F

.field public randValue0:F

.field public randValue1:F

.field public randValue2:F

.field public randValue3:F

.field public randValue4:F

.field public rotateDegreeAod:F

.field public rotateDegreeHome:F

.field public rotateDegreeLock:F

.field private final vertexArray:Lcom/android/systemui/infinity/common/VertexArray;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/high16 v0, 0x44b40000    # 1440.0f

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->DEFAULT_WIDTH:F

    .line 43
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentGyroValue:F

    .line 44
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentPlusValue:F

    .line 45
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentFlickValue:F

    .line 46
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOnRotateValue:F

    .line 47
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOffRotateValue:F

    .line 48
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentAutoResetRotateValue:F

    .line 49
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentDeviceUnlockRotateValue:F

    .line 50
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleAlphaValue:F

    .line 51
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticlePlusAlphaValue:F

    .line 54
    const/high16 v1, 0x3f000000    # 0.5f

    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxParticleDistance:F

    .line 55
    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->minParticleDistance:F

    .line 56
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleSizeDegree:F

    .line 58
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->minParticleDistance:F

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleMaxDistance:F

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->colorList:Ljava/util/ArrayList;

    .line 74
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->isRight:Z

    .line 76
    const/16 v0, 0xfa0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count0:I

    .line 77
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count1:I

    .line 78
    const/16 v0, 0xbb8

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count2:I

    .line 79
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count3:I

    .line 80
    const/4 v8, 0x0

    iput v8, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count4:I

    .line 82
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color0:I

    .line 83
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color1:I

    .line 84
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color2:I

    .line 85
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color3:I

    .line 86
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color4:I

    .line 88
    const v0, 0x3fa66666

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius0:F

    .line 89
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius1:F

    .line 90
    const v0, 0x3f99999a

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius2:F

    .line 91
    const v0, 0x3fb33333

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius3:F

    .line 92
    const v0, 0x3f4ccccd

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius4:F

    .line 94
    const v0, 0x3f666666

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius0:F

    .line 95
    const v0, 0x3f19999a

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius1:F

    .line 96
    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius2:F

    .line 97
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius3:F

    .line 98
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius4:F

    .line 100
    const/high16 v1, 0x40e00000    # 7.0f

    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree0:F

    .line 101
    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree1:F

    .line 102
    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree2:F

    .line 103
    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree3:F

    .line 104
    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree4:F

    .line 106
    const v1, 0x3e4ccccd

    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue0:F

    .line 107
    const v1, 0x3ecccccd

    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue1:F

    .line 108
    iput v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue2:F

    .line 109
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue3:F

    .line 110
    const/high16 v0, 0x40400000    # 3.0f

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue4:F

    .line 112
    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->rotateDegreeHome:F

    .line 113
    const/high16 v0, 0x41a00000    # 20.0f

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->rotateDegreeLock:F

    .line 114
    const/high16 v0, 0x41100000    # 9.0f

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->rotateDegreeAod:F

    .line 116
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->rotateDegreeHome:F

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxRotateDegree:F

    .line 172
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->dataArray:Ljava/util/ArrayList;

    .line 124
    iput-object p1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->context:Landroid/content/Context;

    .line 125
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count0:I

    iget v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count1:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count2:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count3:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count4:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxParticleCount:I

    .line 126
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxParticleCount:I

    mul-int/lit8 v0, v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    .line 128
    new-instance v0, Lcom/android/systemui/infinity/common/VertexArray;

    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/common/VertexArray;-><init>([F)V

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    .line 132
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->dataArray:Ljava/util/ArrayList;

    iget v2, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count0:I

    iget v3, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius0:F

    iget v4, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius0:F

    iget v5, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree0:F

    iget v6, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue0:F

    iget v7, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color0:I

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->makeParticleWithDegree4(Ljava/util/ArrayList;IFFFFI)V

    .line 134
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->dataArray:Ljava/util/ArrayList;

    iget v2, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count1:I

    iget v3, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius1:F

    iget v4, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius1:F

    iget v5, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree1:F

    iget v6, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue1:F

    iget v7, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color1:I

    invoke-virtual/range {v0 .. v7}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->makeParticleWithDegree4(Ljava/util/ArrayList;IFFFFI)V

    .line 136
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->dataArray:Ljava/util/ArrayList;

    iget v2, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count2:I

    iget v3, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius2:F

    iget v4, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius2:F

    iget v5, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree2:F

    iget v6, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue2:F

    iget v7, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color2:I

    invoke-virtual/range {v0 .. v7}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->makeParticleWithDegree4(Ljava/util/ArrayList;IFFFFI)V

    .line 138
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->dataArray:Ljava/util/ArrayList;

    iget v2, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count3:I

    iget v3, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius3:F

    iget v4, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius3:F

    iget v5, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree3:F

    iget v6, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue3:F

    iget v7, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color3:I

    invoke-virtual/range {v0 .. v7}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->makeParticleWithDegree4(Ljava/util/ArrayList;IFFFFI)V

    .line 140
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->dataArray:Ljava/util/ArrayList;

    iget v2, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->count4:I

    iget v3, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->radius4:F

    iget v4, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleRadius4:F

    iget v5, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxDegree4:F

    iget v6, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->randValue4:F

    iget v7, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->color4:I

    invoke-virtual/range {v0 .. v7}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->makeParticleWithDegree5(Ljava/util/ArrayList;IFFFFI)V

    .line 143
    nop

    .local v8, "i":I
    :goto_121
    move v0, v8

    .end local v8    # "i":I
    .local v0, "i":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->dataArray:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_144

    .line 144
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->dataArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/infinity/particle/Geometry$Point;

    iget-object v2, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->colorList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->addParticle(ILcom/android/systemui/infinity/particle/Geometry$Point;I)V

    .line 143
    add-int/lit8 v8, v0, 0x1

    .end local v0    # "i":I
    .restart local v8    # "i":I
    goto :goto_121

    .line 147
    .end local v8    # "i":I
    :cond_144
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createEasingHelper()Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->easingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 148
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->easingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    const v1, 0x3ca3d70a

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->setEasing(F)Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 149
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->easingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    const v1, 0x3a83126f

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->setMinDiffer(F)Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 150
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->easingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$1;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$1;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLEasingUpdateListener;)Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 163
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->easingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->start()V

    .line 165
    return-void
.end method

.method static synthetic access$000(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V
    .registers 1
    .param p0, "x0"    # Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    .line 26
    invoke-direct {p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->invalidate()V

    return-void
.end method

.method private invalidate()V
    .registers 2

    .line 470
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_9

    .line 471
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 473
    :cond_9
    return-void
.end method


# virtual methods
.method public addParticle(ILcom/android/systemui/infinity/particle/Geometry$Point;I)V
    .registers 10
    .param p1, "index"    # I
    .param p2, "position"    # Lcom/android/systemui/infinity/particle/Geometry$Point;
    .param p3, "color"    # I

    .line 175
    mul-int/lit8 v0, p1, 0x9

    .line 176
    .local v0, "particleOffset":I
    move v1, v0

    .line 177
    .local v1, "currentOffset":I
    iget-object v2, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v3, v1, 0x1

    .local v3, "currentOffset":I
    iget v4, p2, Lcom/android/systemui/infinity/particle/Geometry$Point;->x:F

    aput v4, v2, v1

    .line 178
    .end local v1    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v2, v3, 0x1

    .local v2, "currentOffset":I
    iget v4, p2, Lcom/android/systemui/infinity/particle/Geometry$Point;->y:F

    aput v4, v1, v3

    .line 179
    .end local v3    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v3, v2, 0x1

    .restart local v3    # "currentOffset":I
    iget v4, p2, Lcom/android/systemui/infinity/particle/Geometry$Point;->z:F

    aput v4, v1, v2

    .line 181
    .end local v2    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v2, v3, 0x1

    .restart local v2    # "currentOffset":I
    invoke-static {p3}, Landroid/graphics/Color;->red(I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v4, v5

    aput v4, v1, v3

    .line 182
    .end local v3    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v3, v2, 0x1

    .restart local v3    # "currentOffset":I
    invoke-static {p3}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    aput v4, v1, v2

    .line 183
    .end local v2    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v2, v3, 0x1

    .restart local v2    # "currentOffset":I
    invoke-static {p3}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    aput v4, v1, v3

    .line 184
    .end local v3    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v3, v2, 0x1

    .restart local v3    # "currentOffset":I
    iget v4, p2, Lcom/android/systemui/infinity/particle/Geometry$Point;->alpha:F

    aput v4, v1, v2

    .line 186
    .end local v2    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v2, v3, 0x1

    .restart local v2    # "currentOffset":I
    iget v4, p2, Lcom/android/systemui/infinity/particle/Geometry$Point;->radius:F

    aput v4, v1, v3

    .line 188
    .end local v3    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    add-int/lit8 v3, v2, 0x1

    .restart local v3    # "currentOffset":I
    iget v4, p2, Lcom/android/systemui/infinity/particle/Geometry$Point;->hideOnHome:F

    aput v4, v1, v2

    .line 190
    .end local v2    # "currentOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    iget-object v2, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particles:[F

    const/16 v4, 0x9

    invoke-virtual {v1, v2, v0, v4}, Lcom/android/systemui/infinity/common/VertexArray;->updateBuffer([FII)V

    .line 191
    return-void
.end method

.method public bindData(Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;)V
    .registers 7
    .param p1, "particleProgram"    # Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;

    .line 398
    const/4 v0, 0x0

    .line 399
    .local v0, "dataOffset":I
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    .line 400
    invoke-virtual {p1}, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->getPositionAttributeLocation()I

    move-result v2

    .line 399
    const/4 v3, 0x3

    const/16 v4, 0x24

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/systemui/infinity/common/VertexArray;->setVertexAttribPointer(IIII)V

    .line 401
    add-int/2addr v0, v3

    .line 402
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    invoke-virtual {p1}, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->getColorAttributeLocation()I

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/systemui/infinity/common/VertexArray;->setVertexAttribPointer(IIII)V

    .line 404
    add-int/2addr v0, v3

    .line 405
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    invoke-virtual {p1}, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->getSizeAttributeLocation()I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/systemui/infinity/common/VertexArray;->setVertexAttribPointer(IIII)V

    .line 407
    add-int/2addr v0, v3

    .line 408
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    invoke-virtual {p1}, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->getaHideOnHomeLocation()I

    move-result v2

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/systemui/infinity/common/VertexArray;->setVertexAttribPointer(IIII)V

    .line 410
    return-void
.end method

.method public changeAutoResetRotateValue(FFJ)V
    .registers 7
    .param p1, "from"    # F
    .param p2, "target"    # F
    .param p3, "duration"    # J

    .line 315
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->autoResetAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 316
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->autoResetAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 317
    :cond_9
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 318
    invoke-virtual {v0, p3, p4}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$6;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$6;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 319
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineInOut90;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineInOut90;-><init>()V

    .line 325
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->autoResetAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 326
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->autoResetAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 328
    return-void
.end method

.method public changeDeviceUnlockRotateValue(FFJ)V
    .registers 7
    .param p1, "from"    # F
    .param p2, "target"    # F
    .param p3, "duration"    # J

    .line 332
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->deviceUnlockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 333
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->deviceUnlockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 334
    :cond_9
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 335
    invoke-virtual {v0, p3, p4}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$7;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$7;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 336
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineInOut90;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineInOut90;-><init>()V

    .line 342
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->deviceUnlockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 343
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->deviceUnlockAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 344
    return-void
.end method

.method public changeFlickValue(FFJ)V
    .registers 7
    .param p1, "from"    # F
    .param p2, "target"    # F
    .param p3, "duration"    # J

    .line 253
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->flickRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 254
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->flickRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 255
    :cond_9
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 256
    invoke-virtual {v0, p3, p4}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$2;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$2;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 257
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineInOut90;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineInOut90;-><init>()V

    .line 263
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->flickRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 264
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->flickRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 265
    return-void
.end method

.method public changeOffRotateValue(FFJ)V
    .registers 7
    .param p1, "from"    # F
    .param p2, "target"    # F
    .param p3, "duration"    # J

    .line 349
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->offRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 350
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->offRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 351
    :cond_9
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 352
    invoke-virtual {v0, p3, p4}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$8;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$8;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 353
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineInOut90;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineInOut90;-><init>()V

    .line 359
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->offRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 360
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->offRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 362
    return-void
.end method

.method public changeOnRotateValue(FFJ)V
    .registers 7
    .param p1, "from"    # F
    .param p2, "target"    # F
    .param p3, "duration"    # J

    .line 299
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->onRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 300
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->onRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 301
    :cond_9
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 302
    invoke-virtual {v0, p3, p4}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$5;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$5;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 303
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineInOut90;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineInOut90;-><init>()V

    .line 309
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->onRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 310
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->onRotationAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 311
    return-void
.end method

.method public changeParticleAlpha(FFJ)V
    .registers 7
    .param p1, "from"    # F
    .param p2, "target"    # F
    .param p3, "duration"    # J

    .line 366
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 367
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 368
    :cond_9
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 369
    invoke-virtual {v0, p3, p4}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$9;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$9;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 370
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineInOut90;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineInOut90;-><init>()V

    .line 376
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 377
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 378
    return-void
.end method

.method public changeParticlePlusAlpha(FFJ)V
    .registers 7
    .param p1, "from"    # F
    .param p2, "target"    # F
    .param p3, "duration"    # J

    .line 382
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particlePlusAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 383
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particlePlusAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 384
    :cond_9
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    .line 385
    invoke-virtual {v0, p1, p2}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$10;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$10;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 386
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/samsung/android/view/animation/SineInOut90;

    invoke-direct {v1}, Lcom/samsung/android/view/animation/SineInOut90;-><init>()V

    .line 392
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particlePlusAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 393
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particlePlusAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 395
    return-void
.end method

.method public draw([F[F[F)V
    .registers 19
    .param p1, "viewProjectionMatrix"    # [F
    .param p2, "viewMatrix"    # [F
    .param p3, "projectionMatrix"    # [F

    move-object v0, p0

    .line 423
    const/4 v2, 0x0

    const/high16 v3, 0x42100000    # 36.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v1, p2

    invoke-static/range {v1 .. v6}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    .line 424
    const/4 v8, 0x0

    const/high16 v9, 0x40800000    # 4.0f

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    move-object/from16 v7, p2

    invoke-static/range {v7 .. v12}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    .line 425
    iget v1, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentGyroValue:F

    iget v2, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentPlusValue:F

    iget v3, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentFlickValue:F

    add-float/2addr v2, v3

    iget v3, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOffRotateValue:F

    add-float/2addr v2, v3

    iget v3, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentOnRotateValue:F

    add-float/2addr v2, v3

    iget v3, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentAutoResetRotateValue:F

    add-float/2addr v2, v3

    iget v3, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentDeviceUnlockRotateValue:F

    add-float/2addr v2, v3

    sub-float v5, v1, v2

    const/4 v4, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    move-object/from16 v3, p2

    invoke-static/range {v3 .. v8}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    .line 430
    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object/from16 v9, p1

    move-object/from16 v11, p3

    move-object/from16 v13, p2

    invoke-static/range {v9 .. v14}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 432
    iget-object v1, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleProgram:Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;

    invoke-virtual {v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->useProgram()V

    .line 433
    iget-object v1, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleProgram:Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;

    iget v2, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleAlphaValue:F

    iget v3, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticlePlusAlphaValue:F

    iget v4, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleMaxDistance:F

    iget v5, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleSizeDegree:F

    mul-float/2addr v4, v5

    move-object/from16 v5, p1

    invoke-virtual {v1, v5, v2, v3, v4}, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->setUniforms([FFFF)V

    .line 435
    iget-object v1, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleProgram:Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->bindData(Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;)V

    .line 437
    iget v1, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxParticleCount:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v1}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 438
    return-void
.end method

.method public getEasingHelper()Lcom/altamirasoft/glanimationutil/GLEasingHelper;
    .registers 2

    .line 466
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->easingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    return-object v0
.end method

.method public getRandValue(F)F
    .registers 6
    .param p1, "randValue"    # F

    .line 247
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    float-to-double v2, p1

    mul-double/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p1, v2

    float-to-double v2, v2

    sub-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method

.method public hideParticles()V
    .registers 2

    .line 441
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particlePlusAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_9

    .line 442
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particlePlusAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 444
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    if-eqz v0, :cond_12

    .line 445
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleAlphaAnimator:Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->end()V

    .line 447
    :cond_12
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleAlphaValue:F

    .line 448
    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticlePlusAlphaValue:F

    .line 450
    invoke-direct {p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->invalidate()V

    .line 451
    return-void
.end method

.method public makeParticleWithDegree4(Ljava/util/ArrayList;IFFFFI)V
    .registers 24
    .param p2, "count"    # I
    .param p3, "radius"    # F
    .param p4, "particleRadius"    # F
    .param p5, "maxDegree"    # F
    .param p6, "randValue"    # F
    .param p7, "color"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/infinity/particle/Geometry$Point;",
            ">;IFFFFI)V"
        }
    .end annotation

    .local p1, "tempData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/systemui/infinity/particle/Geometry$Point;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p6

    .line 195
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7
    if-ge v3, v1, :cond_76

    .line 196
    int-to-float v4, v3

    int-to-float v5, v1

    div-float/2addr v4, v5

    .line 197
    .local v4, "progress":F
    mul-float v6, v4, p5

    .line 198
    .local v6, "degree":F
    move/from16 v7, p3

    .line 199
    .local v7, "r":F
    invoke-virtual {v0, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->getRandValue(F)F

    move-result v8

    .line 200
    .local v8, "py":F
    float-to-double v9, v7

    float-to-double v11, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double/2addr v9, v11

    double-to-float v9, v9

    invoke-virtual {v0, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->getRandValue(F)F

    move-result v10

    add-float/2addr v9, v10

    .line 201
    .local v9, "px":F
    float-to-double v10, v7

    float-to-double v12, v6

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    mul-double/2addr v10, v12

    double-to-float v10, v10

    invoke-virtual {v0, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->getRandValue(F)F

    move-result v11

    add-float/2addr v10, v11

    .line 203
    .local v10, "pz":F
    new-instance v11, Lcom/android/systemui/infinity/particle/Geometry$Point;

    invoke-direct {v11, v9, v8, v10}, Lcom/android/systemui/infinity/particle/Geometry$Point;-><init>(FFF)V

    .line 204
    .local v11, "aModel":Lcom/android/systemui/infinity/particle/Geometry$Point;
    const/4 v12, 0x0

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->plusAlpha:F

    .line 205
    rem-int/lit8 v12, v3, 0xa

    if-eqz v12, :cond_4a

    rem-int/lit8 v12, v3, 0xa

    const/4 v13, 0x3

    if-eq v12, v13, :cond_4a

    rem-int/lit8 v12, v3, 0xa

    const/4 v13, 0x6

    if-ne v12, v13, :cond_45

    goto :goto_4a

    .line 208
    :cond_45
    const/high16 v12, 0x40400000    # 3.0f

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->hideOnHome:F

    goto :goto_4e

    .line 206
    :cond_4a
    :goto_4a
    const/high16 v12, 0x3f800000    # 1.0f

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->hideOnHome:F

    .line 211
    :goto_4e
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    const-wide v14, 0x3fe99999a0000000L    # 0.800000011920929

    mul-double/2addr v12, v14

    const-wide v14, 0x3f847ae140000000L    # 0.009999999776482582

    add-double/2addr v12, v14

    double-to-float v12, v12

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->alpha:F

    .line 212
    move/from16 v12, p4

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->radius:F

    .line 213
    iget-object v13, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->colorList:Ljava/util/ArrayList;

    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    move-object/from16 v13, p1

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    .end local v4    # "progress":F
    .end local v6    # "degree":F
    .end local v7    # "r":F
    .end local v8    # "py":F
    .end local v9    # "px":F
    .end local v10    # "pz":F
    .end local v11    # "aModel":Lcom/android/systemui/infinity/particle/Geometry$Point;
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 216
    .end local v3    # "i":I
    :cond_76
    move-object/from16 v13, p1

    move/from16 v12, p4

    return-void
.end method

.method public makeParticleWithDegree5(Ljava/util/ArrayList;IFFFFI)V
    .registers 24
    .param p2, "count"    # I
    .param p3, "radius"    # F
    .param p4, "particleRadius"    # F
    .param p5, "maxDegree"    # F
    .param p6, "randValue"    # F
    .param p7, "color"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/infinity/particle/Geometry$Point;",
            ">;IFFFFI)V"
        }
    .end annotation

    .local p1, "tempData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/systemui/infinity/particle/Geometry$Point;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p6

    .line 220
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7
    if-ge v3, v1, :cond_74

    .line 222
    int-to-float v4, v3

    int-to-float v5, v1

    div-float/2addr v4, v5

    .line 223
    .local v4, "progress":F
    mul-float v6, v4, p5

    .line 225
    .local v6, "degree":F
    move/from16 v7, p3

    .line 226
    .local v7, "r":F
    const/high16 v8, 0x40000000    # 2.0f

    mul-float v9, v2, v8

    invoke-virtual {v0, v9}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->getRandValue(F)F

    move-result v9

    .line 227
    .local v9, "py":F
    float-to-double v10, v7

    float-to-double v12, v6

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    mul-double/2addr v10, v12

    double-to-float v10, v10

    mul-float/2addr v8, v2

    invoke-virtual {v0, v8}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->getRandValue(F)F

    move-result v8

    add-float/2addr v10, v8

    .line 228
    .local v10, "px":F
    float-to-double v11, v7

    float-to-double v13, v6

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    mul-double/2addr v11, v13

    double-to-float v8, v11

    invoke-virtual {v0, v2}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->getRandValue(F)F

    move-result v11

    const v12, 0x3f19999a

    mul-float/2addr v11, v12

    add-float/2addr v8, v11

    .line 230
    .local v8, "pz":F
    new-instance v11, Lcom/android/systemui/infinity/particle/Geometry$Point;

    invoke-direct {v11, v10, v9, v8}, Lcom/android/systemui/infinity/particle/Geometry$Point;-><init>(FFF)V

    .line 232
    .local v11, "aModel":Lcom/android/systemui/infinity/particle/Geometry$Point;
    const/4 v12, 0x0

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->plusAlpha:F

    .line 233
    rem-int/lit8 v12, v3, 0x3

    if-nez v12, :cond_48

    .line 234
    const/high16 v12, 0x3f800000    # 1.0f

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->hideOnHome:F

    goto :goto_4c

    .line 236
    :cond_48
    const/high16 v12, 0x40400000    # 3.0f

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->hideOnHome:F

    .line 238
    :goto_4c
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v12

    const-wide v14, 0x3fe99999a0000000L    # 0.800000011920929

    mul-double/2addr v12, v14

    const-wide v14, 0x3f847ae140000000L    # 0.009999999776482582

    add-double/2addr v12, v14

    double-to-float v12, v12

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->alpha:F

    .line 239
    move/from16 v12, p4

    iput v12, v11, Lcom/android/systemui/infinity/particle/Geometry$Point;->radius:F

    .line 241
    iget-object v13, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->colorList:Ljava/util/ArrayList;

    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 242
    move-object/from16 v13, p1

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    .end local v4    # "progress":F
    .end local v6    # "degree":F
    .end local v7    # "r":F
    .end local v8    # "pz":F
    .end local v9    # "py":F
    .end local v10    # "px":F
    .end local v11    # "aModel":Lcom/android/systemui/infinity/particle/Geometry$Point;
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 244
    .end local v3    # "i":I
    :cond_74
    move-object/from16 v13, p1

    move/from16 v12, p4

    return-void
.end method

.method public makePaticleBig()V
    .registers 5

    .line 281
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleMaxDistance:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    iget v3, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxParticleDistance:F

    mul-float/2addr v3, v2

    .line 282
    invoke-virtual {v0, v1, v3}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$4;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$4;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 283
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 289
    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 290
    return-void
.end method

.method public makePaticleSmall()V
    .registers 5

    .line 268
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleMaxDistance:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    iget v3, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->minParticleDistance:F

    mul-float/2addr v3, v2

    .line 269
    invoke-virtual {v0, v1, v3}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->createValueAnimator(FF)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$3;

    invoke-direct {v1, p0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$3;-><init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 270
    invoke-virtual {v0, v1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->addUpdateListener(Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    .line 276
    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->setDuration(J)Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->start()V

    .line 277
    return-void
.end method

.method public onSurfaceCreated()V
    .registers 3

    .line 169
    new-instance v0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;

    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleProgram:Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;

    .line 170
    return-void
.end method

.method public setCurrentGyroValue(F)V
    .registers 5
    .param p1, "value"    # F

    .line 417
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxRotateDegree:F

    mul-float/2addr v0, p1

    .line 418
    .local v0, "target":F
    iget-object v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->easingHelper:Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/altamirasoft/glanimationutil/GLEasingHelper;->setTargetValue(FZ)Lcom/altamirasoft/glanimationutil/GLEasingHelper;

    .line 419
    return-void
.end method

.method public setGlSurfaceView(Landroid/opengl/GLSurfaceView;)V
    .registers 2
    .param p1, "view"    # Landroid/opengl/GLSurfaceView;

    .line 462
    iput-object p1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->mGlSurfaceView:Landroid/opengl/GLSurfaceView;

    .line 463
    return-void
.end method

.method public setMaxRotateDegreeValue(F)V
    .registers 2
    .param p1, "value"    # F

    .line 413
    iput p1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->maxRotateDegree:F

    .line 414
    return-void
.end method

.method public setMaxpaticleDistance(F)V
    .registers 2
    .param p1, "value"    # F

    .line 293
    iput p1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleMaxDistance:F

    .line 294
    return-void
.end method

.method public setParticleAlpha(F)V
    .registers 2
    .param p1, "alpha"    # F

    .line 454
    iput p1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticleAlphaValue:F

    .line 455
    return-void
.end method

.method public setParticlePlusAlpha(F)V
    .registers 2
    .param p1, "alpha"    # F

    .line 458
    iput p1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentParticlePlusAlphaValue:F

    .line 459
    return-void
.end method

.method public setParticleSizeDegree(I)V
    .registers 4
    .param p1, "width"    # I

    .line 119
    int-to-float v0, p1

    iget v1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->DEFAULT_WIDTH:F

    div-float/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->particleSizeDegree:F

    .line 120
    return-void
.end method
