.class Ljoa/zipper/editor/control/FileOpenDialog$j;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/FileOpenDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "j"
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
.field a:Ljoa/zipper/editor/control/FileOpenDialog$g;

.field private b:Landroid/widget/ListView;

.field private c:Landroid/widget/GridView;

.field final synthetic d:Ljoa/zipper/editor/control/FileOpenDialog;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog;Landroid/widget/GridView;Ljoa/zipper/editor/control/FileOpenDialog$g;)V
    .registers 4

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 5
    iput-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->c:Landroid/widget/GridView;

    .line 6
    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    return-void
.end method

.method public constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog;Landroid/widget/ListView;Ljoa/zipper/editor/control/FileOpenDialog$g;)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2
    iput-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->b:Landroid/widget/ListView;

    .line 3
    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 5

    const/4 p1, 0x0

    .line 1
    :try_start_1
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileOpenDialog$g;->c:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_a

    goto :goto_f

    :catch_a
    move-exception v0

    .line 2
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    move-object v0, p1

    :goto_f
    if-eqz v0, :cond_2c

    .line 3
    array-length v1, v0

    if-nez v1, :cond_15

    goto :goto_2c

    .line 4
    :cond_15
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    iget-boolean v1, v1, Ljoa/zipper/editor/control/FileOpenDialog$g;->d:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_20

    .line 5
    invoke-virtual {p0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    return-object p1

    .line 6
    :cond_20
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/control/FileOpenDialog$j;->a([Ljava/io/File;)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    iget-boolean v0, v0, Ljoa/zipper/editor/control/FileOpenDialog$g;->d:Z

    if-eqz v0, :cond_2c

    .line 8
    invoke-virtual {p0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_2c
    :goto_2c
    return-object p1
.end method

.method public a()V
    .registers 4

    .line 37
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_f

    .line 38
    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p0, v0, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_14

    :cond_f
    new-array v0, v1, [Ljava/lang/Void;

    .line 39
    invoke-virtual {p0, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_14
    return-void
.end method

.method protected a(Ljava/lang/Void;)V
    .registers 3

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    iget-boolean p1, p1, Ljoa/zipper/editor/control/FileOpenDialog$g;->d:Z

    if-nez p1, :cond_2b

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result p1

    if-nez p1, :cond_2b

    .line 10
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    iget-object v0, p1, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    iget-object p1, p1, Ljoa/zipper/editor/control/FileOpenDialog$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 11
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->b:Landroid/widget/ListView;

    if-eqz p1, :cond_1f

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_26

    .line 13
    :cond_1f
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->c:Landroid/widget/GridView;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 14
    :goto_26
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_2b
    return-void
.end method

.method public a([Ljava/io/File;)V
    .registers 11

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 16
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 17
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    .line 18
    array-length v3, p1

    const/4 v4, 0x0

    :goto_11
    if-ge v4, v3, :cond_55

    aget-object v5, p1, v4

    .line 19
    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Ljava/util/Date;->setTime(J)V

    .line 20
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_38

    .line 21
    iget-object v6, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v6}, Ljoa/zipper/editor/control/FileOpenDialog;->w(Ljoa/zipper/editor/control/FileOpenDialog;)I

    move-result v6

    and-int/2addr v6, v7

    if-ne v6, v7, :cond_52

    .line 22
    new-instance v6, Lj/b/a/a/b;

    invoke-direct {v6, v5}, Lj/b/a/a/b;-><init>(Ljava/io/File;)V

    const/4 v5, 0x1

    .line 23
    iput v5, v6, Lj/b/a/a/b;->h:I

    .line 24
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_52

    .line 25
    :cond_38
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_52

    .line 26
    iget-object v6, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v6}, Ljoa/zipper/editor/control/FileOpenDialog;->w(Ljoa/zipper/editor/control/FileOpenDialog;)I

    move-result v6

    const/4 v8, 0x4

    and-int/2addr v6, v8

    if-ne v6, v8, :cond_52

    .line 27
    new-instance v6, Lj/b/a/a/b;

    invoke-direct {v6, v5}, Lj/b/a/a/b;-><init>(Ljava/io/File;)V

    .line 28
    iput v7, v6, Lj/b/a/a/b;->h:I

    .line 29
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_52
    :goto_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 30
    :cond_55
    new-instance p1, Ljoa/zipper/editor/control/FileOpenDialog$j$a;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/control/FileOpenDialog$j$a;-><init>(Ljoa/zipper/editor/control/FileOpenDialog$j;)V

    .line 31
    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 32
    invoke-static {v1, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 33
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_64
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_78

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj/b/a/a/b;

    .line 34
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    iget-object v2, v2, Ljoa/zipper/editor/control/FileOpenDialog$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_64

    .line 35
    :cond_78
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_90

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj/b/a/a/b;

    .line 36
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$j;->a:Ljoa/zipper/editor/control/FileOpenDialog$g;

    iget-object v1, v1, Ljoa/zipper/editor/control/FileOpenDialog$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7c

    :cond_90
    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog$j;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog$j;->a(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 1

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method
