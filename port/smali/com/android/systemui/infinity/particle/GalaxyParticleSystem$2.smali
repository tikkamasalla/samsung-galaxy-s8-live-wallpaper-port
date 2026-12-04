.class Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$2;
.super Ljava/lang/Object;
.source "GalaxyParticleSystem.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->changeFlickValue(FFJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;


# direct methods
.method constructor <init>(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    .line 257
    iput-object p1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$2;->this$0:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Lcom/altamirasoft/glanimationutil/GLValueAnimator;)V
    .registers 4
    .param p1, "animation"    # Lcom/altamirasoft/glanimationutil/GLValueAnimator;

    .line 260
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$2;->this$0:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-virtual {p1}, Lcom/altamirasoft/glanimationutil/GLValueAnimator;->getCurrentValue()F

    move-result v1

    iput v1, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentFlickValue:F

    .line 261
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$2;->this$0:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    # invokes: Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->invalidate()V
    invoke-static {v0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->access$000(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 262
    return-void
.end method
