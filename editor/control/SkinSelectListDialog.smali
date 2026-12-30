.class public Ljoa/zipper/editor/control/SkinSelectListDialog;
.super Landroid/app/AlertDialog;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/control/SkinSelectListDialog$b;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/TextView;

.field private d:Landroid/widget/ListView;

.field private e:Ljoa/zipper/editor/control/SkinSelectListDialog$b;

.field private f:Ljava/lang/String;

.field private g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/q/e;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/lang/String;

.field private i:Landroid/content/DialogInterface$OnClickListener;

.field private j:Z

.field private k:Landroid/content/DialogInterface$OnCancelListener;

.field private l:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const v0, 0x7f0f0151

    .line 1
    invoke-direct {p0, p1, v0}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;I)V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->a:Landroid/content/Context;

    const-string p1, ""

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->h:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/SkinSelectListDialog;)Landroid/content/DialogInterface$OnClickListener;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->i:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method private a()V
    .registers 5

    const v0, 0x7f0c0050

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setContentView(I)V

    const v0, 0x7f0900f5

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->b:Landroid/widget/TextView;

    const v0, 0x7f0900f0

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->c:Landroid/widget/TextView;

    const v0, 0x7f0900f1

    .line 5
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->d:Landroid/widget/ListView;

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->c:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->c:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->b:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 9
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->j:Z

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/control/SkinSelectListDialog;->setCancelable(Z)V

    .line 10
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->j:Z

    if-eqz v0, :cond_46

    .line 11
    invoke-virtual {p0, p0}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 12
    :cond_46
    new-instance v0, Ljoa/zipper/editor/control/SkinSelectListDialog$b;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->a:Landroid/content/Context;

    const v2, 0x7f0c0051

    iget-object v3, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->g:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1, v2, v3}, Ljoa/zipper/editor/control/SkinSelectListDialog$b;-><init>(Ljoa/zipper/editor/control/SkinSelectListDialog;Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->e:Ljoa/zipper/editor/control/SkinSelectListDialog$b;

    .line 13
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->d:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->d:Landroid/widget/ListView;

    new-instance v1, Ljoa/zipper/editor/control/SkinSelectListDialog$a;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/SkinSelectListDialog$a;-><init>(Ljoa/zipper/editor/control/SkinSelectListDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method


# virtual methods
.method public a(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSelectListDialog;
    .registers 4

    .line 19
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->h:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->l:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSelectListDialog;
    .registers 2

    .line 16
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->f:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/util/ArrayList;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSelectListDialog;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/q/e;",
            ">;",
            "Landroid/content/DialogInterface$OnClickListener;",
            ")",
            "Ljoa/zipper/editor/control/SkinSelectListDialog;"
        }
    .end annotation

    .line 17
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->g:Ljava/util/ArrayList;

    .line 18
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->i:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Z)Ljoa/zipper/editor/control/SkinSelectListDialog;
    .registers 2

    .line 15
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->j:Z

    return-object p0
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->k:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_7
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->c:Landroid/widget/TextView;

    if-ne v0, p1, :cond_13

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinSelectListDialog;->l:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_10

    const/4 v0, -0x2

    .line 3
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 4
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_13

    .line 5
    :cond_10
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_13
    :goto_13
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/control/SkinSelectListDialog;->a()V

    return-void
.end method

.method public setCancelable(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->setCancelable(Z)V

    return-void
.end method

.method public setTitle(I)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->setTitle(I)V

    return-void
.end method
