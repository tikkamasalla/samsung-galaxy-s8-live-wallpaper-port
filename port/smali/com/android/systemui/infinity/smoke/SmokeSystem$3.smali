.class Lcom/android/systemui/infinity/smoke/SmokeSystem$3;
.super Ljava/lang/Object;
.source "SmokeSystem.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/infinity/smoke/SmokeSystem;->hideSmoke(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/infinity/smoke/SmokeSystem;


# direct methods
.method constructor <init>(Lcom/android/systemui/infinity/smoke/SmokeSystem;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/systemui/infinity/smoke/SmokeSystem;

    .line 95
    iput-object p1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem$3;->this$0:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V
    .registers 4
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 98
    invoke-virtual {p1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->getCurrentValue()F

    move-result v0

    .line 99
    .local v0, "value":F
    iget-object v1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem$3;->this$0:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    iput v0, v1, Lcom/android/systemui/infinity/smoke/SmokeSystem;->targetSmokeAlpha:F

    .line 100
    iget-object v1, p0, Lcom/android/systemui/infinity/smoke/SmokeSystem$3;->this$0:Lcom/android/systemui/infinity/smoke/SmokeSystem;

    # invokes: Lcom/android/systemui/infinity/smoke/SmokeSystem;->invalidate()V
    invoke-static {v1}, Lcom/android/systemui/infinity/smoke/SmokeSystem;->access$000(Lcom/android/systemui/infinity/smoke/SmokeSystem;)V

    .line 101
    return-void
.end method
