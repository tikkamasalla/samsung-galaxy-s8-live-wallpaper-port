.class public Lcom/android/systemui/infinity/particle/Geometry;
.super Ljava/lang/Object;
.source "Geometry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/infinity/particle/Geometry$Plane;,
        Lcom/android/systemui/infinity/particle/Geometry$Sphere;,
        Lcom/android/systemui/infinity/particle/Geometry$Cylinder;,
        Lcom/android/systemui/infinity/particle/Geometry$Circle;,
        Lcom/android/systemui/infinity/particle/Geometry$Ray;,
        Lcom/android/systemui/infinity/particle/Geometry$Vector;,
        Lcom/android/systemui/infinity/particle/Geometry$Point;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static distanceBetween(Lcom/android/systemui/infinity/particle/Geometry$Point;Lcom/android/systemui/infinity/particle/Geometry$Ray;)F
    .registers 7
    .param p0, "point"    # Lcom/android/systemui/infinity/particle/Geometry$Point;
    .param p1, "ray"    # Lcom/android/systemui/infinity/particle/Geometry$Ray;

    .line 133
    iget-object v0, p1, Lcom/android/systemui/infinity/particle/Geometry$Ray;->point:Lcom/android/systemui/infinity/particle/Geometry$Point;

    invoke-static {v0, p0}, Lcom/android/systemui/infinity/particle/Geometry;->vectorBetween(Lcom/android/systemui/infinity/particle/Geometry$Point;Lcom/android/systemui/infinity/particle/Geometry$Point;)Lcom/android/systemui/infinity/particle/Geometry$Vector;

    move-result-object v0

    .line 134
    .local v0, "p1ToPoint":Lcom/android/systemui/infinity/particle/Geometry$Vector;
    iget-object v1, p1, Lcom/android/systemui/infinity/particle/Geometry$Ray;->point:Lcom/android/systemui/infinity/particle/Geometry$Point;

    iget-object v2, p1, Lcom/android/systemui/infinity/particle/Geometry$Ray;->vector:Lcom/android/systemui/infinity/particle/Geometry$Vector;

    invoke-virtual {v1, v2}, Lcom/android/systemui/infinity/particle/Geometry$Point;->translate(Lcom/android/systemui/infinity/particle/Geometry$Vector;)Lcom/android/systemui/infinity/particle/Geometry$Point;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/android/systemui/infinity/particle/Geometry;->vectorBetween(Lcom/android/systemui/infinity/particle/Geometry$Point;Lcom/android/systemui/infinity/particle/Geometry$Point;)Lcom/android/systemui/infinity/particle/Geometry$Vector;

    move-result-object v1

    .line 141
    .local v1, "p2ToPoint":Lcom/android/systemui/infinity/particle/Geometry$Vector;
    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/Geometry$Vector;->crossProduct(Lcom/android/systemui/infinity/particle/Geometry$Vector;)Lcom/android/systemui/infinity/particle/Geometry$Vector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/systemui/infinity/particle/Geometry$Vector;->length()F

    move-result v2

    .line 142
    .local v2, "areaOfTriangleTimesTwo":F
    iget-object v3, p1, Lcom/android/systemui/infinity/particle/Geometry$Ray;->vector:Lcom/android/systemui/infinity/particle/Geometry$Vector;

    invoke-virtual {v3}, Lcom/android/systemui/infinity/particle/Geometry$Vector;->length()F

    move-result v3

    .line 147
    .local v3, "lengthOfBase":F
    div-float v4, v2, v3

    .line 148
    .local v4, "distanceFromPointToRay":F
    return v4
.end method

