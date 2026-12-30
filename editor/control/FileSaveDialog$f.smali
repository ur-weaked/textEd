.class Ljoa/zipper/editor/control/FileSaveDialog$f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/FileSaveDialog;->b()V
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
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$f;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$f;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileSaveDialog;->D(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/widget/Spinner;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Spinner;->getTag()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_81

    .line 2
    instance-of p2, p1, Ljava/lang/Integer;

    if-eqz p2, :cond_81

    .line 3
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, p3, :cond_19

    return-void

    .line 4
    :cond_19
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$f;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileSaveDialog;->c(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/ShortCutAdapter;

    move-result-object p1

    .line 5
    invoke-virtual {p1, p3}, Ljoa/zipper/editor/control/ShortCutAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/f;

    if-eqz p1, :cond_81

    .line 6
    iget-object p2, p1, Ljoa/zipper/editor/q/f;->d:Ljoa/zipper/editor/q/f$a;

    sget-object p3, Ljoa/zipper/editor/q/f$a;->d:Ljoa/zipper/editor/q/f$a;

    if-eq p2, p3, :cond_3d

    sget-object p3, Ljoa/zipper/editor/q/f$a;->a:Ljoa/zipper/editor/q/f$a;

    if-eq p2, p3, :cond_3d

    sget-object p3, Ljoa/zipper/editor/q/f$a;->b:Ljoa/zipper/editor/q/f$a;

    if-eq p2, p3, :cond_3d

    sget-object p3, Ljoa/zipper/editor/q/f$a;->c:Ljoa/zipper/editor/q/f$a;

    if-ne p2, p3, :cond_3a

    goto :goto_3d

    .line 7
    :cond_3a
    iget-object p2, p1, Ljoa/zipper/editor/q/f;->c:Ljava/io/File;

    goto :goto_69

    .line 8
    :cond_3d
    :goto_3d
    iget-object p2, p1, Ljoa/zipper/editor/q/f;->d:Ljoa/zipper/editor/q/f$a;

    sget-object p3, Ljoa/zipper/editor/q/f$a;->a:Ljoa/zipper/editor/q/f$a;

    const/4 p4, 0x0

    if-ne p2, p3, :cond_55

    .line 9
    iget-object p2, p0, Ljoa/zipper/editor/control/FileSaveDialog$f;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p2}, Ljoa/zipper/editor/control/FileSaveDialog;->d(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0e0114

    invoke-static {p2, p3, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    goto :goto_69

    .line 10
    :cond_55
    sget-object p3, Ljoa/zipper/editor/q/f$a;->b:Ljoa/zipper/editor/q/f$a;

    if-ne p2, p3, :cond_69

    .line 11
    iget-object p2, p0, Ljoa/zipper/editor/control/FileSaveDialog$f;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p2}, Ljoa/zipper/editor/control/FileSaveDialog;->d(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0e0113

    invoke-static {p2, p3, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 12
    :cond_69
    :goto_69
    iget-object p2, p0, Ljoa/zipper/editor/control/FileSaveDialog$f;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    new-instance p3, Ljava/io/File;

    const-string p4, "/"

    invoke-direct {p3, p4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p2, p3}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/io/File;)Ljava/io/File;

    .line 13
    iget-object p2, p0, Ljoa/zipper/editor/control/FileSaveDialog$f;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    new-instance p3, Ljava/io/File;

    iget-object p1, p1, Ljoa/zipper/editor/q/f;->b:Ljava/lang/String;

    invoke-direct {p3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p2, p3}, Ljoa/zipper/editor/control/FileSaveDialog;->c(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/io/File;)V

    :cond_81
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
