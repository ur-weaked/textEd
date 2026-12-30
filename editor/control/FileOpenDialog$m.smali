.class Ljoa/zipper/editor/control/FileOpenDialog$m;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/FileOpenDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "m"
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

.field private b:Ljava/lang/String;

.field private c:I

.field final synthetic d:Ljoa/zipper/editor/control/FileOpenDialog;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/lang/String;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->a:Z

    const/4 p1, -0x1

    .line 3
    iput p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    .line 4
    iput-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->b:Ljava/lang/String;

    return-void
.end method

.method private c()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->a:Z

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
    .registers 6

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog$m;->c()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    return-object v0

    .line 2
    :cond_8
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->C(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    const/4 v1, -0x1

    invoke-static {p1, v1}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Ljoa/zipper/editor/control/FileOpenDialog;I)I

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->x(Ljoa/zipper/editor/control/FileOpenDialog;)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_70

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->b(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$i;

    move-result-object p1

    if-eqz p1, :cond_bf

    .line 6
    :goto_28
    :try_start_28
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->b(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$i;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileOpenDialog$i;->getCount()I

    move-result p1

    if-ge v2, p1, :cond_bf

    .line 7
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog$m;->c()Z

    move-result p1

    if-eqz p1, :cond_3b

    return-object v0

    .line 8
    :cond_3b
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->b(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$i;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljoa/zipper/editor/control/FileOpenDialog$i;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj/b/a/a/b;

    .line 9
    iget-object p1, p1, Lj/b/a/a/b;->e:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->b:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_68

    .line 10
    iget p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    if-ne p1, v1, :cond_5b

    .line 11
    iput v2, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    .line 12
    :cond_5b
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->C(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_68} :catch_6b

    :cond_68
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :catch_6b
    move-exception p1

    .line 13
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    goto :goto_bf

    .line 14
    :cond_70
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->s(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$h;

    move-result-object p1

    if-eqz p1, :cond_bf

    .line 15
    :goto_78
    :try_start_78
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->s(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$h;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileOpenDialog$h;->getCount()I

    move-result p1

    if-ge v2, p1, :cond_bf

    .line 16
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog$m;->c()Z

    move-result p1

    if-eqz p1, :cond_8b

    return-object v0

    .line 17
    :cond_8b
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->s(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$h;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljoa/zipper/editor/control/FileOpenDialog$h;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj/b/a/a/b;

    .line 18
    iget-object p1, p1, Lj/b/a/a/b;->e:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->b:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_b8

    .line 19
    iget p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    if-ne p1, v1, :cond_ab

    .line 20
    iput v2, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    .line 21
    :cond_ab
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->C(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_b8} :catch_bb

    :cond_b8
    add-int/lit8 v2, v2, 0x1

    goto :goto_78

    :catch_bb
    move-exception p1

    .line 22
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_bf
    :goto_bf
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
    .registers 4

    .line 23
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 24
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog$m;->c()Z

    move-result p1

    if-eqz p1, :cond_a

    return-void

    .line 25
    :cond_a
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->y(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/ImageView;

    move-result-object p1

    const v0, 0x7f080175

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 26
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->x(Ljoa/zipper/editor/control/FileOpenDialog;)Z

    move-result p1

    const v0, 0x7f080179

    const/4 v1, 0x0

    if-eqz p1, :cond_49

    .line 27
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->b(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$i;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 28
    iget p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    if-ltz p1, :cond_6f

    .line 29
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1, v1}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Ljoa/zipper/editor/control/FileOpenDialog;I)I

    .line 30
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->e(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/ListView;

    move-result-object p1

    iget v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setSelection(I)V

    .line 31
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->y(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_6f

    .line 32
    :cond_49
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->s(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$h;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 33
    iget p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    if-ltz p1, :cond_6f

    .line 34
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1, v1}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Ljoa/zipper/editor/control/FileOpenDialog;I)I

    .line 35
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->v(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/GridView;

    move-result-object p1

    iget v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->c:I

    invoke-virtual {p1, v1}, Landroid/widget/GridView;->setSelection(I)V

    .line 36
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->d:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->y(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_6f
    :goto_6f
    return-void
.end method

.method public b()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->a:Z

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$m;->a:Z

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

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog$m;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog$m;->a(Ljava/lang/Void;)V

    return-void
.end method
