.class public Lcom/android/systemui/infinity/util/VelocityTracker;
.super Ljava/lang/Object;
.source "VelocityTracker.java"


# static fields
.field static instance:Lcom/android/systemui/infinity/util/VelocityTracker;


# instance fields
.field beforeXArray:[F

.field beforeYArray:[F

.field public checkCount:I

.field timeArray:[J

.field public totalMoveDistance:I

.field public totalMoveDistanceX:I

.field public totalMoveDistanceY:I

.field trackCount:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    const/16 v0, 0x14

    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    .line 11
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    .line 12
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    .line 13
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->timeArray:[J

    .line 14
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistance:I

    .line 15
    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistanceX:I

    .line 16
    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistanceY:I

    .line 18
    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    return-void
.end method

.method public static getInstance()Lcom/android/systemui/infinity/util/VelocityTracker;
    .registers 1

    .line 21
    sget-object v0, Lcom/android/systemui/infinity/util/VelocityTracker;->instance:Lcom/android/systemui/infinity/util/VelocityTracker;

    if-nez v0, :cond_b

    .line 22
    new-instance v0, Lcom/android/systemui/infinity/util/VelocityTracker;

    invoke-direct {v0}, Lcom/android/systemui/infinity/util/VelocityTracker;-><init>()V

    sput-object v0, Lcom/android/systemui/infinity/util/VelocityTracker;->instance:Lcom/android/systemui/infinity/util/VelocityTracker;

    .line 24
    :cond_b
    sget-object v0, Lcom/android/systemui/infinity/util/VelocityTracker;->instance:Lcom/android/systemui/infinity/util/VelocityTracker;

    return-object v0
.end method

.method private printValue()V
    .registers 7

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 119
    .local v0, "valueString":Ljava/lang/String;
    const/4 v1, 0x1

    move-object v3, v0

    move v0, v1

    .line 119
    .local v0, "i":I
    .local v3, "valueString":Ljava/lang/String;
    :goto_19
    iget v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    if-ge v0, v4, :cond_38

    .line 120
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v5, v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 119
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 122
    .end local v0    # "i":I
    :cond_38
    const-string v0, "log"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "valuex = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v2, v4, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 125
    .end local v3    # "valueString":Ljava/lang/String;
    .local v0, "valueString":Ljava/lang/String;
    nop

    .line 125
    .local v1, "i":I
    :goto_65
    iget v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    if-ge v1, v2, :cond_84

    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 125
    add-int/lit8 v1, v1, 0x1

    goto :goto_65

    .line 128
    .end local v1    # "i":I
    :cond_84
    const-string v1, "log"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "valueY = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    return-void
.end method


# virtual methods
.method public addHistory(FF)V
    .registers 16
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 54
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    .line 55
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    .line 57
    .local v2, "now":J
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_12
    if-lez v0, :cond_35

    .line 58
    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->timeArray:[J

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->timeArray:[J

    add-int/lit8 v6, v0, -0x1

    aget-wide v5, v5, v6

    aput-wide v5, v4, v0

    .line 59
    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    add-int/lit8 v6, v0, -0x1

    aget v5, v5, v6

    aput v5, v4, v0

    .line 60
    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    add-int/lit8 v6, v0, -0x1

    aget v5, v5, v6

    aput v5, v4, v0

    .line 57
    add-int/lit8 v0, v0, -0x1

    goto :goto_12

    .line 63
    .end local v0    # "i":I
    :cond_35
    iget-object v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->timeArray:[J

    const/4 v4, 0x0

    aput-wide v2, v0, v4

    .line 64
    iget-object v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aput p1, v0, v4

    .line 65
    iget-object v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aput p2, v0, v4

    .line 67
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistance:I

    int-to-double v5, v0

    iget-object v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v0, v0, v4

    iget-object v7, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v7, v7, v1

    sub-float/2addr v0, v7

    float-to-double v7, v0

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    iget-object v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v0, v0, v4

    iget-object v11, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v11, v11, v1

    sub-float/2addr v0, v11

    float-to-double v11, v0

    .line 68
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v9

    add-double/2addr v7, v9

    .line 67
    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    add-double/2addr v5, v7

    double-to-int v0, v5

    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistance:I

    .line 69
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistanceX:I

    int-to-float v0, v0

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v5, v5, v4

    iget-object v6, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v6, v6, v1

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v0, v5

    float-to-int v0, v0

    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistanceX:I

    .line 70
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistanceY:I

    int-to-float v0, v0

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v4, v5, v4

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v1, v5, v1

    sub-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistanceY:I

    .line 72
    return-void
.end method

.method public getAverageVelocityX()F
    .registers 5

    .line 100
    const/4 v0, 0x0

    .line 102
    .local v0, "totalDx":F
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_2
    iget v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    if-ge v1, v2, :cond_19

    .line 103
    iget-object v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    add-int/lit8 v3, v1, -0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v3, v3, v1

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    add-float/2addr v0, v2

    .line 102
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 105
    .end local v1    # "i":I
    :cond_19
    iget v1, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    int-to-float v1, v1

    div-float v1, v0, v1

    return v1
.end method

.method public getAverageVelocityX(I)F
    .registers 7
    .param p1, "count"    # I

    .line 150
    move v0, p1

    .line 151
    .local v0, "targetCount":I
    iget v1, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    if-le v0, v1, :cond_7

    .line 152
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    .line 155
    :cond_7
    const/4 v1, 0x0

    .line 156
    .local v1, "totalDx":F
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_9
    if-ge v2, v0, :cond_1a

    .line 157
    iget-object v3, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    add-int/lit8 v4, v2, -0x1

    aget v3, v3, v4

    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v4, v4, v2

    sub-float/2addr v3, v4

    add-float/2addr v1, v3

    .line 156
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 160
    .end local v2    # "i":I
    :cond_1a
    int-to-float v2, v0

    div-float v2, v1, v2

    return v2
.end method

.method public getAverageVelocityY(I)F
    .registers 7
    .param p1, "count"    # I

    .line 134
    move v0, p1

    .line 135
    .local v0, "targetCount":I
    iget v1, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    if-le v0, v1, :cond_7

    .line 136
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    .line 139
    :cond_7
    const/4 v1, 0x0

    .line 140
    .local v1, "totalDy":F
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_9
    if-ge v2, v0, :cond_1e

    .line 141
    iget-object v3, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    add-int/lit8 v4, v2, -0x1

    aget v3, v3, v4

    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v4, v4, v2

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v1, v3

    .line 140
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 144
    .end local v2    # "i":I
    :cond_1e
    int-to-float v2, v0

    div-float v2, v1, v2

    return v2
.end method

.method public getAverageX()F
    .registers 4

    .line 110
    const/4 v0, 0x0

    .line 111
    .local v0, "totalDx":F
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_2
    iget v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    if-ge v1, v2, :cond_e

    .line 112
    iget-object v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v2, v2, v1

    add-float/2addr v0, v2

    .line 111
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 114
    .end local v1    # "i":I
    :cond_e
    iget v1, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    int-to-float v1, v1

    div-float v1, v0, v1

    return v1
.end method

.method public getCheckCount()I
    .registers 2

    .line 45
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    return v0
.end method

.method public getHorizontalDragPercent(I)F
    .registers 9
    .param p1, "count"    # I

    .line 187
    const/4 v0, 0x0

    .line 189
    .local v0, "okCount":F
    move v1, p1

    .line 190
    .local v1, "targetCount":I
    iget v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    if-ge v2, v1, :cond_8

    .line 191
    iget v1, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    .line 194
    :cond_8
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    add-int/lit8 v3, v1, -0x1

    if-ge v2, v3, :cond_35

    .line 196
    iget-object v3, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v3, v3, v2

    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    add-int/lit8 v5, v2, 0x1

    aget v4, v4, v5

    sub-float/2addr v3, v4

    .line 197
    .local v3, "dx":F
    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v4, v4, v2

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    add-int/lit8 v6, v2, 0x1

    aget v5, v5, v6

    sub-float/2addr v4, v5

    .line 198
    .local v4, "dy":F
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v5, v5, v6

    if-gez v5, :cond_32

    .line 199
    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v0, v5

    .line 194
    .end local v3    # "dx":F
    .end local v4    # "dy":F
    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 202
    .end local v2    # "i":I
    :cond_35
    add-int/lit8 v2, p1, -0x1

    int-to-float v2, v2

    div-float v2, v0, v2

    return v2
.end method

.method public getLastVelocityX(I)F
    .registers 10
    .param p1, "count"    # I

    .line 88
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 90
    .local v0, "now":J
    const/4 v2, 0x0

    .line 91
    .local v2, "totalDx":F
    iget-object v3, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->timeArray:[J

    add-int/lit8 v4, p1, -0x1

    aget-wide v3, v3, v4

    .line 92
    .local v3, "from":J
    const/4 v5, 0x1

    .local v5, "i":I
    :goto_11
    if-ge v5, p1, :cond_22

    .line 93
    iget-object v6, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    add-int/lit8 v7, v5, -0x1

    aget v6, v6, v7

    iget-object v7, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v7, v7, v5

    sub-float/2addr v6, v7

    add-float/2addr v2, v6

    .line 92
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 95
    .end local v5    # "i":I
    :cond_22
    sub-long v5, v0, v3

    long-to-float v5, v5

    div-float v5, v2, v5

    return v5
.end method

.method public getLastVelocityY(I)F
    .registers 10
    .param p1, "count"    # I

    .line 76
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 78
    .local v0, "now":J
    const/4 v2, 0x0

    .line 79
    .local v2, "totalDx":F
    iget-object v3, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->timeArray:[J

    add-int/lit8 v4, p1, -0x1

    aget-wide v3, v3, v4

    .line 80
    .local v3, "from":J
    const/4 v5, 0x1

    .local v5, "i":I
    :goto_11
    if-ge v5, p1, :cond_22

    .line 81
    iget-object v6, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    add-int/lit8 v7, v5, -0x1

    aget v6, v6, v7

    iget-object v7, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v7, v7, v5

    sub-float/2addr v6, v7

    add-float/2addr v2, v6

    .line 80
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 83
    .end local v5    # "i":I
    :cond_22
    sub-long v5, v0, v3

    long-to-float v5, v5

    div-float v5, v2, v5

    return v5
.end method

.method public getTouchMode(I)I
    .registers 7
    .param p1, "count"    # I

    .line 207
    invoke-virtual {p0, p1}, Lcom/android/systemui/infinity/util/VelocityTracker;->getVerticalDragPercent(I)F

    move-result v0

    .line 208
    .local v0, "verticalPercent":F
    invoke-virtual {p0, p1}, Lcom/android/systemui/infinity/util/VelocityTracker;->getHorizontalDragPercent(I)F

    move-result v1

    .line 210
    .local v1, "horiznoalPercent":F
    const v2, 0x3f4ccccd

    cmpl-float v3, v1, v2

    const/4 v4, 0x0

    if-lez v3, :cond_1c

    .line 212
    invoke-virtual {p0, p1}, Lcom/android/systemui/infinity/util/VelocityTracker;->getAverageVelocityX(I)F

    move-result v2

    cmpl-float v2, v2, v4

    if-lez v2, :cond_1a

    .line 214
    const/4 v2, 0x1

    return v2

    .line 216
    :cond_1a
    const/4 v2, 0x2

    return v2

    .line 221
    :cond_1c
    cmpl-float v2, v0, v2

    if-lez v2, :cond_2c

    .line 223
    invoke-virtual {p0, p1}, Lcom/android/systemui/infinity/util/VelocityTracker;->getAverageVelocityY(I)F

    move-result v2

    cmpl-float v2, v2, v4

    if-lez v2, :cond_2a

    .line 224
    const/4 v2, 0x3

    return v2

    .line 226
    :cond_2a
    const/4 v2, 0x4

    return v2

    .line 230
    :cond_2c
    const/4 v2, 0x5

    return v2
.end method

.method public getTrackCount()I
    .registers 2

    .line 49
    iget v0, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    return v0
.end method

.method public getVerticalDragPercent(I)F
    .registers 9
    .param p1, "count"    # I

    .line 167
    const/4 v0, 0x0

    .line 169
    .local v0, "okCount":F
    move v1, p1

    .line 170
    .local v1, "targetCount":I
    iget v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    if-ge v2, v1, :cond_8

    .line 171
    iget v1, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    .line 174
    :cond_8
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    add-int/lit8 v3, v1, -0x1

    if-ge v2, v3, :cond_35

    .line 176
    iget-object v3, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aget v3, v3, v2

    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    add-int/lit8 v5, v2, 0x1

    aget v4, v4, v5

    sub-float/2addr v3, v4

    .line 177
    .local v3, "dx":F
    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aget v4, v4, v2

    iget-object v5, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    add-int/lit8 v6, v2, 0x1

    aget v5, v5, v6

    sub-float/2addr v4, v5

    .line 178
    .local v4, "dy":F
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_32

    .line 179
    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v0, v5

    .line 174
    .end local v3    # "dx":F
    .end local v4    # "dy":F
    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 182
    .end local v2    # "i":I
    :cond_35
    add-int/lit8 v2, p1, -0x1

    int-to-float v2, v2

    div-float v2, v0, v2

    return v2
.end method

.method public isSlow()Z
    .registers 3

    .line 237
    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lcom/android/systemui/infinity/util/VelocityTracker;->getAverageVelocityY(I)F

    move-result v0

    const/high16 v1, 0x41700000    # 15.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_e

    .line 238
    const/4 v0, 0x1

    return v0

    .line 240
    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public resetValue(FF)V
    .registers 8
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 29
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 31
    .local v0, "now":J
    const/4 v2, 0x0

    move v3, v2

    .local v3, "i":I
    :goto_b
    iget v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->trackCount:I

    if-ge v3, v4, :cond_1e

    .line 32
    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeXArray:[F

    aput p1, v4, v3

    .line 33
    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->beforeYArray:[F

    aput p2, v4, v3

    .line 34
    iget-object v4, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->timeArray:[J

    aput-wide v0, v4, v3

    .line 31
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 36
    .end local v3    # "i":I
    :cond_1e
    iput v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->checkCount:I

    .line 38
    iput v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistance:I

    .line 39
    iput v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistanceX:I

    .line 40
    iput v2, p0, Lcom/android/systemui/infinity/util/VelocityTracker;->totalMoveDistanceY:I

    .line 42
    return-void
.end method
