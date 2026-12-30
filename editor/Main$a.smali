.class Ljoa/zipper/editor/Main$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->onCreate(Landroid/os/Bundle;)V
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$a;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$a;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->h(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$u1;

    move-result-object p1

    if-eqz p1, :cond_3d

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/Main$a;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/Main$a;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->h(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$u1;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljoa/zipper/editor/Main$u1;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_2e

    .line 4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_2e

    .line 5
    iget-object p2, p0, Ljoa/zipper/editor/Main$a;->a:Ljoa/zipper/editor/Main;

    invoke-static {p2}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljoa/zipper/editor/text/TextView;->pasteText(Ljava/lang/String;)V

    .line 6
    :cond_2e
    iget-object p1, p0, Ljoa/zipper/editor/Main$a;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->k(Ljoa/zipper/editor/Main;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object p1

    iget-object p2, p0, Ljoa/zipper/editor/Main$a;->a:Ljoa/zipper/editor/Main;

    invoke-static {p2}, Ljoa/zipper/editor/Main;->j(Ljoa/zipper/editor/Main;)Landroid/view/ViewGroup;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    :cond_3d
    return-void
.end method
