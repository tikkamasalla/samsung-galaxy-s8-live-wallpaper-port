.class Lcom/android/systemui/infinity/background/BackgroundSystem$3;
.super Ljava/lang/Object;
.source "BackgroundSystem.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/infinity/background/BackgroundSystem;->showHome()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/infinity/background/BackgroundSystem;


# direct methods
.method constructor <init>(Lcom/android/systemui/infinity/background/BackgroundSystem;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/systemui/infinity/background/BackgroundSystem;

    .line 104
    iput-object p1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem$3;->this$0:Lcom/android/systemui/infinity/background/BackgroundSystem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V
    .registers 4
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 107
    invoke-virtual {p1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->getCurrentValue()F

    move-result v0

    .line 108
    .local v0, "value":F
    iget-object v1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem$3;->this$0:Lcom/android/systemui/infinity/background/BackgroundSystem;

    iput v0, v1, Lcom/android/systemui/infinity/background/BackgroundSystem;->backgroundLockAlpha:F

    .line 109
    iget-object v1, p0, Lcom/android/systemui/infinity/background/BackgroundSystem$3;->this$0:Lcom/android/systemui/infinity/background/BackgroundSystem;

    # invokes: Lcom/android/systemui/infinity/background/BackgroundSystem;->invalidate()V
    invoke-static {v1}, Lcom/android/systemui/infinity/background/BackgroundSystem;->access$000(Lcom/android/systemui/infinity/background/BackgroundSystem;)V

    .line 110
    return-void
.end method
