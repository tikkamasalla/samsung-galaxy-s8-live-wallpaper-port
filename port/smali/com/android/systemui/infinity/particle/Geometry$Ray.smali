.class public Lcom/android/systemui/infinity/particle/Geometry$Ray;
.super Ljava/lang/Object;
.source "Geometry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/infinity/particle/Geometry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Ray"
.end annotation


# instance fields
.field public final point:Lcom/android/systemui/infinity/particle/Geometry$Point;

.field public final vector:Lcom/android/systemui/infinity/particle/Geometry$Vector;


# direct methods
.method public constructor <init>(Lcom/android/systemui/infinity/particle/Geometry$Point;Lcom/android/systemui/infinity/particle/Geometry$Vector;)V
    .registers 3
    .param p1, "point"    # Lcom/android/systemui/infinity/particle/Geometry$Point;
    .param p2, "vector"    # Lcom/android/systemui/infinity/particle/Geometry$Vector;

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/systemui/infinity/particle/Geometry$Ray;->point:Lcom/android/systemui/infinity/particle/Geometry$Point;

    .line 64
    iput-object p2, p0, Lcom/android/systemui/infinity/particle/Geometry$Ray;->vector:Lcom/android/systemui/infinity/particle/Geometry$Vector;

    .line 65
    return-void
.end method
