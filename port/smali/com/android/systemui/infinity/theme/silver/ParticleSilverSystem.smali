.class public Lcom/android/systemui/infinity/theme/silver/ParticleSilverSystem;
.super Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;
.source "ParticleSilverSystem.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 11
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;-><init>(Landroid/content/Context;)V

    .line 12
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/infinity/theme/silver/ParticleSilverSystem;->isRight:Z

    .line 13
    return-void
.end method


# virtual methods
.method public draw([F[F[F)V
    .registers 4
    .param p1, "viewProjectionMatrix"    # [F
    .param p2, "viewMatrix"    # [F
    .param p3, "projectionMatrix"    # [F

    .line 18
    invoke-super {p0, p1, p2, p3}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->draw([F[F[F)V

    .line 19
    return-void
.end method
