.class Ljoa/zipper/editor/FileSelectorActivity$f;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/FileSelectorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "f"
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
.field a:Z

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic e:Ljoa/zipper/editor/FileSelectorActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/FileSelectorActivity;Ljava/lang/String;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->a:Z

    .line 3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->d:Ljava/util/List;

    .line 4
    iput-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->b:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/FileSelectorActivity$f;)Z
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity$f;->c()Z

    move-result p0

    return p0
.end method

.method private c()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->a:Z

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
    .registers 12

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity$f;->c()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    return-object v0

    .line 3
    :cond_8
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->b:Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    const-string v2, "/"

    if-nez v1, :cond_49

    .line 5
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_3d

    .line 6
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3d

    .line 7
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->b:Ljava/lang/String;

    .line 8
    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v1, p1}, Ljoa/zipper/editor/FileSelectorActivity;->a(Ljoa/zipper/editor/FileSelectorActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    const-string v1, ""

    invoke-static {p1, v1}, Ljoa/zipper/editor/FileSelectorActivity;->b(Ljoa/zipper/editor/FileSelectorActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 10
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/FileSelectorActivity$f;->a([Ljava/lang/Void;)Ljava/lang/Void;

    goto :goto_48

    .line 11
    :cond_3d
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    const v1, 0x7f0e006f

    invoke-virtual {p1, v1}, Landroid/app/ListActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->c:Ljava/lang/String;

    :goto_48
    return-object v0

    .line 12
    :cond_49
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->b:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5d

    .line 13
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->d:Ljava/util/List;

    new-instance v2, Ljava/io/File;

    const-string v3, ".."

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 14
    :cond_5d
    array-length p1, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_60
    if-ge v3, p1, :cond_a3

    aget-object v4, v1, v3

    .line 15
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_70

    .line 16
    iget-object v5, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->d:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a0

    .line 17
    :cond_70
    iget-object v5, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v5}, Ljoa/zipper/editor/FileSelectorActivity;->e(Ljoa/zipper/editor/FileSelectorActivity;)[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_9b

    .line 18
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 19
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 20
    iget-object v6, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v6}, Ljoa/zipper/editor/FileSelectorActivity;->e(Ljoa/zipper/editor/FileSelectorActivity;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x0

    :goto_88
    if-ge v8, v7, :cond_a0

    aget-object v9, v6, v8

    .line 21
    invoke-virtual {v5, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_98

    .line 22
    iget-object v5, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->d:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a0

    :cond_98
    add-int/lit8 v8, v8, 0x1

    goto :goto_88

    .line 23
    :cond_9b
    iget-object v5, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->d:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a0
    :goto_a0
    add-int/lit8 v3, v3, 0x1

    goto :goto_60

    .line 24
    :cond_a3
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->d:Ljava/util/List;

    new-instance v1, Ljoa/zipper/editor/FileSelectorActivity$f$a;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/FileSelectorActivity$f$a;-><init>(Ljoa/zipper/editor/FileSelectorActivity$f;)V

    invoke-static {p1, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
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
    .registers 7

    .line 25
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 26
    :try_start_4
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity$f;->c()Z

    move-result v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_6c

    if-eqz v0, :cond_d

    .line 27
    iput-boolean p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->a:Z

    return-void

    .line 28
    :cond_d
    :try_start_d
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v0}, Ljoa/zipper/editor/FileSelectorActivity;->d(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 29
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->c:Ljava/lang/String;

    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 30
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->c:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 31
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_69

    .line 32
    :cond_2d
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    new-instance v2, Ljoa/zipper/editor/FileSelectorActivity$e;

    iget-object v3, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    iget-object v4, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->d:Ljava/util/List;

    invoke-direct {v2, v3, v4}, Ljoa/zipper/editor/FileSelectorActivity$e;-><init>(Ljoa/zipper/editor/FileSelectorActivity;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Landroid/app/ListActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    .line 33
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-virtual {v0}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v2}, Ljoa/zipper/editor/FileSelectorActivity;->f(Ljoa/zipper/editor/FileSelectorActivity;)I

    move-result v2

    if-gez v2, :cond_4a

    goto :goto_50

    :cond_4a
    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v1}, Ljoa/zipper/editor/FileSelectorActivity;->f(Ljoa/zipper/editor/FileSelectorActivity;)I

    move-result v1

    :goto_50
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v2}, Ljoa/zipper/editor/FileSelectorActivity;->g(Ljoa/zipper/editor/FileSelectorActivity;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 34
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-virtual {v0}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    new-instance v1, Ljoa/zipper/editor/FileSelectorActivity$f$b;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/FileSelectorActivity$f$b;-><init>(Ljoa/zipper/editor/FileSelectorActivity$f;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ListView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_69
    .catchall {:try_start_d .. :try_end_69} :catchall_6c

    .line 35
    :goto_69
    iput-boolean p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->a:Z

    return-void

    :catchall_6c
    move-exception v0

    iput-boolean p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->a:Z

    .line 36
    throw v0
.end method

.method public b()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->a:Z

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->a:Z

    const/4 v0, 0x0

    .line 3
    invoke-virtual {p0, v0}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_b
    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/FileSelectorActivity$f;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/FileSelectorActivity$f;->a(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v0}, Ljoa/zipper/editor/FileSelectorActivity;->d(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$f;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
