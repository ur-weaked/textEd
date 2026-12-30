.class Ljoa/zipper/editor/Main$d0$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/u/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$d0;->onClick(Landroid/content/DialogInterface;I)V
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
.field final synthetic a:Ljava/lang/CharSequence;

.field final synthetic b:Ljoa/zipper/editor/Main$d0;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$d0;Ljava/lang/CharSequence;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$d0$c;->b:Ljoa/zipper/editor/Main$d0;

    iput-object p2, p0, Ljoa/zipper/editor/Main$d0$c;->a:Ljava/lang/CharSequence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/Main$d0$c;->a([Ljava/lang/String;)V

    return-void
.end method

.method public a([Ljava/lang/String;)V
    .registers 7

    if-eqz p1, :cond_2f

    .line 2
    array-length v0, p1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_7

    goto :goto_2f

    :cond_7
    const/4 v0, 0x0

    .line 3
    aget-object p1, p1, v0

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/Main$d0$c;->b:Ljoa/zipper/editor/Main$d0;

    iget-object v2, v2, Ljoa/zipper/editor/Main$d0;->b:Ljoa/zipper/editor/Main;

    new-instance v3, Ljoa/zipper/editor/n;

    const/4 v4, -0x1

    invoke-direct {v3, v2, v2, v4}, Ljoa/zipper/editor/n;-><init>(Landroidx/appcompat/app/AppCompatActivity;Ljoa/zipper/editor/n$a;I)V

    invoke-static {v2, v3}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljoa/zipper/editor/n;)Ljoa/zipper/editor/n;

    .line 5
    iget-object v2, p0, Ljoa/zipper/editor/Main$d0$c;->b:Ljoa/zipper/editor/Main$d0;

    iget-object v2, v2, Ljoa/zipper/editor/Main$d0;->b:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->m(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/n;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    iget-object v4, p0, Ljoa/zipper/editor/Main$d0$c;->a:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    aput-object p1, v3, v1

    invoke-virtual {v2, v3}, Ljoa/zipper/editor/n;->c([Ljava/lang/String;)V

    :cond_2f
    :goto_2f
    return-void
.end method
