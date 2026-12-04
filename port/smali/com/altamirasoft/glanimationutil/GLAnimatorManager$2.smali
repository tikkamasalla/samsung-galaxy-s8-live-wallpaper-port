.class Lcom/altamirasoft/glanimationutil/GLAnimatorManager$2;
.super Ljava/lang/Object;
.source "GLAnimatorManager.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->startAnim()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;


# direct methods
.method constructor <init>(Lcom/altamirasoft/glanimationutil/GLAnimatorManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    .line 167
    iput-object p1, p0, Lcom/altamirasoft/glanimationutil/GLAnimatorManager$2;->this$0:Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2
    .param p1, "animator"    # Landroid/animation/Animator;

    .line 181
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 2
    .param p1, "animator"    # Landroid/animation/Animator;

    .line 176
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2
    .param p1, "animator"    # Landroid/animation/Animator;

    .line 186
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 2
    .param p1, "animator"    # Landroid/animation/Animator;

    .line 171
    return-void
.end method
