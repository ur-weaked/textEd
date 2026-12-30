.class public Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;
.super Landroid/app/Dialog;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/widget/ImageView;

.field private c:Landroid/widget/TextView;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/TextView;

.field private g:Lorg/test/flashtest/mediafiles/fullsearch/control/ThousandCommaEditText;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Landroid/graphics/drawable/Drawable;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Z

.field private o:Z

.field private p:Z

.field private q:Landroid/content/DialogInterface$OnCancelListener;

.field private r:Landroid/content/DialogInterface$OnClickListener;

.field private s:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const v0, 0x7f0f0151

    .line 1
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->a:Landroid/content/Context;

    const-string v0, ""

    .line 3
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->h:Ljava/lang/String;

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->i:Ljava/lang/String;

    .line 5
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->j:Ljava/lang/String;

    const/4 v1, 0x0

    .line 6
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->q:Landroid/content/DialogInterface$OnCancelListener;

    const v1, 0x104000a

    .line 7
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->l:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->m:Ljava/lang/String;

    const/4 p1, 0x1

    .line 9
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->n:Z

    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->o:Z

    .line 11
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->p:Z

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;)Landroid/widget/TextView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->e:Landroid/widget/TextView;

    return-object p0
.end method

.method private b()V
    .registers 3

    const v0, 0x7f0c004a

    .line 1
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    const v0, 0x7f0900f5

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->c:Landroid/widget/TextView;

    const v0, 0x7f0900f2

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->d:Landroid/widget/TextView;

    const v0, 0x7f0900f0

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->e:Landroid/widget/TextView;

    const v0, 0x7f0900ef

    .line 5
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lorg/test/flashtest/mediafiles/fullsearch/control/ThousandCommaEditText;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->g:Lorg/test/flashtest/mediafiles/fullsearch/control/ThousandCommaEditText;

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->b:Landroid/widget/ImageView;

    if-eqz v0, :cond_3b

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->k:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 8
    :cond_3b
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->c:Landroid/widget/TextView;

    if-eqz v0, :cond_44

    .line 9
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    :cond_44
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->d:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->o:Z

    if-eqz v0, :cond_55

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->d:Landroid/widget/TextView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 13
    :cond_55
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->e:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->g:Lorg/test/flashtest/mediafiles/fullsearch/control/ThousandCommaEditText;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 15
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->n:Z

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->setCancelable(Z)V

    .line 16
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->n:Z

    if-eqz v0, :cond_6f

    .line 17
    invoke-virtual {p0, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 18
    :cond_6f
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->e:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900f3

    .line 19
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->f:Landroid/widget/TextView;

    .line 20
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->f:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 22
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->p:Z

    if-eqz v0, :cond_97

    .line 23
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->g:Lorg/test/flashtest/mediafiles/fullsearch/control/ThousandCommaEditText;

    new-instance v1, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog$a;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog$a;-><init>(Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    :cond_97
    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->g:Lorg/test/flashtest/mediafiles/fullsearch/control/ThousandCommaEditText;

    invoke-virtual {v0}, Lorg/test/flashtest/mediafiles/fullsearch/control/ThousandCommaEditText;->getIntValue()I

    move-result v0

    return v0
.end method

.method public a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;
    .registers 2

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->j:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;
    .registers 3

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->m:Ljava/lang/String;

    .line 3
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->s:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Z)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;
    .registers 2

    .line 5
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->n:Z

    return-object p0
.end method

.method public b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;
    .registers 2

    .line 26
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->i:Ljava/lang/String;

    return-object p0
.end method

.method public b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;
    .registers 3

    .line 24
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->l:Ljava/lang/String;

    .line 25
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->r:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public c(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->h:Ljava/lang/String;

    return-object p0
.end method

.method public dismiss()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->d:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->i:Ljava/lang/String;

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->q:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v0, :cond_a

    .line 3
    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_a
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->e:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_17

    .line 2
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->i:Ljava/lang/String;

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->r:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_13

    const/4 v0, -0x1

    .line 4
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->dismiss()V

    goto :goto_2c

    .line 6
    :cond_13
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->dismiss()V

    goto :goto_2c

    .line 7
    :cond_17
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->f:Landroid/widget/TextView;

    if-ne v0, p1, :cond_2c

    .line 8
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->i:Ljava/lang/String;

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->s:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_29

    const/4 v0, -0x2

    .line 10
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 11
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->dismiss()V

    goto :goto_2c

    .line 12
    :cond_29
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->dismiss()V

    :cond_2c
    :goto_2c
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->b()V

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
    invoke-super {p0, p1}, Landroid/app/Dialog;->setTitle(I)V

    return-void
.end method
