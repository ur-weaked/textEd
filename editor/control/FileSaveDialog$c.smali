.class Ljoa/zipper/editor/control/FileSaveDialog$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/FileSaveDialog;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/FileSaveDialog;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/FileSaveDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$c;->a:Ljoa/zipper/editor/control/FileSaveDialog;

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

    if-le p3, p1, :cond_23

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$c;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileSaveDialog;->t(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/FileSaveDialog$h;

    move-result-object p1

    .line 2
    invoke-virtual {p1, p3}, Ljoa/zipper/editor/control/FileSaveDialog$h;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj/b/a/a/b;

    if-eqz p1, :cond_23

    .line 3
    iget-object p2, p1, Lj/b/a/a/b;->b:Ljava/io/File;

    .line 4
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_23

    .line 5
    iget p1, p1, Lj/b/a/a/b;->h:I

    const/4 p3, 0x2

    if-ne p1, p3, :cond_23

    .line 6
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$c;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p1, p2}, Ljoa/zipper/editor/control/FileSaveDialog;->c(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/io/File;)V

    :cond_23
    return-void
.end method
