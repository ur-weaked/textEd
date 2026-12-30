.class Ljoa/zipper/editor/Main$x;
.super Lj/b/a/a/d/a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->v()V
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$x;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Lj/b/a/a/d/a;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/Main$x;->a([Ljava/lang/String;)V

    return-void
.end method

.method public a([Ljava/lang/String;)V
    .registers 11

    if-eqz p1, :cond_55

    .line 2
    array-length v0, p1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_7

    goto :goto_55

    .line 3
    :cond_7
    :try_start_7
    new-instance v0, Ljava/io/File;

    const/4 v2, 0x0

    aget-object v3, p1, v2

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4
    iget-object v3, p0, Ljoa/zipper/editor/Main$x;->a:Ljoa/zipper/editor/Main;

    invoke-static {v3, v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/io/File;)Ljava/io/File;

    const/4 v3, 0x1

    .line 5
    aget-object v4, p1, v3

    .line 6
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_55

    .line 7
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_55

    .line 8
    iget-object v5, p0, Ljoa/zipper/editor/Main$x;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 9
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 10
    invoke-static {v5, v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/Main$x;->a:Ljoa/zipper/editor/Main;

    new-instance v5, Ljoa/zipper/editor/n;

    iget-object v6, p0, Ljoa/zipper/editor/Main$x;->a:Ljoa/zipper/editor/Main;

    iget-object v7, p0, Ljoa/zipper/editor/Main$x;->a:Ljoa/zipper/editor/Main;

    const/4 v8, -0x1

    invoke-direct {v5, v6, v7, v8}, Ljoa/zipper/editor/n;-><init>(Landroidx/appcompat/app/AppCompatActivity;Ljoa/zipper/editor/n$a;I)V

    invoke-static {v0, v5}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljoa/zipper/editor/n;)Ljoa/zipper/editor/n;

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/Main$x;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->m(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/n;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/String;

    aget-object p1, p1, v2

    aput-object p1, v1, v2

    aput-object v4, v1, v3

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/n;->c([Ljava/lang/String;)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_50} :catch_51

    goto :goto_55

    :catch_51
    move-exception p1

    .line 13
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_55
    :goto_55
    return-void
.end method
