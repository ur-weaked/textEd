.class public Ljoa/zipper/editor/control/SkinAlertDialog;
.super Landroid/app/AlertDialog;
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

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Landroid/graphics/drawable/Drawable;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Z

.field private m:Z

.field private n:Landroid/content/DialogInterface$OnCancelListener;

.field private o:Landroid/content/DialogInterface$OnClickListener;

.field private p:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const v0, 0x7f0f0151

    .line 1
    invoke-direct {p0, p1, v0}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;I)V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->a:Landroid/content/Context;

    const-string v0, ""

    .line 3
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->g:Ljava/lang/String;

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->h:Ljava/lang/String;

    const/4 v1, 0x0

    .line 5
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->n:Landroid/content/DialogInterface$OnCancelListener;

    const v1, 0x104000a

    .line 6
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->j:Ljava/lang/String;

    .line 7
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->k:Ljava/lang/String;

    const/4 p1, 0x1

    .line 8
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->l:Z

    const/4 p1, 0x0

    .line 9
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->m:Z

    return-void
.end method

.method private a()V
    .registers 3

    const v0, 0x7f0900f5

    .line 1
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->c:Landroid/widget/TextView;

    const v0, 0x7f0900f2

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->d:Landroid/widget/TextView;

    const v0, 0x7f0900f0

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->e:Landroid/widget/TextView;

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->b:Landroid/widget/ImageView;

    if-eqz v0, :cond_2a

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->i:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6
    :cond_2a
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->c:Landroid/widget/TextView;

    if-eqz v0, :cond_33

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    :cond_33
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->d:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 9
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->m:Z

    if-eqz v0, :cond_44

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->d:Landroid/widget/TextView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 11
    :cond_44
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->e:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->l:Z

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/control/SkinAlertDialog;->setCancelable(Z)V

    .line 13
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->l:Z

    if-eqz v0, :cond_57

    .line 14
    invoke-virtual {p0, p0}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 15
    :cond_57
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->e:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private b()V
    .registers 2

    const v0, 0x7f0c004b

    .line 1
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setContentView(I)V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/control/SkinAlertDialog;->a()V

    return-void
.end method

.method private c()V
    .registers 3

    const v0, 0x7f0c004c

    .line 1
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setContentView(I)V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/control/SkinAlertDialog;->a()V

    const v0, 0x7f0900f3

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->f:Landroid/widget/TextView;

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->f:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertDialog;
    .registers 2

    .line 18
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->h:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertDialog;
    .registers 3

    .line 16
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->k:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->p:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Z)Ljoa/zipper/editor/control/SkinAlertDialog;
    .registers 2

    .line 19
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->l:Z

    return-object p0
.end method

.method public b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertDialog;
    .registers 2

    .line 5
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->g:Ljava/lang/String;

    return-object p0
.end method

.method public b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertDialog;
    .registers 3

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->j:Ljava/lang/String;

    .line 4
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->o:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public dismiss()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->d:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->h:Ljava/lang/String;

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->n:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v0, :cond_a

    .line 3
    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_a
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->e:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_17

    .line 2
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->h:Ljava/lang/String;

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->o:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_13

    const/4 v0, -0x1

    .line 4
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinAlertDialog;->dismiss()V

    goto :goto_2c

    .line 6
    :cond_13
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinAlertDialog;->dismiss()V

    goto :goto_2c

    .line 7
    :cond_17
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->f:Landroid/widget/TextView;

    if-ne v0, p1, :cond_2c

    .line 8
    iput-object v1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->h:Ljava/lang/String;

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->p:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_29

    const/4 v0, -0x2

    .line 10
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 11
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinAlertDialog;->dismiss()V

    goto :goto_2c

    .line 12
    :cond_29
    invoke-virtual {p0}, Ljoa/zipper/editor/control/SkinAlertDialog;->dismiss()V

    :cond_2c
    :goto_2c
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->j:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_17

    iget-object p1, p0, Ljoa/zipper/editor/control/SkinAlertDialog;->k:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_17

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/control/SkinAlertDialog;->c()V

    goto :goto_1a

    .line 4
    :cond_17
    invoke-direct {p0}, Ljoa/zipper/editor/control/SkinAlertDialog;->b()V

    :goto_1a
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
