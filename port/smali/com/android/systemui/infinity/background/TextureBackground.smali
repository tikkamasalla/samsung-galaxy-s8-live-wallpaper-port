.class public Lcom/android/systemui/infinity/background/TextureBackground;
.super Ljava/lang/Object;
.source "TextureBackground.java"


# static fields
.field private static final POSITION_COMPONENT_COUNT:I = 0x2

.field private static final STRIDE:I = 0x10

.field private static final TEXTURE_COORDINATES_COMPONENT_COUNT:I = 0x2

.field private static final VERTEX_DATA:[F


# instance fields
.field private final vertexArray:Lcom/android/systemui/infinity/common/VertexArray;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    const/16 v0, 0x18

    new-array v0, v0, [F

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/systemui/infinity/background/TextureBackground;->VERTEX_DATA:[F

    return-void

    :array_a
    .array-data 4
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f000000    # 0.5f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>()V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Lcom/android/systemui/infinity/common/VertexArray;

    sget-object v1, Lcom/android/systemui/infinity/background/TextureBackground;->VERTEX_DATA:[F

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/common/VertexArray;-><init>([F)V

    iput-object v0, p0, Lcom/android/systemui/infinity/background/TextureBackground;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    .line 32
    return-void
.end method


# virtual methods
.method public bindData(Lcom/android/systemui/infinity/common/TextureShaderProgram;)V
    .registers 7
    .param p1, "textureProgram"    # Lcom/android/systemui/infinity/common/TextureShaderProgram;

    .line 35
    iget-object v0, p0, Lcom/android/systemui/infinity/background/TextureBackground;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    invoke-virtual {p1}, Lcom/android/systemui/infinity/common/TextureShaderProgram;->getPositionAttributeLocation()I

    move-result v1

    const/16 v2, 0x10

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v3, v2}, Lcom/android/systemui/infinity/common/VertexArray;->setVertexAttribPointer(IIII)V

    .line 37
    iget-object v0, p0, Lcom/android/systemui/infinity/background/TextureBackground;->vertexArray:Lcom/android/systemui/infinity/common/VertexArray;

    .line 38
    invoke-virtual {p1}, Lcom/android/systemui/infinity/common/TextureShaderProgram;->getTextureCoordinatesAttributeLocation()I

    move-result v1

    .line 37
    invoke-virtual {v0, v3, v1, v3, v2}, Lcom/android/systemui/infinity/common/VertexArray;->setVertexAttribPointer(IIII)V

    .line 40
    return-void
.end method

.method public draw()V
    .registers 3

    .line 43
    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-static {v0, v1, v0}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 44
    return-void
.end method
