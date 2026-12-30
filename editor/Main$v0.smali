.class Ljoa/zipper/editor/Main$v0;
.super Ljoa/zipper/editor/Main$w1;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main$w1;-><init>(Ljoa/zipper/editor/Main;)V

    return-void
.end method

.method private a(I)V
    .registers 4

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/l$b;

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    iget v1, p1, Ljoa/zipper/editor/l$b;->a:I

    iget p1, p1, Ljoa/zipper/editor/l$b;->b:I

    invoke-virtual {v0, v1, p1}, Ljoa/zipper/editor/text/EditText;->setSelection(II)V

    .line 23
    iget-object p1, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 2
    new-instance v1, Ljoa/zipper/editor/l$b;

    invoke-direct {v1}, Ljoa/zipper/editor/l$b;-><init>()V

    .line 3
    iput v0, v1, Ljoa/zipper/editor/l$b;->a:I

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v2, Ljoa/zipper/editor/Main$v0$a;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/Main$v0$a;-><init>(Ljoa/zipper/editor/Main$v0;)V

    invoke-static {v0, v1, v2}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result v0

    if-ltz v0, :cond_44

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->F(Ljoa/zipper/editor/Main;)Z

    move-result v1

    if-eqz v1, :cond_3c

    add-int/lit8 v0, v0, 0x1

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_65

    .line 7
    invoke-direct {p0, v0}, Ljoa/zipper/editor/Main$v0;->a(I)V

    goto :goto_65

    :cond_3c
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_65

    .line 8
    invoke-direct {p0, v0}, Ljoa/zipper/editor/Main$v0;->a(I)V

    goto :goto_65

    :cond_44
    rsub-int/lit8 v0, v0, -0x1

    .line 9
    iget-object v1, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->F(Ljoa/zipper/editor/Main;)Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 10
    iget-object v1, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_65

    .line 11
    invoke-direct {p0, v0}, Ljoa/zipper/editor/Main$v0;->a(I)V

    goto :goto_65

    :cond_5e
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_65

    .line 12
    invoke-direct {p0, v0}, Ljoa/zipper/editor/Main$v0;->a(I)V

    :cond_65
    :goto_65
    return-void
.end method

.method public a(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

.method public a(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/l$b;",
            ">;)V"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0, p1}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 14
    invoke-virtual {p0}, Ljoa/zipper/editor/Main$v0;->a()V

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->P(Ljoa/zipper/editor/Main;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_27

    .line 16
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->R(Ljoa/zipper/editor/Main;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->c(Ljoa/zipper/editor/Main;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 18
    :cond_27
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4e

    .line 19
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    const v2, 0x7f0e0115

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v1, v3

    invoke-virtual {v0, v2, v1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 20
    iget-object v0, p0, Ljoa/zipper/editor/Main$v0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_4e
    return-void
.end method
