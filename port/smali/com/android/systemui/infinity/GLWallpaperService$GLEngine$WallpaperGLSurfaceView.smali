.class Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;
.super Landroid/opengl/GLSurfaceView;
.source "GLWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WallpaperGLSurfaceView"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;


# direct methods
.method constructor <init>(Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;Landroid/content/Context;)V
    .registers 3
    .param p1, "this$1"    # Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;
    .param p2, "context"    # Landroid/content/Context;

    .line 97
    iput-object p1, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->this$1:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;

    .line 98
    invoke-direct {p0, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 99
    return-void
.end method


# virtual methods
.method public getHolder()Landroid/view/SurfaceHolder;
    .registers 2

    .line 103
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->this$1:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->getSurfaceHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    return-object v0
.end method

.method public onDestroy()V
    .registers 1

    .line 107
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onDetachedFromWindow()V

    .line 108
    return-void
.end method
