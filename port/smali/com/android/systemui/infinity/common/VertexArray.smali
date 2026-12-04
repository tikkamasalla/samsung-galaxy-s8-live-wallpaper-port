.class public Lcom/android/systemui/infinity/common/VertexArray;
.super Ljava/lang/Object;
.source "VertexArray.java"


# instance fields
.field private final floatBuffer:Ljava/nio/FloatBuffer;


# direct methods
.method public constructor <init>([F)V
    .registers 4
    .param p1, "vertexData"    # [F

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 19
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/infinity/common/VertexArray;->floatBuffer:Ljava/nio/FloatBuffer;

    .line 20
    return-void
.end method


# virtual methods
.method public setVertexAttribPointer(IIII)V
    .registers 12
    .param p1, "dataOffset"    # I
    .param p2, "attributeLocation"    # I
    .param p3, "componentCount"    # I
    .param p4, "stride"    # I

    .line 24
    iget-object v0, p0, Lcom/android/systemui/infinity/common/VertexArray;->floatBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 25
    iget-object v6, p0, Lcom/android/systemui/infinity/common/VertexArray;->floatBuffer:Ljava/nio/FloatBuffer;

    const/16 v3, 0x1406

    const/4 v4, 0x0

    move v1, p2

    move v2, p3

    move v5, p4

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 27
    invoke-static {p2}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 29
    iget-object v0, p0, Lcom/android/systemui/infinity/common/VertexArray;->floatBuffer:Ljava/nio/FloatBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 30
    return-void
.end method

.method public updateBuffer([FII)V
    .registers 6
    .param p1, "vertexData"    # [F
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 37
    iget-object v0, p0, Lcom/android/systemui/infinity/common/VertexArray;->floatBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, p2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 38
    iget-object v0, p0, Lcom/android/systemui/infinity/common/VertexArray;->floatBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 39
    iget-object v0, p0, Lcom/android/systemui/infinity/common/VertexArray;->floatBuffer:Ljava/nio/FloatBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 40
    return-void
.end method
