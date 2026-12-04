.class Lcom/android/systemui/infinity/GalaxyGyroRenderer$1$1;
.super Ljava/lang/Object;
.source "GalaxyGyroRenderer.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;


# direct methods
.method constructor <init>(Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;)V
    .registers 2
    .param p1, "this$1"    # Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;

    .line 53
    iput-object p1, p0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1$1;->this$1:Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 4
    .param p1, "animator"    # Landroid/animation/Animator;

    .line 68
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1$1;->this$1:Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;

    iget-object v0, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;->this$0:Lcom/android/systemui/infinity/GalaxyGyroRenderer;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->isAnimating:Z

    .line 69
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1$1;->this$1:Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;

    iget-object v0, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;->this$0:Lcom/android/systemui/infinity/GalaxyGyroRenderer;

    iput-boolean v1, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->isPendingAnimation:Z

    .line 70
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4
    .param p1, "animator"    # Landroid/animation/Animator;

    .line 62
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1$1;->this$1:Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;

    iget-object v0, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;->this$0:Lcom/android/systemui/infinity/GalaxyGyroRenderer;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->isAnimating:Z

    .line 63
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1$1;->this$1:Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;

    iget-object v0, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;->this$0:Lcom/android/systemui/infinity/GalaxyGyroRenderer;

    iput-boolean v1, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->isPendingAnimation:Z

    .line 64
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2
    .param p1, "animator"    # Landroid/animation/Animator;

    .line 75
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 4
    .param p1, "animator"    # Landroid/animation/Animator;

    .line 56
    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1$1;->this$1:Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;

    iget-object v0, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer$1;->this$0:Lcom/android/systemui/infinity/GalaxyGyroRenderer;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/systemui/infinity/GalaxyGyroRenderer;->isAnimating:Z

    .line 58
    return-void
.end method
