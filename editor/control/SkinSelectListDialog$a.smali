.class Ljoa/zipper/editor/control/SkinSelectListDialog$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/SkinSelectListDialog;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/SkinSelectListDialog;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/SkinSelectListDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog$a;->a:Ljoa/zipper/editor/control/SkinSelectListDialog;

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
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog$a;->a:Ljoa/zipper/editor/control/SkinSelectListDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/SkinSelectListDialog;->a(Ljoa/zipper/editor/control/SkinSelectListDialog;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object p1

    if-eqz p1, :cond_14

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog$a;->a:Ljoa/zipper/editor/control/SkinSelectListDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/SkinSelectListDialog;->a(Ljoa/zipper/editor/control/SkinSelectListDialog;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object p1

    iget-object p2, p0, Ljoa/zipper/editor/control/SkinSelectListDialog$a;->a:Ljoa/zipper/editor/control/SkinSelectListDialog;

    invoke-interface {p1, p2, p3}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_19

    .line 3
    :cond_14
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog$a;->a:Ljoa/zipper/editor/control/SkinSelectListDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    :goto_19
    return-void
.end method
