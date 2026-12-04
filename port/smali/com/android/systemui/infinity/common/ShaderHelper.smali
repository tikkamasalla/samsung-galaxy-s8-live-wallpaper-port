.class public Lcom/android/systemui/infinity/common/ShaderHelper;
.super Ljava/lang/Object;
.source "ShaderHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "log"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildProgram(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5
    .param p0, "vertexShaderSource"    # Ljava/lang/String;
    .param p1, "fragmentShaderSource"    # Ljava/lang/String;

    .line 96
    invoke-static {p0}, Lcom/android/systemui/infinity/common/ShaderHelper;->compileVertexShader(Ljava/lang/String;)I

    move-result v0

    .line 97
    .local v0, "vertexShader":I
    invoke-static {p1}, Lcom/android/systemui/infinity/common/ShaderHelper;->compileFragmentShader(Ljava/lang/String;)I

    move-result v1

    .line 99
    .local v1, "fragmentShader":I
    invoke-static {v0, v1}, Lcom/android/systemui/infinity/common/ShaderHelper;->linkProgram(II)I

    move-result v2

    .line 101
    .local v2, "program":I
    invoke-static {v2}, Lcom/android/systemui/infinity/common/ShaderHelper;->validateProgram(I)Z

    .line 103
    return v2
.end method

.method public static compileFragmentShader(Ljava/lang/String;)I
    .registers 2
    .param p0, "shaderCode"    # Ljava/lang/String;

    .line 18
    const v0, 0x8b30

    invoke-static {v0, p0}, Lcom/android/systemui/infinity/common/ShaderHelper;->compileShader(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method private static compileShader(ILjava/lang/String;)I
    .registers 8
    .param p0, "type"    # I
    .param p1, "shaderCode"    # Ljava/lang/String;

    .line 23
    invoke-static {p0}, Landroid/opengl/GLES30;->glCreateShader(I)I

    move-result v0

    .line 24
    .local v0, "shaderObjectId":I
    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 26
    const-string v2, "log"

    const-string v3, "Could not create new shader."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    return v1

    .line 30
    :cond_f
    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glShaderSource(ILjava/lang/String;)V

    .line 32
    invoke-static {v0}, Landroid/opengl/GLES30;->glCompileShader(I)V

    .line 34
    const/4 v2, 0x1

    new-array v2, v2, [I

    .line 35
    .local v2, "compileStatus":[I
    const v3, 0x8b81

    invoke-static {v0, v3, v2, v1}, Landroid/opengl/GLES30;->glGetShaderiv(II[II)V

    .line 38
    const-string v3, "log"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Results of compiling source:\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    invoke-static {v0}, Landroid/opengl/GLES30;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 38
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    aget v3, v2, v1

    if-nez v3, :cond_4c

    .line 45
    const-string v3, "log"

    const-string v4, "Compilation of shader failed."

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    return v1

    .line 50
    :cond_4c
    return v0
.end method

.method public static compileVertexShader(Ljava/lang/String;)I
    .registers 2
    .param p0, "shaderCode"    # Ljava/lang/String;

    .line 14
    const v0, 0x8b31

    invoke-static {v0, p0}, Lcom/android/systemui/infinity/common/ShaderHelper;->compileShader(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static linkProgram(II)I
    .registers 7
    .param p0, "vertexShaderId"    # I
    .param p1, "fragmentShaderId"    # I

    .line 55
    invoke-static {}, Landroid/opengl/GLES30;->glCreateProgram()I

    move-result v0

    .line 56
    .local v0, "programObjectId":I
    const-string v1, "log"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "programObjectId ="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    const/4 v1, 0x0

    if-nez v0, :cond_26

    .line 60
    const-string v2, "log"

    const-string v3, "Could not create new program"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    return v1

    .line 65
    :cond_26
    invoke-static {v0, p0}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 66
    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 68
    invoke-static {v0}, Landroid/opengl/GLES30;->glLinkProgram(I)V

    .line 70
    const/4 v2, 0x1

    new-array v2, v2, [I

    .line 71
    .local v2, "linkStatus":[I
    const v3, 0x8b82

    invoke-static {v0, v3, v2, v1}, Landroid/opengl/GLES30;->glGetProgramiv(II[II)V

    .line 72
    aget v3, v2, v1

    if-nez v3, :cond_44

    .line 74
    const-string v3, "log"

    const-string v4, "Linking of program failed"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return v1

    .line 80
    :cond_44
    return v0
.end method

.method public static validateProgram(I)Z
    .registers 7
    .param p0, "programObjectId"    # I

    .line 85
    invoke-static {p0}, Landroid/opengl/GLES30;->glValidateProgram(I)V

    .line 86
    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 87
    .local v1, "validateStatus":[I
    const/4 v2, 0x0

    const v3, 0x8b83

    invoke-static {p0, v3, v1, v2}, Landroid/opengl/GLES30;->glGetProgramiv(II[II)V

    .line 88
    const-string v3, "log"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Results of validating program: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v5, v1, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "\nLog:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    invoke-static {p0}, Landroid/opengl/GLES30;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 88
    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    aget v3, v1, v2

    if-eqz v3, :cond_36

    goto :goto_37

    :cond_36
    move v0, v2

    :goto_37
    return v0
.end method
