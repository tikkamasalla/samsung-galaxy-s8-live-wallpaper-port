.class public Lcom/android/systemui/infinity/theme/black/ParticleBlackSystem;
.super Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;
.source "ParticleBlackSystem.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 10
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;-><init>(Landroid/content/Context;)V

    .line 11
    return-void
.end method


# virtual methods
.method public draw([F[F[F)V
    .registers 4
    .param p1, "viewProjectionMatrix"    # [F
    .param p2, "viewMatrix"    # [F
    .param p3, "projectionMatrix"    # [F

    .line 16
    invoke-super {p0, p1, p2, p3}, Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;->draw([F[F[F)V

    .line 17
    return-void
.end method
