.class public Lcom/android/systemui/infinity/theme/gold/ThemeGold;
.super Lcom/android/systemui/infinity/theme/Theme;
.source "ThemeGold.java"

# interfaces
.implements Lcom/android/systemui/infinity/theme/ThemeInterface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 17
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/theme/Theme;-><init>(Landroid/content/Context;)V

    .line 18
    return-void
.end method


# virtual methods
.method public getHomeBackgroundSystem()Lcom/android/systemui/infinity/background/BackgroundSystem;
    .registers 3

    .line 32
    new-instance v0, Lcom/android/systemui/infinity/theme/gold/BackgroundGoldSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/theme/gold/ThemeGold;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/theme/gold/BackgroundGoldSystem;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getParticleSystem()Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;
    .registers 3

    .line 37
    new-instance v0, Lcom/android/systemui/infinity/theme/gold/ParticleGoldSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/theme/gold/ThemeGold;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/theme/gold/ParticleGoldSystem;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getSmokeSystem()Lcom/android/systemui/infinity/smoke/SmokeSystem;
    .registers 3

    .line 27
    new-instance v0, Lcom/android/systemui/infinity/theme/gold/SmokeGoldSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/theme/gold/ThemeGold;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/theme/gold/SmokeGoldSystem;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getTangramSystem()Lcom/android/systemui/infinity/tangram/TangramSystem;
    .registers 3

    .line 22
    new-instance v0, Lcom/android/systemui/infinity/theme/gold/TangramGoldSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/theme/gold/ThemeGold;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/theme/gold/TangramGoldSystem;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
