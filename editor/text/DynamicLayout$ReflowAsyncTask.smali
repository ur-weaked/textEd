.class Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/DynamicLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ReflowAsyncTask"
.end annotation


# instance fields
.field private a:Z

.field private b:Ljava/lang/CharSequence;

.field private c:Ljoa/zipper/editor/u/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljoa/zipper/editor/u/a<",
            "Ljoa/zipper/editor/text/DynamicLayout;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljoa/zipper/editor/text/DynamicLayout;

.field private e:Le/a/j/b;

.field final synthetic f:Ljoa/zipper/editor/text/DynamicLayout;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/text/DynamicLayout;Ljava/lang/CharSequence;Ljoa/zipper/editor/text/DynamicLayout;Ljoa/zipper/editor/u/a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljoa/zipper/editor/text/DynamicLayout;",
            "Ljoa/zipper/editor/u/a<",
            "Ljoa/zipper/editor/text/DynamicLayout;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->f:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    const/4 p1, 0x0

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->e:Le/a/j/b;

    .line 4
    iput-object p2, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    .line 5
    iput-object p3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->d:Ljoa/zipper/editor/text/DynamicLayout;

    .line 6
    iput-object p4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->c:Ljoa/zipper/editor/u/a;

    return-void
.end method

.method private b()V
    .registers 3

    .line 1
    :try_start_0
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    invoke-virtual {v0}, Ljoa/zipper/editor/AbcTextEditor;->c()Ljoa/zipper/editor/Main;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 2
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_16

    .line 3
    invoke-virtual {v0}, Ljoa/zipper/editor/Main;->j()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception v0

    .line 4
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_16
    :goto_16
    return-void
.end method

.method private c()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public synthetic a()Ljava/lang/Boolean;
    .registers 2

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a([Ljava/lang/Void;)Ljava/lang/Void;

    const/4 v0, 0x1

    .line 53
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 5

    .line 1
    :try_start_0
    iget-object p1, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->f:Ljoa/zipper/editor/text/DynamicLayout;

    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    iget-object v1, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v2, v1}, Ljoa/zipper/editor/text/DynamicLayout;->a(Ljoa/zipper/editor/text/DynamicLayout;Ljava/lang/CharSequence;III)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_28
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_e} :catch_f

    goto :goto_2c

    :catch_f
    move-exception p1

    .line 2
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 3
    new-instance p1, Ljoa/zipper/editor/v/a$a;

    sget-object v0, Ljoa/zipper/editor/v/a$b;->a:Ljoa/zipper/editor/v/a$b;

    const v1, 0x7f0e0107

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljoa/zipper/editor/v/a$a;-><init>(Ljoa/zipper/editor/v/a$b;Ljava/lang/Object;)V

    invoke-static {p1}, Ljoa/zipper/editor/v/a;->a(Ljoa/zipper/editor/v/a$a;)V

    .line 4
    invoke-static {}, Lj/b/a/d/g;->a()V

    goto :goto_2c

    :catch_28
    move-exception p1

    .line 5
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_2c
    const/4 p1, 0x0

    return-object p1
.end method

.method public synthetic a(Ljava/lang/Boolean;)V
    .registers 2

    const/4 p1, 0x0

    .line 54
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a(Ljava/lang/Void;)V

    return-void
.end method

.method public synthetic a(Ljava/lang/Throwable;)V
    .registers 3

    .line 55
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 56
    invoke-static {}, Lj/b/a/d/b;->b()Lj/b/a/d/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lj/b/a/d/b;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    .line 57
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a(Ljava/lang/Void;)V

    return-void
.end method

