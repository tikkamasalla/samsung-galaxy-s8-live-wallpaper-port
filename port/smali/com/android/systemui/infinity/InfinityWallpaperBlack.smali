.class public Lcom/android/systemui/infinity/InfinityWallpaperBlack;
.super Lcom/android/systemui/infinity/GalaxyWallpaperService;
.source "InfinityWallpaperBlack.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService;-><init>()V

    return-void
.end method


# virtual methods
.method protected getWallpaperTheme()Lcom/android/systemui/infinity/theme/ThemeInterface;
    .registers 2

    .line 12
    const-string v0, "black"

    invoke-virtual {p0, v0}, Lcom/android/systemui/infinity/InfinityWallpaperBlack;->setEdgeLightningColor(Ljava/lang/String;)V

    .line 13
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/systemui/infinity/theme/ThemeFactory;->getTheme(Landroid/content/Context;I)Lcom/android/systemui/infinity/theme/ThemeInterface;

    move-result-object v0

    return-object v0
.end method
