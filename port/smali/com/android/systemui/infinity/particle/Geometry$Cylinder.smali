.class public Lcom/android/systemui/infinity/particle/Geometry$Cylinder;
.super Ljava/lang/Object;
.source "Geometry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/infinity/particle/Geometry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Cylinder"
.end annotation


# instance fields
.field public final center:Lcom/android/systemui/infinity/particle/Geometry$Point;

.field public final height:F

.field public final radius:F


# direct methods
.method public constructor <init>(Lcom/android/systemui/infinity/particle/Geometry$Point;FF)V
    .registers 4
    .param p1, "center"    # Lcom/android/systemui/infinity/particle/Geometry$Point;
    .param p2, "radius"    # F
    .param p3, "height"    # F

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    iput-object p1, p0, Lcom/android/systemui/infinity/particle/Geometry$Cylinder;->center:Lcom/android/systemui/infinity/particle/Geometry$Point;

    .line 94
    iput p2, p0, Lcom/android/systemui/infinity/particle/Geometry$Cylinder;->radius:F

    .line 95
    iput p3, p0, Lcom/android/systemui/infinity/particle/Geometry$Cylinder;->height:F

    .line 96
    return-void
.end method
