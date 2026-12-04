.class Lcom/android/systemui/infinity/tangram/TangramSystem$3;
.super Ljava/lang/Object;
.source "TangramSystem.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/infinity/tangram/TangramSystem;->hide(Z)V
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

    .line 276
    iput-object p1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$3;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V
    .registers 6
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 279
    invoke-virtual {p1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->getCurrentValue()F

    move-result v0

    .line 280
    .local v0, "value":F
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$3;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    iput v0, v1, Lcom/android/systemui/infinity/tangram/TangramSystem;->hideingProgress:F

    .line 281
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$3;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, v0

    iput v3, v1, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallAlpha:F

    .line 282
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$3;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    sub-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    sub-float/2addr v3, v2

    iput v3, v1, Lcom/android/systemui/infinity/tangram/TangramSystem;->overallScale:F

    .line 283
    iget-object v1, p0, Lcom/android/systemui/infinity/tangram/TangramSystem$3;->this$0:Lcom/android/systemui/infinity/tangram/TangramSystem;

    # invokes: Lcom/android/systemui/infinity/tangram/TangramSystem;->invalidate()V
    invoke-static {v1}, Lcom/android/systemui/infinity/tangram/TangramSystem;->access$000(Lcom/android/systemui/infinity/tangram/TangramSystem;)V

    .line 284
    return-void
.end method
