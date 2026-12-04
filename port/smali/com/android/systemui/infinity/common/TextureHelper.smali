.class public Lcom/android/systemui/infinity/common/TextureHelper;
.super Ljava/lang/Object;
.source "TextureHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TextureHelper"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static loadTexture(Landroid/content/Context;I)I
    .registers 3

    invoke-static {p0, p1}, Lcom/infinity/wallpaper/AstcTexture;->load(Landroid/content/Context;I)I

    move-result v0

    return v0
.end method
