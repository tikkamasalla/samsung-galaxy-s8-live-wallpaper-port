.class Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;
.super Landroid/service/wallpaper/WallpaperService$Engine;
.source "GLWallpaperService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/infinity/GLWallpaperService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GLEngine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;
    }
.end annotation


# instance fields
.field protected glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

.field protected rendererHasBeenSet:Z

.field final synthetic this$0:Lcom/android/systemui/infinity/GLWallpaperService;


# direct methods
.method constructor <init>(Lcom/android/systemui/infinity/GLWallpaperService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/systemui/infinity/GLWallpaperService;

    .line 45
    iput-object p1, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->this$0:Lcom/android/systemui/infinity/GLWallpaperService;

    invoke-direct {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;-><init>(Landroid/service/wallpaper/WallpaperService;)V

    return-void
.end method


# virtual methods
.method public getGlSurfaceView()Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    return-object v0
.end method

.method public onCreate(Landroid/view/SurfaceHolder;)V
    .registers 4
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .line 53
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onCreate(Landroid/view/SurfaceHolder;)V

    .line 54
    new-instance v0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    iget-object v1, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->this$0:Lcom/android/systemui/infinity/GLWallpaperService;

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;-><init>(Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    .line 55
    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 76
    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->onDestroy()V

    .line 77
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->onDestroy()V

    .line 78
    return-void
.end method

.method public onVisibilityChanged(Z)V
    .registers 3
    .param p1, "visible"    # Z

    .line 59
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onVisibilityChanged(Z)V

    .line 60
    invoke-static {}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->getInstance()Lcom/altamirasoft/glanimationutil/GLAnimatorManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/altamirasoft/glanimationutil/GLAnimatorManager;->setVisible(Z)V

    .line 61
    iget-boolean v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->rendererHasBeenSet:Z

    if-eqz v0, :cond_1b

    .line 62
    if-eqz p1, :cond_16

    .line 63
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->onResume()V

    goto :goto_1b

    .line 65
    :cond_16
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    invoke-virtual {v0}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->onPause()V

    .line 68
    :cond_1b
    :goto_1b
    return-void
.end method

.method protected setEGLContextClientVersion(I)V
    .registers 3
    .param p1, "version"    # I

    .line 88
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->setEGLContextClientVersion(I)V

    .line 89
    return-void
.end method

.method protected setPreserveEGLContextOnPause(Z)V
    .registers 3
    .param p1, "preserve"    # Z

    .line 92
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->setPreserveEGLContextOnPause(Z)V

    .line 93
    return-void
.end method

.method protected setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V
    .registers 4
    .param p1, "renderer"    # Landroid/opengl/GLSurfaceView$Renderer;

    .line 81
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 82
    iget-object v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->glSurfaceView:Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine$WallpaperGLSurfaceView;->setRenderMode(I)V

    .line 84
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/infinity/GLWallpaperService$GLEngine;->rendererHasBeenSet:Z

    .line 85
    return-void
.end method
