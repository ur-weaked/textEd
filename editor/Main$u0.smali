.class Ljoa/zipper/editor/Main$u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/l$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field final synthetic b:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$u0;->b:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .registers 2

    .line 12
    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Ljoa/zipper/editor/Main$u0;->a:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/l$b;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$u0;->b:Ljoa/zipper/editor/Main;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$u0;->b:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 3
    :cond_f
    iget-object v0, p0, Ljoa/zipper/editor/Main$u0;->b:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/Main$u0;->a:Ljava/lang/String;

    .line 5
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x64

    if-le v2, v3, :cond_2d

    .line 6
    iget-object v2, p0, Ljoa/zipper/editor/Main$u0;->b:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljoa/zipper/editor/text/TextView;->enableUndo(Z)V

    .line 7
    :cond_2d
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_33
    if-ltz v2, :cond_45

    .line 8
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljoa/zipper/editor/l$b;

    .line 9
    iget v5, v4, Ljoa/zipper/editor/l$b;->a:I

    iget v4, v4, Ljoa/zipper/editor/l$b;->b:I

    invoke-interface {v0, v5, v4, v1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    add-int/lit8 v2, v2, -0x1

    goto :goto_33

    .line 10
    :cond_45
    iget-object p1, p0, Ljoa/zipper/editor/Main$u0;->b:Ljoa/zipper/editor/Main;

    invoke-virtual {p1}, Ljoa/zipper/editor/Main;->onChanged()V

    .line 11
    iget-object p1, p0, Ljoa/zipper/editor/Main$u0;->b:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljoa/zipper/editor/text/TextView;->enableUndo(Z)V

    return-void
.end method
