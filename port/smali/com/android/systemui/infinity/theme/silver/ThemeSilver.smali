.class public Lcom/android/systemui/infinity/theme/silver/ThemeSilver;
.super Lcom/android/systemui/infinity/theme/Theme;
.source "ThemeSilver.java"

# interfaces
.implements Lcom/android/systemui/infinity/theme/ThemeInterface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 16
    invoke-direct {p0, p1}, Lcom/android/systemui/infinity/theme/Theme;-><init>(Landroid/content/Context;)V

    .line 17
    return-void
.end method


# virtual methods
.method public getHomeBackgroundSystem()Lcom/android/systemui/infinity/background/BackgroundSystem;
    .registers 3

    .line 31
    new-instance v0, Lcom/android/systemui/infinity/theme/silver/BackgroundSilverSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/theme/silver/ThemeSilver;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/theme/silver/BackgroundSilverSystem;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getParticleSystem()Lcom/android/systemui/infinity/particle/GalaxyParticleSystem;
    .registers 3

    .line 36
    new-instance v0, Lcom/android/systemui/infinity/theme/silver/ParticleSilverSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/theme/silver/ThemeSilver;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/theme/silver/ParticleSilverSystem;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getSmokeSystem()Lcom/android/systemui/infinity/smoke/SmokeSystem;
    .registers 3

    .line 26
    new-instance v0, Lcom/android/systemui/infinity/theme/silver/SmokeSilverSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/theme/silver/ThemeSilver;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/theme/silver/SmokeSilverSystem;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getTangramSystem()Lcom/android/systemui/infinity/tangram/TangramSystem;
    .registers 3

    .line 21
    new-instance v0, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;

    iget-object v1, p0, Lcom/android/systemui/infinity/theme/silver/ThemeSilver;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/infinity/theme/silver/TangramSilverSystem;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
