.class public Lcom/android/systemui/infinity/theme/pink/ParticlePinkSystem;
.super Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;
.source "ParticlePinkSystem.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 11
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;-><init>(Landroid/content/Context;)V

    .line 12
    return-void
.end method


# virtual methods
.method public draw([F[F[F)V
    .registers 4
    .param p1, "viewProjectionMatrix"    # [F
    .param p2, "viewMatrix"    # [F
    .param p3, "projectionMatrix"    # [F

    .line 17
    invoke-super {p0, p1, p2, p3}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->draw([F[F[F)V

    .line 18
    return-void
.end method
