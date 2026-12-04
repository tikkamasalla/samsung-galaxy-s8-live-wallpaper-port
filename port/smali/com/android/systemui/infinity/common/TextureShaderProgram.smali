.class public Lcom/android/systemui/infinity/common/TextureShaderProgram;
.super Lcom/android/systemui/infinity/common/ShaderProgram;
.source "TextureShaderProgram.java"


# instance fields
.field private final aPositionLocation:I

.field private final aTextureCoordinatesLocation:I

.field private final mOpacityUniformHandle:I

.field private final uMatrixLocation:I

.field private final uTextureUnitLocation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 23
    const v0, 0x7f11000c

    const v1, 0x7f11000b

    invoke-direct {p0, p1, v0, v1}, Lcom/android/systemui/infinity/common/ShaderProgram;-><init>(Landroid/content/Context;II)V

    .line 26
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->program:I

    const-string/jumbo v1, "u_Matrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->uMatrixLocation:I

    .line 27
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->program:I

    const-string/jumbo v1, "u_TextureUnit"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->uTextureUnitLocation:I

    .line 28
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->program:I

    const-string/jumbo v1, "u_Opacity"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->mOpacityUniformHandle:I

    .line 31
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->program:I

    const-string v1, "a_Position"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->aPositionLocation:I

    .line 33
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->program:I

    const-string v1, "a_TextureCoordinates"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->aTextureCoordinatesLocation:I

    .line 34
    return-void
.end method


# virtual methods
.method public getPositionAttributeLocation()I
    .registers 2

    .line 55
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->aPositionLocation:I

    return v0
.end method

.method public getTextureCoordinatesAttributeLocation()I
    .registers 2

    .line 59
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->aTextureCoordinatesLocation:I

    return v0
.end method

.method public setUniforms([FIF)V
    .registers 7
    .param p1, "matrix"    # [F
    .param p2, "textureId"    # I
    .param p3, "alpha"    # F

    .line 38
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->uMatrixLocation:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p1, v1}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 41
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 44
    const/16 v0, 0xde1

    invoke-static {v0, p2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 48
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->uTextureUnitLocation:I

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 50
    iget v0, p0, Lcom/android/systemui/infinity/common/TextureShaderProgram;->mOpacityUniformHandle:I

    invoke-static {v0, p3}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 52
    return-void
.end method
