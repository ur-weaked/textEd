.class public Ljoa/zipper/editor/control/SkinSelectCancelDialog;
.super Landroid/app/AlertDialog;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/TextView;

.field private d:Ljava/lang/String;

.field private e:[Ljava/lang/CharSequence;

.field private f:Ljava/lang/String;

.field private g:Landroid/content/DialogInterface$OnClickListener;

.field private h:Z

.field private i:Landroid/content/DialogInterface$OnCancelListener;

.field private j:Landroid/content/DialogInterface$OnClickListener;

.field private k:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const v0, 0x7f0f0151

    .line 1
    invoke-direct {p0, p1, v0}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;I)V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->a:Landroid/content/Context;

    const-string p1, ""

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->f:Ljava/lang/String;

    return-void
.end method

.method private a(Landroid/widget/LinearLayout;ILjava/lang/CharSequence;I)I
    .registers 9

    .line 14
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0053

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 15
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v2, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->k:F

    const/high16 v3, 0x42200000    # 40.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 16
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const p1, 0x7f090158

    .line 17
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 18
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 p2, p2, 0xa

    .line 19
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setId(I)V

    const/4 p1, 0x1

    .line 20
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 21
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 22
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    return p2
.end method

.method private a()V
    .registers 6

    const v0, 0x7f0c0052

    .line 1
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setContentView(I)V

    const v0, 0x7f0900f5

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->b:Landroid/widget/TextView;

    const v0, 0x7f0900f0

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->c:Landroid/widget/TextView;

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->c:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->b:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0900ee

    .line 7
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 8
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getId()I

    move-result v1

    const/4 v2, 0x0

    .line 9
    :goto_3b
    iget-object v3, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->e:[Ljava/lang/CharSequence;

    array-length v4, v3

    if-ge v2, v4, :cond_49

    .line 10
    aget-object v3, v3, v2

    invoke-direct {p0, v0, v1, v3, v2}, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->a(Landroid/widget/LinearLayout;ILjava/lang/CharSequence;I)I

    move-result v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    .line 11
    :cond_49
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->h:Z

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->setCancelable(Z)V

    .line 12
    iget-boolean v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->h:Z

    if-eqz v0, :cond_55

    .line 13
    invoke-virtual {p0, p0}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :cond_55
    return-void
.end method


# virtual methods
.method public a(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSelectCancelDialog;
    .registers 4

    .line 27
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->a:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->f:Ljava/lang/String;

    .line 28
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->j:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSelectCancelDialog;
    .registers 2

    .line 24
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->d:Ljava/lang/String;

    return-object p0
.end method

.method public a(Z)Ljoa/zipper/editor/control/SkinSelectCancelDialog;
    .registers 2

    .line 23
    iput-boolean p1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->h:Z

    return-object p0
.end method

.method public a([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSelectCancelDialog;
    .registers 3

    .line 25
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->e:[Ljava/lang/CharSequence;

    .line 26
    iput-object p2, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->g:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->i:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_7
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->c:Landroid/widget/TextView;

    if-ne v0, p1, :cond_14

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->j:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_10

    const/4 v0, -0x2

    .line 3
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 4
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_2b

    .line 5
    :cond_10
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_2b

    .line 6
    :cond_14
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->g:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_28

    .line 7
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->g:Landroid/content/DialogInterface$OnClickListener;

    invoke-interface {v0, p0, p1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_2b

    .line 9
    :cond_28
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    :goto_2b
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 1
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 4
    iget p1, p1, Landroid/util/DisplayMetrics;->scaledDensity:F

    iput p1, p0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->k:F

    .line 5
    invoke-direct {p0}, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->a()V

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
