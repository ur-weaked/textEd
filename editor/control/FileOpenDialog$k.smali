.class Ljoa/zipper/editor/control/FileOpenDialog$k;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/FileOpenDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "k"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Z

.field private b:Ljava/lang/Runnable;

.field private c:Landroid/app/ProgressDialog;

.field final synthetic d:Ljoa/zipper/editor/control/FileOpenDialog;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/lang/Runnable;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->a:Z

    .line 3
    iput-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->b:Ljava/lang/Runnable;

    return-void
.end method

.method private b()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->a:Z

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
    .registers 8

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog$k;->b()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    return-object v0

    .line 2
    :cond_8
    sget-object p1, Lj/b/a/b/a;->e:Ljava/util/Vector;

    monitor-enter p1

    .line 3
    :try_start_b
    sget-object v1, Lj/b/a/b/a;->e:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-nez v1, :cond_46

    .line 4
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 5
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_28

    .line 6
    sget-object v2, Lj/b/a/b/a;->e:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 7
    :cond_28
    invoke-static {}, Lorg/test/flashtest/systeminfo/a;->a()Ljava/util/Vector;

    move-result-object v1

    const/4 v2, 0x0

    .line 8
    :goto_2d
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v2, v3, :cond_46

    .line 9
    sget-object v3, Lj/b/a/b/a;->e:Ljava/util/Vector;

    new-instance v4, Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 10
    :cond_46
    monitor-exit p1

    return-object v0

    :catchall_48
    move-exception v0

    monitor-exit p1
    :try_end_4a
    .catchall {:try_start_b .. :try_end_4a} :catchall_48

    goto :goto_4c

    :goto_4b
    throw v0

    :goto_4c
    goto :goto_4b
.end method

.method public a()V
    .registers 4

    .line 18
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_f

    .line 19
    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p0, v0, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_14

    :cond_f
    new-array v0, v1, [Ljava/lang/Void;

    .line 20
    invoke-virtual {p0, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_14
    return-void
.end method

.method protected a(Ljava/lang/Void;)V
    .registers 3

    .line 11
    :try_start_0
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->c:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_a

    :catch_6
    move-exception v0

    .line 12
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 13
    :goto_a
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog$k;->b()Z

    move-result v0

    if-eqz v0, :cond_11

    return-void

    :cond_11
    const/4 v0, 0x1

    .line 14
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->a:Z

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->b:Ljava/lang/Runnable;

    if-eqz v0, :cond_1b

    .line 16
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 17
    :cond_1b
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog$k;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog$k;->a(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 4

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 2
    :try_start_3
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->d(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->c:Landroid/app/ProgressDialog;

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->d(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e011d

    .line 4
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 5
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->c:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->c:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->c:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$k;->c:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_36} :catch_37

    goto :goto_3b

    :catch_37
    move-exception v0

    .line 10
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_3b
    return-void
.end method
