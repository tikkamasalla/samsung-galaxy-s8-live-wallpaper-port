.class public Lcom/android/systemui/infinity/theme/Theme;
.super Ljava/lang/Object;
.source "Theme.java"


# instance fields
.field protected context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/android/systemui/infinity/theme/Theme;->context:Landroid/content/Context;

    .line 12
    return-void
.end method
