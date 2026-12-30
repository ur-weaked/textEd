.class Ljoa/zipper/editor/SettingsActivity$q;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "q"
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
.field a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljoa/zipper/editor/SettingsActivity;",
            ">;"
        }
    .end annotation
.end field

.field b:Lj/b/a/a/d/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj/b/a/a/d/a<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field d:Landroid/app/ProgressDialog;

.field e:Z


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/SettingsActivity;Ljoa/zipper/editor/SettingsActivity;Lj/b/a/a/d/a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljoa/zipper/editor/SettingsActivity;",
            "Lj/b/a/a/d/a<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->e:Z

    .line 3
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->a:Ljava/lang/ref/WeakReference;

    .line 4
    iput-object p3, p0, Ljoa/zipper/editor/SettingsActivity$q;->b:Lj/b/a/a/d/a;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 3

    .line 1
    iget-boolean p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->e:Z

    const/4 v0, 0x0

    if-nez p1, :cond_12

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_12

    .line 2
    :cond_c
    invoke-static {}, Ljoa/zipper/editor/t/c;->a()Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->c:Ljava/util/HashMap;

    :cond_12
    :goto_12
    return-object v0
.end method

.method public a()V
    .registers 4

    .line 11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_f

    .line 12
    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p0, v0, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_14

    :cond_f
    new-array v0, v1, [Ljava/lang/Void;

    .line 13
    invoke-virtual {p0, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_14
    return-void
.end method

.method protected a(Ljava/lang/Void;)V
    .registers 3

    .line 3
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->d:Landroid/app/ProgressDialog;

    if-eqz p1, :cond_a

    .line 5
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 6
    :cond_a
    iget-boolean p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->e:Z

    if-nez p1, :cond_26

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_26

    .line 7
    :cond_15
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->b:Lj/b/a/a/d/a;

    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$q;->c:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 8
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->b:Lj/b/a/a/d/a;

    .line 9
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->c:Ljava/util/HashMap;

    .line 10
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$q;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V

    :cond_26
    :goto_26
    return-void
.end method

.method public b()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/SettingsActivity$q;->e:Z

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/SettingsActivity$q;->e:Z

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

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/SettingsActivity$q;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/SettingsActivity$q;->a(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 5

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 2
    iget-boolean v0, p0, Ljoa/zipper/editor/SettingsActivity$q;->e:Z

    if-nez v0, :cond_37

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_37

    .line 3
    :cond_e
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$q;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$q;->a:Ljava/lang/ref/WeakReference;

    .line 4
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/SettingsActivity;

    invoke-virtual {v0}, Landroid/preference/PreferenceActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_37

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$q;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const/4 v1, 0x1

    const-string v2, "Please wait a moment"

    const-string v3, ""

    invoke-static {v0, v3, v2, v1, v1}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity$q;->d:Landroid/app/ProgressDialog;

    :cond_37
    :goto_37
    return-void
.end method
