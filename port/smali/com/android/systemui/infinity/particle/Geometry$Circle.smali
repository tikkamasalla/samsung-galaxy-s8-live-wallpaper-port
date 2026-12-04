.class public Lcom/android/systemui/infinity/particle/Geometry$Circle;
.super Ljava/lang/Object;
.source "Geometry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/infinity/particle/Geometry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Circle"
.end annotation


# instance fields
.field public final center:Lcom/android/systemui/infinity/particle/Geometry$Point;

.field public final radius:F


# direct methods
.method public constructor <init>(Lcom/android/systemui/infinity/particle/Geometry$Point;F)V
    .registers 3
    .param p1, "center"    # Lcom/android/systemui/infinity/particle/Geometry$Point;
    .param p2, "radius"    # F

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lcom/android/systemui/infinity/particle/Geometry$Circle;->center:Lcom/android/systemui/infinity/particle/Geometry$Point;

    .line 77
    iput p2, p0, Lcom/android/systemui/infinity/particle/Geometry$Circle;->radius:F

    .line 78
    return-void
.end method


# virtual methods
.method public scale(F)Lcom/android/systemui/infinity/particle/Geometry$Circle;
    .registers 5
    .param p1, "scale"    # F

    .line 81
    new-instance v0, Lcom/android/systemui/infinity/particle/Geometry$Circle;

    iget-object v1, p0, Lcom/android/systemui/infinity/particle/Geometry$Circle;->center:Lcom/android/systemui/infinity/particle/Geometry$Point;

    iget v2, p0, Lcom/android/systemui/infinity/particle/Geometry$Circle;->radius:F

    mul-float/2addr v2, p1

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/infinity/particle/Geometry$Circle;-><init>(Lcom/android/systemui/infinity/particle/Geometry$Point;F)V

    return-object v0
.end method
