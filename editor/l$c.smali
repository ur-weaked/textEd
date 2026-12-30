.class Ljoa/zipper/editor/l$c;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljoa/zipper/editor/l$b;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Landroid/app/ProgressDialog;

.field private b:Z

.field private c:Z

.field private d:Ljava/lang/String;

.field final synthetic e:Ljoa/zipper/editor/l;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/l;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/l$c;->c:Z

    const-string p1, ""

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/l$c;->d:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/l$c;Z)Z
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/l$c;->b:Z

    return p1
.end method

.method private b()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/l$c;->b:Z

    if-nez v0, :cond_d

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 5

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {p1}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;)Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    const/4 v0, 0x0

    .line 3
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    if-eqz p1, :cond_12

    return-object v0

    .line 4
    :cond_12
    invoke-direct {p0}, Ljoa/zipper/editor/l$c;->b()Z

    move-result p1

    if-eqz p1, :cond_19

    return-object v0

    :cond_19
    const/4 p1, 0x1

    .line 5
    :try_start_1a
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v0}, Ljoa/zipper/editor/l;->c(Ljoa/zipper/editor/l;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v1}, Ljoa/zipper/editor/l;->d(Ljoa/zipper/editor/l;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 7
    :cond_2a
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_66

    .line 8
    new-instance v1, Ljoa/zipper/editor/l$b;

    invoke-direct {v1}, Ljoa/zipper/editor/l$b;-><init>()V

    .line 9
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v2

    iput v2, v1, Ljoa/zipper/editor/l$b;->a:I

    .line 10
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v2

    iput v2, v1, Ljoa/zipper/editor/l$b;->b:I

    .line 11
    iget-object v2, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v2}, Ljoa/zipper/editor/l;->e(Ljoa/zipper/editor/l;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 12
    invoke-direct {p0}, Ljoa/zipper/editor/l$c;->b()Z

    move-result v1
    :try_end_4e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1a .. :try_end_4e} :catch_51

    if-eqz v1, :cond_2a

    goto :goto_66

    :catch_51
    move-exception v0

    .line 13
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 14
    iput-boolean p1, p0, Ljoa/zipper/editor/l$c;->c:Z

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v0}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;)Landroid/app/Activity;

    move-result-object v0

    const v1, 0x7f0e0107

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/l$c;->d:Ljava/lang/String;

    .line 16
    :cond_66
    :goto_66
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public a()V
    .registers 4

    .line 31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_f

    .line 32
    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_14

    :cond_f
    new-array v0, v1, [Ljava/lang/String;

    .line 33
    invoke-virtual {p0, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_14
    return-void
.end method

.method protected a(Ljava/lang/Boolean;)V
    .registers 5

    const/4 p1, 0x0

    .line 17
    :try_start_1
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v0}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_5a

    if-eqz v0, :cond_15

    .line 18
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v0, p1}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;Landroid/app/Activity;)Landroid/app/Activity;

    .line 19
    iput-object p1, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    return-void

    .line 20
    :cond_15
    :try_start_15
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    iget-object v0, v0, Ljoa/zipper/editor/l;->g:Ljoa/zipper/editor/l$a;

    iget-object v1, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v1}, Ljoa/zipper/editor/l;->e(Ljoa/zipper/editor/l;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-interface {v0, v1}, Ljoa/zipper/editor/l$a;->a(Ljava/util/ArrayList;)V

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v0, p1}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 23
    iget-boolean v0, p0, Ljoa/zipper/editor/l$c;->b:Z

    if-nez v0, :cond_52

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_52

    .line 24
    iget-boolean v0, p0, Ljoa/zipper/editor/l$c;->c:Z

    if-eqz v0, :cond_52

    iget-object v0, p0, Ljoa/zipper/editor/l$c;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_52

    .line 25
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v0}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/l$c;->d:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_52
    .catchall {:try_start_15 .. :try_end_52} :catchall_5a

    .line 26
    :cond_52
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v0, p1}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;Landroid/app/Activity;)Landroid/app/Activity;

    .line 27
    iput-object p1, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    return-void

    :catchall_5a
    move-exception v0

    .line 28
    iget-object v1, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v1, p1}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;Landroid/app/Activity;)Landroid/app/Activity;

    .line 29
    iput-object p1, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    .line 30
    throw v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/l$c;->a([Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/l$c;->a(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/l$c;->a(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v0}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/l$c;->b:Z

    .line 3
    new-instance v1, Landroid/app/ProgressDialog;

    iget-object v2, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v2}, Ljoa/zipper/editor/l;->a(Ljoa/zipper/editor/l;)Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    const v2, 0x7f0e011d

    .line 4
    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setTitle(I)V

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    iget-object v2, p0, Ljoa/zipper/editor/l$c;->e:Ljoa/zipper/editor/l;

    invoke-static {v2}, Ljoa/zipper/editor/l;->b(Ljoa/zipper/editor/l;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    new-instance v1, Ljoa/zipper/editor/l$c$a;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/l$c$a;-><init>(Ljoa/zipper/editor/l$c;)V

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/l$c;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method