.method protected a(Ljava/lang/Void;)V
    .registers 9

    .line 6
    sget-object p1, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    invoke-virtual {p1}, Ljoa/zipper/editor/AbcTextEditor;->c()Ljoa/zipper/editor/Main;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 7
    :try_start_9
    invoke-direct {p0}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->c()Z

    move-result v3
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_d3
    .catchall {:try_start_9 .. :try_end_d} :catchall_d1

    if-eqz v3, :cond_2e

    .line 8
    iget-boolean v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    if-nez v3, :cond_1c

    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->c:Ljoa/zipper/editor/u/a;

    if-eqz v3, :cond_1c

    .line 9
    iget-object v4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->d:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-interface {v3, v4}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V

    :cond_1c
    if-eqz p1, :cond_29

    .line 10
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    if-eqz v3, :cond_26

    .line 11
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 12
    :cond_26
    :goto_26
    invoke-virtual {p1, v2}, Ljoa/zipper/editor/Main;->a(I)V

    .line 13
    :cond_29
    iput-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    .line 14
    iput-boolean v1, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    return-void

    :cond_2e
    if-eqz p1, :cond_b9

    .line 15
    :try_start_30
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_b9

    .line 16
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    instance-of v3, v3, Landroid/text/Spannable;

    if-eqz v3, :cond_b9

    .line 17
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->f:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-static {v3}, Ljoa/zipper/editor/text/DynamicLayout;->a(Ljoa/zipper/editor/text/DynamicLayout;)Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

    move-result-object v3

    if-nez v3, :cond_50

    .line 18
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->f:Ljoa/zipper/editor/text/DynamicLayout;

    new-instance v4, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

    iget-object v5, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->f:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-direct {v4, v5}, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;-><init>(Ljoa/zipper/editor/text/DynamicLayout;)V

    invoke-static {v3, v4}, Ljoa/zipper/editor/text/DynamicLayout;->a(Ljoa/zipper/editor/text/DynamicLayout;Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;)Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

    .line 19
    :cond_50
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    check-cast v3, Landroid/text/Spannable;

    .line 20
    invoke-interface {v3}, Landroid/text/Spannable;->length()I

    move-result v4

    const-class v5, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

    invoke-interface {v3, v2, v4, v5}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

    const/4 v5, 0x0

    .line 21
    :goto_61
    array-length v6, v4

    if-ge v5, v6, :cond_6c

    .line 22
    aget-object v6, v4, v5

    invoke-interface {v3, v6}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_61

    .line 23
    :cond_6c
    iget-object v4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->f:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-static {v4}, Ljoa/zipper/editor/text/DynamicLayout;->a(Ljoa/zipper/editor/text/DynamicLayout;)Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

    move-result-object v4

    iget-object v5, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const v6, 0x800012

    invoke-interface {v3, v4, v2, v5, v6}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 24
    invoke-direct {p0}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->c()Z

    move-result v3
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_82} :catch_d3
    .catchall {:try_start_30 .. :try_end_82} :catchall_d1

    if-eqz v3, :cond_9c

    .line 25
    iget-boolean v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    if-nez v3, :cond_91

    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->c:Ljoa/zipper/editor/u/a;

    if-eqz v3, :cond_91

    .line 26
    iget-object v4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->d:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-interface {v3, v4}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V

    :cond_91
    if-eqz p1, :cond_29

    .line 27
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    if-eqz v3, :cond_26

    .line 28
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v2

    goto :goto_26

    .line 29
    :cond_9c
    :try_start_9c
    invoke-direct {p0}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b()V

    .line 30
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    if-eqz v3, :cond_b9

    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_b9

    .line 31
    invoke-virtual {p1}, Ljoa/zipper/editor/Main;->h()Ljoa/zipper/editor/text/EditText;

    move-result-object v3

    new-instance v4, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask$1;

    invoke-direct {v4, p0, p1}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask$1;-><init>(Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;Ljoa/zipper/editor/Main;)V

    const-wide/16 v5, 0xa

    invoke-virtual {v3, v4, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_b9
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_b9} :catch_d3
    .catchall {:try_start_9c .. :try_end_b9} :catchall_d1

    .line 32
    :cond_b9
    iget-boolean v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    if-nez v3, :cond_c6

    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->c:Ljoa/zipper/editor/u/a;

    if-eqz v3, :cond_c6

    .line 33
    iget-object v4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->d:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-interface {v3, v4}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V

    :cond_c6
    if-eqz p1, :cond_f1

    .line 34
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    if-eqz v3, :cond_ee

    .line 35
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v2

    goto :goto_ee

    :catchall_d1
    move-exception v3

    goto :goto_f6

    :catch_d3
    move-exception v3

    .line 36
    :try_start_d4
    invoke-static {v3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V
    :try_end_d7
    .catchall {:try_start_d4 .. :try_end_d7} :catchall_d1

    .line 37
    iget-boolean v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    if-nez v3, :cond_e4

    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->c:Ljoa/zipper/editor/u/a;

    if-eqz v3, :cond_e4

    .line 38
    iget-object v4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->d:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-interface {v3, v4}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V

    :cond_e4
    if-eqz p1, :cond_f1

    .line 39
    iget-object v3, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    if-eqz v3, :cond_ee

    .line 40
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 41
    :cond_ee
    :goto_ee
    invoke-virtual {p1, v2}, Ljoa/zipper/editor/Main;->a(I)V

    .line 42
    :cond_f1
    iput-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    .line 43
    iput-boolean v1, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    return-void

    .line 44
    :goto_f6
    iget-boolean v4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    if-nez v4, :cond_103

    iget-object v4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->c:Ljoa/zipper/editor/u/a;

    if-eqz v4, :cond_103

    .line 45
    iget-object v5, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->d:Ljoa/zipper/editor/text/DynamicLayout;

    invoke-interface {v4, v5}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V

    :cond_103
    if-eqz p1, :cond_110

    .line 46
    iget-object v4, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    if-eqz v4, :cond_10d

    .line 47
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 48
    :cond_10d
    invoke-virtual {p1, v2}, Ljoa/zipper/editor/Main;->a(I)V

    .line 49
    :cond_110
    iput-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->b:Ljava/lang/CharSequence;

    .line 50
    iput-boolean v1, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    .line 51
    goto :goto_116

    :goto_115
    throw v3

    :goto_116
    goto :goto_115
.end method

.method public startTask()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->e:Le/a/j/b;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0}, Le/a/j/b;->c()V

    .line 3
    :cond_7
    new-instance v0, Ljoa/zipper/editor/text/c;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/c;-><init>(Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;)V

    invoke-static {v0}, Le/a/f;->a(Ljava/util/concurrent/Callable;)Le/a/f;

    move-result-object v0

    .line 4
    invoke-static {}, Le/a/o/a;->a()Le/a/e;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/a/f;->b(Le/a/e;)Le/a/f;

    move-result-object v0

    .line 5
    invoke-static {}, Le/a/i/b/a;->a()Le/a/e;

    move-result-object v1

    invoke-virtual {v0, v1}, Le/a/f;->a(Le/a/e;)Le/a/f;

    move-result-object v0

    new-instance v1, Ljoa/zipper/editor/text/a;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/text/a;-><init>(Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;)V

    new-instance v2, Ljoa/zipper/editor/text/b;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/text/b;-><init>(Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;)V

    .line 6
    invoke-virtual {v0, v1, v2}, Le/a/f;->a(Le/a/l/c;Le/a/l/c;)Le/a/j/b;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->e:Le/a/j/b;

    return-void
.end method

.method public stopTask()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    if-nez v0, :cond_7

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a:Z

    .line 3
    :cond_7
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->e:Le/a/j/b;

    if-eqz v0, :cond_e

    .line 4
    invoke-interface {v0}, Le/a/j/b;->c()V

    :cond_e
    return-void
.end method
