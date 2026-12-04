.class public Lcom/android/systemui/infinity/common/TextResourceReader;
.super Ljava/lang/Object;
.source "TextResourceReader.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static readTextFileFromResource(Landroid/content/Context;I)Ljava/lang/String;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "resourceId"    # I

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 18
    .local v0, "body":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 19
    .local v1, "inputStream":Ljava/io/InputStream;
    const/4 v2, 0x0

    .line 20
    .local v2, "inputStreamReader":Ljava/io/InputStreamReader;
    const/4 v3, 0x0

    .line 22
    .local v3, "bufferedReader":Ljava/io/BufferedReader;
    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v4

    move-object v1, v4

    .line 23
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object v2, v4

    .line 24
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v3, v4

    .line 26
    :goto_1d
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .local v5, "nextLine":Ljava/lang/String;
    if-eqz v4, :cond_2d

    .line 27
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_2c} :catch_56
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_8 .. :try_end_2c} :catch_3e
    .catchall {:try_start_8 .. :try_end_2c} :catchall_3c

    goto :goto_1d

    .line 35
    .end local v5    # "nextLine":Ljava/lang/String;
    :cond_2d
    invoke-static {v3}, Lcom/infinity/wallpaper/Compat;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 36
    invoke-static {v2}, Lcom/infinity/wallpaper/Compat;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 37
    invoke-static {v1}, Lcom/infinity/wallpaper/Compat;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 38
    nop

    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 35
    :catchall_3c
    move-exception v4

    goto :goto_6e

    .line 32
    :catch_3e
    move-exception v4

    .line 33
    .local v4, "nfe":Landroid/content/res/Resources$NotFoundException;
    :try_start_3f
    new-instance v5, Ljava/lang/RuntimeException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Resource not found: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v5

    .line 30
    .end local v4    # "nfe":Landroid/content/res/Resources$NotFoundException;
    :catch_56
    move-exception v4

    .line 31
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/RuntimeException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Could not open resource: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v5
    :try_end_6e
    .catchall {:try_start_3f .. :try_end_6e} :catchall_3c

    .line 35
    .end local v4    # "e":Ljava/io/IOException;
    :goto_6e
    invoke-static {v3}, Lcom/infinity/wallpaper/Compat;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 36
    invoke-static {v2}, Lcom/infinity/wallpaper/Compat;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 37
    invoke-static {v1}, Lcom/infinity/wallpaper/Compat;->closeQuietly(Ljava/lang/AutoCloseable;)V

    throw v4
.end method
