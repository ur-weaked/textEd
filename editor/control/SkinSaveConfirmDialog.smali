.class public Ljoa/zipper/editor/control/SkinSaveConfirmDialog;
.super Landroidx/appcompat/app/AppCompatDialog;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/TextView;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/Spinner;

.field private g:Landroid/widget/Spinner;

.field private h:Landroid/view/ViewGroup;

.field private i:Landroid/widget/CheckedTextView;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:I

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Z

.field private q:Z

.field private r:Z

.field private s:[Ljava/lang/String;

.field private t:[Ljava/lang/String;

.field private u:Landroid/content/DialogInterface$OnCancelListener;

.field private v:Landroid/content/DialogInterface$OnClickListener;

.field private w:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const v0, 0x7f0f0151

    .line 1
    invoke-direct {p0, p1, v0}, Landroidx/appcompat/app/AppCompatDialog;-><init>(Landroid/content/Context;I)V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a:Landroid/content/Context;

    const-string v0, ""

    .line 3
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->j:Ljava/lang/String;

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->k:Ljava/lang/String;

    const/4 v1, 0x0

    .line 5
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->u:Landroid/content/DialogInterface$OnCancelListener;

    const v1, 0x104000a

    .line 6
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->n:Ljava/lang/String;

    .line 7
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->o:Ljava/lang/String;

    const/4 p1, 0x1

    .line 8
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->p:Z

    const/4 p1, 0x0

    .line 9
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->q:Z

    .line 10
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->l:Ljava/lang/String;

    .line 11
    iput p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->m:I

    .line 12
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->r:Z

    return-void
.end method

.method private a(Landroid/widget/Spinner;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 8
    :goto_1
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->s:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_15

    .line 9
    aget-object v1, v1, v0

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 10
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_15

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    :goto_15
    return-void
.end method

.method private b(Z)V
    .registers 3

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->i:Landroid/widget/CheckedTextView;

    invoke-virtual {v0, p1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    return-void
.end method

.method private d()V
    .registers 5

    const v0, 0x7f0c004f

    .line 1
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->setContentView(I)V

    const v0, 0x7f0900f5

    .line 2
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->b:Landroid/widget/TextView;

    const v0, 0x7f0900f2

    .line 3
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->c:Landroid/widget/TextView;

    const v0, 0x7f0900f0

    .line 4
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->d:Landroid/widget/TextView;

    const v0, 0x7f0900f3

    .line 5
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->e:Landroid/widget/TextView;

    const v0, 0x7f09003f

    .line 6
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v0, 0x7f09003e

    .line 7
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->f:Landroid/widget/Spinner;

    const v0, 0x7f0900a8

    .line 8
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v0, 0x7f0900a7

    .line 9
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->g:Landroid/widget/Spinner;

    const v0, 0x7f09009c

    .line 10
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->h:Landroid/view/ViewGroup;

    const v0, 0x7f09009a

    .line 11
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckedTextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->i:Landroid/widget/CheckedTextView;

    const v0, 0x7f09009b

    .line 12
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f030000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->s:[Ljava/lang/String;

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->t:[Ljava/lang/String;

    .line 15
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a:Landroid/content/Context;

    iget-object v2, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->f:Landroid/widget/Spinner;

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Ljoa/zipper/editor/v/g;->a(Landroid/content/Context;Landroid/widget/Spinner;[Ljava/lang/String;Z)V

    .line 16
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->l:Ljava/lang/String;

    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ad

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->f:Landroid/widget/Spinner;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->l:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 18
    :cond_ad
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->b:Landroid/widget/TextView;

    if-eqz v0, :cond_b6

    .line 19
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 20
    :cond_b6
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->c:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->q:Z

    if-eqz v0, :cond_c7

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->c:Landroid/widget/TextView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 23
    :cond_c7
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->d:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->n:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 24
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->e:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->o:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 25
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->g:Landroid/widget/Spinner;

    iget v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->m:I

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 26
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->p:Z

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->setCancelable(Z)V

    .line 27
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->d:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->e:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 29
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->h:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 30
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->p:Z

    if-eqz v0, :cond_f7

    .line 31
    invoke-virtual {p0, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :cond_f7
    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 3

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->f:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_14

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->s:[Ljava/lang/String;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->f:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    aget-object v0, v0, v1

    goto :goto_16

    :cond_14
    const-string v0, "UTF-8"

    :goto_16
    return-object v0
.end method

.method public a(I)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;
    .registers 2

    .line 6
    iput p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->m:I

    return-object p0
.end method

.method public a(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->o:Ljava/lang/String;

    .line 2
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->w:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->l:Ljava/lang/String;

    return-object p0
.end method

.method public a(Z)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;
    .registers 2

    .line 7
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->p:Z

    return-object p0
.end method

.method public b()I
    .registers 2

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->g:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    iput v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->m:I

    return v0
.end method

.method public b(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->n:Ljava/lang/String;

    .line 2
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->v:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->k:Ljava/lang/String;

    return-object p0
.end method

.method public c(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->j:Ljava/lang/String;

    return-object p0
.end method

.method public c()Z
    .registers 2

    .line 2
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->r:Z

    return v0
.end method

.method public dismiss()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->c:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->k:Ljava/lang/String;

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->u:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v0, :cond_a

    .line 3
    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_a
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->d:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_17

    .line 2
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->k:Ljava/lang/String;

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->v:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_13

    const/4 v0, -0x1

    .line 4
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->dismiss()V

    goto :goto_3a

    .line 6
    :cond_13
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->dismiss()V

    goto :goto_3a

    .line 7
    :cond_17
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->e:Landroid/widget/TextView;

    if-ne v0, p1, :cond_2d

    .line 8
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->k:Ljava/lang/String;

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->w:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_29

    const/4 v0, -0x2

    .line 10
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 11
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->dismiss()V

    goto :goto_3a

    .line 12
    :cond_29
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->dismiss()V

    goto :goto_3a

    .line 13
    :cond_2d
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->h:Landroid/view/ViewGroup;

    if-ne v0, p1, :cond_3a

    .line 14
    iget-boolean p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->r:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->r:Z

    .line 15
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->b(Z)V

    :cond_3a
    :goto_3a
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->d()V

    return-void
.end method

.method public setCancelable(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->setCancelable(Z)V

    return-void
.end method

.method public setTitle(I)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialog;->setTitle(I)V

    return-void
.end method
