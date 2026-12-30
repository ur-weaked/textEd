.class Ljoa/zipper/editor/t/b$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/t/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Lj/b/a/a/d/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/t/b;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/t/b;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/String;

    const-string p2, ""

    const/4 v0, 0x0

    aput-object p2, p1, v0

    const/4 v1, 0x1

    aput-object p2, p1, v1

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-static {p2}, Ljoa/zipper/editor/t/b;->b(Ljoa/zipper/editor/t/b;)Ljava/util/HashMap;

    move-result-object p2

    if-eqz p2, :cond_47

    .line 2
    :try_start_13
    iget-object p2, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-static {p2}, Ljoa/zipper/editor/t/b;->c(Ljoa/zipper/editor/t/b;)Landroid/widget/Spinner;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    aput-object p2, p1, v0

    .line 3
    iget-object p2, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-static {p2}, Ljoa/zipper/editor/t/b;->b(Ljoa/zipper/editor/t/b;)Ljava/util/HashMap;

    move-result-object p2

    iget-object v0, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-static {v0}, Ljoa/zipper/editor/t/b;->c(Ljoa/zipper/editor/t/b;)Landroid/widget/Spinner;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    aput-object p2, p1, v1
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_39} :catch_3a

    goto :goto_3e

    :catch_3a
    move-exception p2

    .line 4
    invoke-static {p2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 5
    :goto_3e
    iget-object p2, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-static {p2}, Ljoa/zipper/editor/t/b;->b(Ljoa/zipper/editor/t/b;)Ljava/util/HashMap;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/HashMap;->clear()V

    :cond_47
    const/4 p2, 0x2

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-static {v0}, Ljoa/zipper/editor/t/b;->d(Ljoa/zipper/editor/t/b;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, p2

    .line 7
    iget-object p2, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-static {p2}, Ljoa/zipper/editor/t/b;->e(Ljoa/zipper/editor/t/b;)Lj/b/a/a/d/a;

    move-result-object p2

    invoke-virtual {p2, p1}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/t/b$b;->a:Ljoa/zipper/editor/t/b;

    invoke-static {p1}, Ljoa/zipper/editor/t/b;->f(Ljoa/zipper/editor/t/b;)V

    return-void
.end method
