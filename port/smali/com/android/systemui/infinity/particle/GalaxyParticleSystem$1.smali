.class Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$1;
.super Ljava/lang/Object;
.source "GalaxyParticleSystem.java"

# interfaces
.implements Lcom/altamirasoft/glanimationutil/GLEasingUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;-><init>(Landroid/content/Context;)V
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

    .line 150
    iput-object p1, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$1;->this$0:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinishUpdateValue(F)V
    .registers 2
    .param p1, "value"    # F

    .line 160
    return-void
.end method

.method public onUpdateCurrentValue(F)V
    .registers 3
    .param p1, "value"    # F

    .line 153
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$1;->this$0:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    iput p1, v0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->currentGyroValue:F

    .line 154
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem$1;->this$0:Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;

    # invokes: Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->invalidate()V
    invoke-static {v0}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->access$000(Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;)V

    .line 155
    return-void
.end method
