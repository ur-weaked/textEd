.class Ljoa/zipper/editor/Main$t0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/u/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljoa/zipper/editor/u/a<",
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/Main$t0;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 8

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 3
    :cond_9
    iget-object v0, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v1

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    .line 5
    new-instance v2, Ljoa/zipper/editor/l$b;

    invoke-direct {v2}, Ljoa/zipper/editor/l$b;-><init>()V

    .line 6
    iput v0, v2, Ljoa/zipper/editor/l$b;->a:I

    .line 7
    iget-object v3, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v3}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object v3

    new-instance v4, Ljoa/zipper/editor/Main$t0$a;

    invoke-direct {v4, p0}, Ljoa/zipper/editor/Main$t0$a;-><init>(Ljoa/zipper/editor/Main$t0;)V

    invoke-static {v3, v2, v4}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result v2

    if-ltz v2, :cond_9e

    .line 8
    iget-object v3, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v3}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljoa/zipper/editor/l$b;

    if-eqz v3, :cond_9e

    .line 9
    iget v4, v3, Ljoa/zipper/editor/l$b;->a:I

    if-ne v4, v0, :cond_9e

    iget v0, v3, Ljoa/zipper/editor/l$b;->b:I

    if-ne v0, v1, :cond_9e

    .line 10
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, v3, Ljoa/zipper/editor/l$b;->b:I

    iget v4, v3, Ljoa/zipper/editor/l$b;->a:I

    sub-int/2addr v1, v4

    sub-int/2addr v0, v1

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v1

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getEditableText()Landroid/text/Editable;

    move-result-object v1

    iget v4, v3, Ljoa/zipper/editor/l$b;->a:I

    iget v5, v3, Ljoa/zipper/editor/l$b;->b:I

    invoke-interface {v1, v4, v5, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_9e

    .line 13
    iget-object p1, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 14
    :goto_77
    iget-object p1, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v2, p1, :cond_9e

    .line 15
    iget-object p1, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/l$b;

    if-eqz p1, :cond_9b

    .line 16
    iget v1, p1, Ljoa/zipper/editor/l$b;->a:I

    add-int/2addr v1, v0

    iput v1, p1, Ljoa/zipper/editor/l$b;->a:I

    .line 17
    iget v1, p1, Ljoa/zipper/editor/l$b;->b:I

    add-int/2addr v1, v0

    iput v1, p1, Ljoa/zipper/editor/l$b;->b:I

    :cond_9b
    add-int/lit8 v2, v2, 0x1

    goto :goto_77

    .line 18
    :cond_9e
    iget-object p1, p0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    new-instance v0, Ljoa/zipper/editor/Main$t0$b;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$t0$b;-><init>(Ljoa/zipper/editor/Main$t0;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
