.class Lcom/android/systemui/infinity/tangram/TangramSystem$1;
.super Ljava/lang/Object;
.source "TangramSystem.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLCalculateUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/infinity/tangram/TangramSystem;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;


# direct methods
.method constructor <init>(Lcom/android/systemui/infinity/tangram/TangramSystem;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/systemui/infinity/tangram/TangramSystem;

    .line 86
    iput-object p1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinishUpdateValue(F)V
    .registers 2
    .param p1, "value"    # F

    .line 105
    return-void
.end method

.method public onUpdateCurrentValue(F)V
    .registers 7
    .param p1, "value"    # F

    .line 89
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->now:J

    .line 90
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-wide v0, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->beforeTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1b

    .line 91
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-wide v1, v1, Lcom/android/systemui/infinity/tangram/TangramSystem;->now:J

    iput-wide v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->beforeTime:J

    .line 92
    return-void

    .line 95
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-wide v1, v1, Lcom/android/systemui/infinity/tangram/TangramSystem;->now:J

    iget-object v3, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-wide v3, v3, Lcom/android/systemui/infinity/tangram/TangramSystem;->beforeTime:J

    sub-long/2addr v1, v3

    long-to-float v1, v1

    iput v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->term:F

    .line 96
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget v0, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->term:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_33

    .line 97
    return-void

    .line 98
    :cond_33
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/tangram/TangramSystem;->calculateFrame()V

    .line 99
    iget-object v0, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$1;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iget-wide v1, v1, Lcom/android/systemui/infinity/tangram/TangramSystem;->now:J

    iput-wide v1, v0, Lcom/android/systemui/infinity/tangram/TangramSystem;->beforeTime:J

    .line 100
    return-void
.end method
