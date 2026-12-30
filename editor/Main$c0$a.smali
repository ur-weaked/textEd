.class Ljoa/zipper/editor/Main$c0$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/u/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$c0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljoa/zipper/editor/u/a<",
        "[",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main$c0;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$c0;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$c0$a;->a:Ljoa/zipper/editor/Main$c0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/Main$c0$a;->a([Ljava/lang/String;)V

    return-void
.end method

.method public a([Ljava/lang/String;)V
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_44

    .line 2
    array-length v1, p1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_8

    goto :goto_44

    :cond_8
    const/4 v1, 0x0

    .line 3
    aget-object p1, p1, v1

    .line 4
    iget-object v3, p0, Ljoa/zipper/editor/Main$c0$a;->a:Ljoa/zipper/editor/Main$c0;

    iget-object v3, v3, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    new-instance v4, Ljoa/zipper/editor/n;

    invoke-static {v3}, Ljoa/zipper/editor/Main;->n(Ljoa/zipper/editor/Main;)I

    move-result v5

    invoke-direct {v4, v3, v3, v5}, Ljoa/zipper/editor/n;-><init>(Landroidx/appcompat/app/AppCompatActivity;Ljoa/zipper/editor/n$a;I)V

    invoke-static {v3, v4}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljoa/zipper/editor/n;)Ljoa/zipper/editor/n;

    .line 5
    iget-object v3, p0, Ljoa/zipper/editor/Main$c0$a;->a:Ljoa/zipper/editor/Main$c0;

    iget-object v3, v3, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v3}, Ljoa/zipper/editor/Main;->m(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/n;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    iget-object v5, p0, Ljoa/zipper/editor/Main$c0$a;->a:Ljoa/zipper/editor/Main$c0;

    iget-object v5, v5, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v5}, Ljoa/zipper/editor/Main;->I(Ljoa/zipper/editor/Main;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    aput-object p1, v4, v2

    invoke-virtual {v3, v4}, Ljoa/zipper/editor/n;->c([Ljava/lang/String;)V

    .line 6
    iget-object p1, p0, Ljoa/zipper/editor/Main$c0$a;->a:Ljoa/zipper/editor/Main$c0;

    iget-object p1, p1, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, v0}, Ljoa/zipper/editor/Main;->c(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/Main$c0$a;->a:Ljoa/zipper/editor/Main$c0;

    iget-object p1, p1, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, v0}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;

    return-void

    .line 8
    :cond_44
    :goto_44
    iget-object p1, p0, Ljoa/zipper/editor/Main$c0$a;->a:Ljoa/zipper/editor/Main$c0;

    iget-object p1, p1, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, v0}, Ljoa/zipper/editor/Main;->c(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/Main$c0$a;->a:Ljoa/zipper/editor/Main$c0;

    iget-object p1, p1, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, v0}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
