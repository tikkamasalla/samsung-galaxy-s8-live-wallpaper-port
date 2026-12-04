.class public Lcom/android/systemui/infinity/theme/ThemeFactory;
.super Ljava/lang/Object;
.source "ThemeFactory.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getTheme(Landroid/content/Context;I)Lcom/android/systemui/infinity/theme/ThemeInterface;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "type"    # I

    .line 24
    if-nez p1, :cond_8

    .line 25
    new-instance v0, Lcom/android/systemui/infinity/theme/black/ThemeBlack;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/theme/black/ThemeBlack;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 26
    :cond_8
    const/4 v0, 0x2

    if-ne p1, v0, :cond_11

    .line 27
    new-instance v0, Lcom/android/systemui/infinity/theme/blue/ThemeBlue;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/theme/blue/ThemeBlue;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 28
    :cond_11
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1a

    .line 29
    new-instance v0, Lcom/android/systemui/infinity/theme/gold/ThemeGold;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/theme/gold/ThemeGold;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 30
    :cond_1a
    const/4 v0, 0x3

    if-ne p1, v0, :cond_23

    .line 31
    new-instance v0, Lcom/android/systemui/infinity/theme/orchid/ThemeOrchid;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/theme/orchid/ThemeOrchid;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 32
    :cond_23
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2c

    .line 33
    new-instance v0, Lcom/android/systemui/infinity/theme/pink/ThemePink;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/theme/pink/ThemePink;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 34
    :cond_2c
    const/4 v0, 0x5

    if-ne p1, v0, :cond_35

    .line 35
    new-instance v0, Lcom/android/systemui/infinity/theme/silver/ThemeSilver;

    invoke-direct {v0, p0}, Lcom/android/systemui/infinity/theme/silver/ThemeSilver;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 37
    :cond_35
    const/4 v0, 0x0

    return-object v0
.end method
