.class Ljoa/zipper/editor/control/FileOpenDialog$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/FileOpenDialog;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/FileOpenDialog;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$c;->a:Ljoa/zipper/editor/control/FileOpenDialog;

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

    const/4 p1, -0x1

    if-le p3, p1, :cond_16

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$c;->a:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->s(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$h;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljoa/zipper/editor/control/FileOpenDialog$h;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj/b/a/a/b;

    if-eqz p1, :cond_16

    .line 2
    iget-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$c;->a:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p2, p1}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Ljoa/zipper/editor/control/FileOpenDialog;Lj/b/a/a/b;)V

    :cond_16
    return-void
.end method
