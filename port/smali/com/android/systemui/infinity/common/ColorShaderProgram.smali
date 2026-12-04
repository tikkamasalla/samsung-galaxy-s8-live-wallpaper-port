.class public Lcom/android/systemui/infinity/common/ColorShaderProgram;
.super Lcom/android/systemui/infinity/common/ShaderProgram;
.source "ColorShaderProgram.java"


# instance fields
.field private final aColorLocation:I

.field private final aPositionLocation:I

.field private final mOpacityUniformHandle:I

.field private final uMatrixLocation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 30
    const v0, 0x7f110002

    const v1, 0x7f110001

    invoke-direct {p0, p1, v0, v1}, Lcom/android/systemui/infinity/common/ShaderProgram;-><init>(Landroid/content/Context;II)V

    .line 33
    iget v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->program:I

    const-string/jumbo v1, "u_Matrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->uMatrixLocation:I

    .line 34
    iget v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->program:I

    const-string/jumbo v1, "u_Opacity"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->mOpacityUniformHandle:I

    .line 37
    iget v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->program:I

    const-string v1, "a_Position"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->aPositionLocation:I

    .line 38
    iget v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->program:I

    const-string v1, "a_Color"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->aColorLocation:I

    .line 39
    return-void
.end method


# virtual methods
.method public getColorAttributeLocation()I
    .registers 2

    .line 55
    iget v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->aColorLocation:I

    return v0
.end method

.method public getPositionAttributeLocation()I
    .registers 2

    .line 51
    iget v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->aPositionLocation:I

    return v0
.end method

.method public setUniforms([FF)V
    .registers 6
    .param p1, "matrix"    # [F
    .param p2, "alpha"    # F

    .line 43
    iget v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->uMatrixLocation:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p1, v1}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 46
    iget v0, p0, Lcom/android/systemui/infinity/common/ColorShaderProgram;->mOpacityUniformHandle:I

    invoke-static {v0, p2}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 48
    return-void
.end method