.method public static intersectionPoint(Lcom/android/systemui/infinity/particle/Geometry$Ray;Lcom/android/systemui/infinity/particle/Geometry$Plane;)Lcom/android/systemui/infinity/particle/Geometry$Point;
    .registers 6
    .param p0, "ray"    # Lcom/android/systemui/infinity/particle/Geometry$Ray;
    .param p1, "plane"    # Lcom/android/systemui/infinity/particle/Geometry$Plane;

    .line 155
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/Geometry$Ray;->point:Lcom/android/systemui/infinity/particle/Geometry$Point;

    iget-object v1, p1, Lcom/android/systemui/infinity/particle/Geometry$Plane;->point:Lcom/android/systemui/infinity/particle/Geometry$Point;

    invoke-static {v0, v1}, Lcom/android/systemui/infinity/particle/Geometry;->vectorBetween(Lcom/android/systemui/infinity/particle/Geometry$Point;Lcom/android/systemui/infinity/particle/Geometry$Point;)Lcom/android/systemui/infinity/particle/Geometry$Vector;

    move-result-object v0

    .line 157
    .local v0, "rayToPlaneVector":Lcom/android/systemui/infinity/particle/Geometry$Vector;
    iget-object v1, p1, Lcom/android/systemui/infinity/particle/Geometry$Plane;->normal:Lcom/android/systemui/infinity/particle/Geometry$Vector;

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/particle/Geometry$Vector;->dotProduct(Lcom/android/systemui/infinity/particle/Geometry$Vector;)F

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/infinity/particle/Geometry$Ray;->vector:Lcom/android/systemui/infinity/particle/Geometry$Vector;

    iget-object v3, p1, Lcom/android/systemui/infinity/particle/Geometry$Plane;->normal:Lcom/android/systemui/infinity/particle/Geometry$Vector;

    .line 158
    invoke-virtual {v2, v3}, Lcom/android/systemui/infinity/particle/Geometry$Vector;->dotProduct(Lcom/android/systemui/infinity/particle/Geometry$Vector;)F

    move-result v2

    div-float/2addr v1, v2

    .line 160
    .local v1, "scaleFactor":F
    iget-object v2, p0, Lcom/android/systemui/infinity/particle/Geometry$Ray;->point:Lcom/android/systemui/infinity/particle/Geometry$Point;

    iget-object v3, p0, Lcom/android/systemui/infinity/particle/Geometry$Ray;->vector:Lcom/android/systemui/infinity/particle/Geometry$Vector;

    invoke-virtual {v3, v1}, Lcom/android/systemui/infinity/particle/Geometry$Vector;->scale(F)Lcom/android/systemui/infinity/particle/Geometry$Vector;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/systemui/infinity/particle/Geometry$Point;->translate(Lcom/android/systemui/infinity/particle/Geometry$Vector;)Lcom/android/systemui/infinity/particle/Geometry$Point;

    move-result-object v2

    .line 161
    .local v2, "intersectionPoint":Lcom/android/systemui/infinity/particle/Geometry$Point;
    return-object v2
.end method

.method public static intersects(Lcom/android/systemui/infinity/particle/Geometry$Sphere;Lcom/android/systemui/infinity/particle/Geometry$Ray;)Z
    .registers 4
    .param p0, "sphere"    # Lcom/android/systemui/infinity/particle/Geometry$Sphere;
    .param p1, "ray"    # Lcom/android/systemui/infinity/particle/Geometry$Ray;

    .line 126
    iget-object v0, p0, Lcom/android/systemui/infinity/particle/Geometry$Sphere;->center:Lcom/android/systemui/infinity/particle/Geometry$Point;

    invoke-static {v0, p1}, Lcom/android/systemui/infinity/particle/Geometry;->distanceBetween(Lcom/android/systemui/infinity/particle/Geometry$Point;Lcom/android/systemui/infinity/particle/Geometry$Ray;)F

    move-result v0

    iget v1, p0, Lcom/android/systemui/infinity/particle/Geometry$Sphere;->radius:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public static vectorBetween(Lcom/android/systemui/infinity/particle/Geometry$Point;Lcom/android/systemui/infinity/particle/Geometry$Point;)Lcom/android/systemui/infinity/particle/Geometry$Vector;
    .registers 7
    .param p0, "from"    # Lcom/android/systemui/infinity/particle/Geometry$Point;
    .param p1, "to"    # Lcom/android/systemui/infinity/particle/Geometry$Point;

    .line 122
    new-instance v0, Lcom/android/systemui/infinity/particle/Geometry$Vector;

    iget v1, p1, Lcom/android/systemui/infinity/particle/Geometry$Point;->x:F

    iget v2, p0, Lcom/android/systemui/infinity/particle/Geometry$Point;->x:F

    sub-float/2addr v1, v2

    iget v2, p1, Lcom/android/systemui/infinity/particle/Geometry$Point;->y:F

    iget v3, p0, Lcom/android/systemui/infinity/particle/Geometry$Point;->y:F

    sub-float/2addr v2, v3

    iget v3, p1, Lcom/android/systemui/infinity/particle/Geometry$Point;->z:F

    iget v4, p0, Lcom/android/systemui/infinity/particle/Geometry$Point;->z:F

    sub-float/2addr v3, v4

    invoke-direct {v0, v1, v2, v3}, Lcom/android/systemui/infinity/particle/Geometry$Vector;-><init>(FFF)V

    return-object v0
.end method
