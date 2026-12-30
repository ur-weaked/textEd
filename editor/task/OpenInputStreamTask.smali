.class public Ljoa/zipper/editor/task/OpenInputStreamTask;
.super Ljoa/zipper/editor/task/CommonTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljoa/zipper/editor/task/CommonTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Z

.field private b:Landroid/net/Uri;

.field private c:Ljava/lang/String;

.field private d:Ljava/io/File;

.field private e:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljoa/zipper/editor/u/a<",
            "Ljava/io/File;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Ljoa/zipper/editor/u/a<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/task/CommonTask;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->a:Z

    .line 3
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->e:Ljava/lang/ref/WeakReference;

    .line 4
    iput-object p2, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->b:Landroid/net/Uri;

    .line 5
    iput-object p3, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->c:Ljava/lang/String;

    .line 6
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->f:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private b()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->a:Z

    if-nez v0, :cond_d

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    return v0

    :cond_d
    :goto_d
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 11

    const/4 p1, 0x0

    .line 1
    :try_start_1
    invoke-direct {p0}, Ljoa/zipper/editor/task/OpenInputStreamTask;->b()Z

    move-result v0

    if-nez v0, :cond_d6

    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_11

    goto/16 :goto_d6

    .line 2
    :cond_11
    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->b:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_d7

    if-eqz v0, :cond_c5

    .line 3
    :try_start_25
    iget-object v1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->c:Ljava/lang/String;

    .line 4
    invoke-static {v1}, Ljoa/zipper/editor/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7b

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->b:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    .line 6
    invoke-static {v1}, Ljoa/zipper/editor/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7b

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->b:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lj/b/a/d/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "temp__"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 9
    invoke-static {v1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7a

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x6

    if-ge v3, v4, :cond_7a

    .line 10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7b

    :cond_7a
    move-object v1, v2

    .line 11
    :cond_7b
    :goto_7b
    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 12
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_8a

    .line 13
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 14
    :cond_8a
    invoke-static {v1, v2}, Lj/b/a/d/c;->a(Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 15
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->d:Ljava/io/File;

    .line 16
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->d:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_9c
    .catchall {:try_start_25 .. :try_end_9c} :catchall_c2

    const/16 v2, 0x4000

    :try_start_9e
    new-array v2, v2, [B

    const-wide/16 v3, 0x0

    .line 17
    :cond_a2
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_c6

    const/4 v6, 0x0

    .line 18
    invoke-virtual {v1, v2, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v5, v5

    add-long/2addr v3, v5

    .line 19
    invoke-direct {p0}, Ljoa/zipper/editor/task/OpenInputStreamTask;->b()Z

    move-result v5
    :try_end_b3
    .catchall {:try_start_9e .. :try_end_b3} :catchall_bd

    if-nez v5, :cond_c6

    const-wide/32 v5, 0x1400000

    cmp-long v7, v3, v5

    if-lez v7, :cond_a2

    goto :goto_c6

    :catchall_bd
    move-exception v2

    move-object v8, v2

    move-object v2, v1

    move-object v1, v8

    goto :goto_da

    :catchall_c2
    move-exception v1

    move-object v2, p1

    goto :goto_da

    :cond_c5
    move-object v1, p1

    :cond_c6
    :goto_c6
    if-eqz v0, :cond_d0

    .line 20
    :try_start_c8
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_cb
    .catch Ljava/io/IOException; {:try_start_c8 .. :try_end_cb} :catch_cc

    goto :goto_d0

    :catch_cc
    move-exception v0

    .line 21
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_d0
    :goto_d0
    if-eqz v1, :cond_f1

    .line 22
    :try_start_d2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_d5
    .catch Ljava/io/IOException; {:try_start_d2 .. :try_end_d5} :catch_ed

    goto :goto_f1

    :cond_d6
    :goto_d6
    return-object p1

    :catchall_d7
    move-exception v1

    move-object v0, p1

    move-object v2, v0

    .line 23
    :goto_da
    :try_start_da
    invoke-static {v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V
    :try_end_dd
    .catchall {:try_start_da .. :try_end_dd} :catchall_f2

    if-eqz v0, :cond_e7

    .line 24
    :try_start_df
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_e2
    .catch Ljava/io/IOException; {:try_start_df .. :try_end_e2} :catch_e3

    goto :goto_e7

    :catch_e3
    move-exception v0

    .line 25
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_e7
    :goto_e7
    if-eqz v2, :cond_f1

    .line 26
    :try_start_e9
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_ec
    .catch Ljava/io/IOException; {:try_start_e9 .. :try_end_ec} :catch_ed

    goto :goto_f1

    :catch_ed
    move-exception v0

    .line 27
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_f1
    :goto_f1
    return-object p1

    :catchall_f2
    move-exception p1

    if-eqz v0, :cond_fd

    .line 28
    :try_start_f5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_f8
    .catch Ljava/io/IOException; {:try_start_f5 .. :try_end_f8} :catch_f9

    goto :goto_fd

    :catch_f9
    move-exception v0

    .line 29
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_fd
    :goto_fd
    if-eqz v2, :cond_107

    .line 30
    :try_start_ff
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_102
    .catch Ljava/io/IOException; {:try_start_ff .. :try_end_102} :catch_103

    goto :goto_107

    :catch_103
    move-exception v0

    .line 31
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 32
    :cond_107
    :goto_107
    goto :goto_109

    :goto_108
    throw p1

    :goto_109
    goto :goto_108
.end method

.method public a()V
    .registers 2

    .line 45
    iget-boolean v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->a:Z

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->a:Z

    const/4 v0, 0x0

    .line 47
    invoke-virtual {p0, v0}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_b
    return-void
.end method

.method protected a(Ljava/lang/Void;)V
    .registers 7

    .line 33
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 34
    :try_start_4
    invoke-direct {p0}, Ljoa/zipper/editor/task/OpenInputStreamTask;->b()Z

    move-result v0

    if-nez v0, :cond_4d

    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4d

    .line 35
    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->d:Ljava/io/File;

    if-eqz v0, :cond_4d

    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->d:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->d:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_4d

    .line 36
    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4d

    .line 37
    iget-object v0, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/u/a;

    iget-object v1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->d:Ljava/io/File;

    invoke-interface {v0, v1}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V
    :try_end_4d
    .catchall {:try_start_4 .. :try_end_4d} :catchall_5a

    .line 38
    :cond_4d
    iput-boolean p1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->a:Z

    .line 39
    iget-object p1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 40
    iget-object p1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    return-void

    :catchall_5a
    move-exception v0

    .line 41
    iput-boolean p1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->a:Z

    .line 42
    iget-object p1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 43
    iget-object p1, p0, Ljoa/zipper/editor/task/OpenInputStreamTask;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 44
    throw v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/task/OpenInputStreamTask;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/task/OpenInputStreamTask;->a(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 1

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method
