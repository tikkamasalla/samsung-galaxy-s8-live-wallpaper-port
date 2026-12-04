.class public Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;
.super Lcom/android/systemui/infinity/common/ShaderProgram;
.source "GalaxyParticleShaderProgram.java"


# instance fields
.field private final aColorLocation:I

.field private final aHideOnHomeLocation:I

.field private final aPositionLocation:I

.field private final aSizeLocation:I

.field private final uMatrixLocation:I

.field private final uParticleAlphaLocation:I

.field private final uParticleDistanceLocation:I

.field private final uPlusAlphaLocation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 31
    const v0, 0x7f110008

    const v1, 0x7f110007

    invoke-direct {p0, p1, v0, v1}, Lcom/android/systemui/infinity/common/ShaderProgram;-><init>(Landroid/content/Context;II)V

    .line 32
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->program:I

    const-string/jumbo v1, "u_Matrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->uMatrixLocation:I

    .line 33
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->program:I

    const-string v1, "a_Position"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->aPositionLocation:I

    .line 34
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->program:I

    const-string v1, "a_Color"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->aColorLocation:I

    .line 35
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->program:I

    const-string v1, "a_Size"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->aSizeLocation:I

    .line 36
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->program:I

    const-string v1, "a_HideOnHome"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->aHideOnHomeLocation:I

    .line 37
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->program:I

    const-string/jumbo v1, "u_PlusAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->uPlusAlphaLocation:I

    .line 38
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->program:I

    const-string/jumbo v1, "u_ParticleAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->uParticleAlphaLocation:I

    .line 39
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->program:I

    const-string/jumbo v1, "u_ParticleDistance"

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->uParticleDistanceLocation:I

    .line 40
    return-void
.end method


# virtual methods
.method public getColorAttributeLocation()I
    .registers 2

    .line 56
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->aColorLocation:I

    return v0
.end method

.method public getPositionAttributeLocation()I
    .registers 2

    .line 52
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->aPositionLocation:I

    return v0
.end method

.method public getSizeAttributeLocation()I
    .registers 2

    .line 60
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->aSizeLocation:I

    return v0
.end method

.method public getaHideOnHomeLocation()I
    .registers 2

    .line 64
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->aHideOnHomeLocation:I

    return v0
.end method

.method public setUniforms([FFFF)V
    .registers 8
    .param p1, "matrix"    # [F
    .param p2, "particleAlpha"    # F
    .param p3, "plusAlphaValue"    # F
    .param p4, "paticleDistance"    # F

    .line 43
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->uMatrixLocation:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v2, v1, p1, v1}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 44
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->uPlusAlphaLocation:I

    invoke-static {v0, p3}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 45
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->uParticleAlphaLocation:I

    invoke-static {v0, p2}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 46
    iget v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleShaderProgram;->uParticleDistanceLocation:I

    invoke-static {v0, p4}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 49
    return-void
.end method
