.class Ljoa/zipper/editor/Main$y;
.super Lj/b/a/a/d/a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->x()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lj/b/a/a/d/a<",
        "[",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Lj/b/a/a/d/a;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/Main$y;->a([Ljava/lang/String;)V

    return-void
.end method

.method public a([Ljava/lang/String;)V
    .registers 8

    if-eqz p1, :cond_8c

    .line 2
    array-length v0, p1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_8

    goto/16 :goto_8c

    .line 3
    :cond_8
    :try_start_8
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    aget-object v2, p1, v1

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_36

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    iget-object v2, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    const v4, 0x7f0e00f3

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v1

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 6
    :cond_36
    iget-object v1, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1, v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/io/File;)Ljava/io/File;

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    .line 8
    iget-object v2, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v2

    iget v2, v2, Ljoa/zipper/editor/q/d;->c:I

    .line 9
    iget-object v4, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;

    .line 10
    iget-object v4, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    invoke-static {v4}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v4

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v0

    iput-boolean v3, v0, Ljoa/zipper/editor/q/d;->e:Z

    .line 12
    aget-object v0, p1, v3

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_76

    .line 13
    aget-object v1, p1, v3
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_76} :catch_88

    :cond_76
    const/4 v0, 0x2

    .line 14
    :try_start_77
    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_77 .. :try_end_7d} :catch_7e

    goto :goto_82

    :catch_7e
    move-exception p1

    .line 15
    :try_start_7f
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 16
    :goto_82
    iget-object p1, p0, Ljoa/zipper/editor/Main$y;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, v1, v2}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/lang/String;I)V
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_87} :catch_88

    goto :goto_8c

    :catch_88
    move-exception p1

    .line 17
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_8c
    :goto_8c
    return-void
.end method
