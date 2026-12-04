.class public Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;
.super Lcom/android/systemui/infinity/common/ShaderProgram;
.source "TangramTextureShaderProgram.java"


# instance fields
.field private final aMaskTextureCoordinatesLocation:I

.field private final aMovePositionLocation:I

.field private final aMoveYPositionLocation:I

.field private final aPositionLocation:I

.field private final uMaskUnitLocation:I

.field private final uMatrixLocation:I

.field private final uOverallAlphaLocation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 79
    const v0, 0x7f11000a

    const v1, 0x7f110009

    invoke-direct {p0, p1, v0, v1}, Lcom/android/systemui/infinity/common/ShaderProgram;-><init>(Landroid/content/Context;II)V

    .line 85
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->program:I

    const-string/jumbo v1, "u_Matrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->uMatrixLocation:I

    .line 87
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->program:I

    const-string/jumbo v1, "u_MaskUnit"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->uMaskUnitLocation:I

    .line 91
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->program:I

    const-string v1, "a_Position"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->aPositionLocation:I

    .line 93
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->program:I

    const-string v1, "a_MovePosition"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->aMovePositionLocation:I

    .line 95
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->program:I

    const-string v1, "a_MoveYPosition"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->aMoveYPositionLocation:I

    .line 97
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->program:I

    const-string/jumbo v1, "u_OverallAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->uOverallAlphaLocation:I

    .line 99
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->program:I

    const-string v1, "a_MaskTextureCoordinates"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->aMaskTextureCoordinatesLocation:I

    .line 103
    return-void
.end method


# virtual methods
.method public getPositionAttributeLocation()I
    .registers 2

    .line 151
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->aPositionLocation:I

    return v0
.end method

.method public getaMaskTextureCoordinatesLocation()I
    .registers 2

    .line 159
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->aMaskTextureCoordinatesLocation:I

    return v0
.end method

.method public setUniforms([FIFFF)V
    .registers 9
    .param p1, "matrix"    # [F
    .param p2, "maskId"    # I
    .param p3, "moveX"    # F
    .param p4, "moveY"    # F
    .param p5, "alpha"    # F

    .line 111
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->aMovePositionLocation:I

    invoke-static {v0, p3}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 115
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->aMoveYPositionLocation:I

    invoke-static {v0, p4}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 119
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->uOverallAlphaLocation:I

    invoke-static {v0, p5}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 125
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->uMatrixLocation:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p1, v1}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 131
    const v0, 0x84c1

    invoke-static {v0}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 135
    const/16 v0, 0xde1

    invoke-static {v0, p2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 141
    iget v0, p0, Lcom/android/systemui/infinity/tangram/TangramTextureShaderProgram;->uMaskUnitLocation:I

    invoke-static {v0, v2}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 145
    return-void
.end method
