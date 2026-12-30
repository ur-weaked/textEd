.class public Ljoa/zipper/editor/control/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Landroid/view/View;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/content/Context;

.field private d:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/control/b;->d:Z

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/control/b;->c:Landroid/content/Context;

    const-string v0, "layout_inflater"

    .line 4
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    const v0, 0x7f0c0054

    const/4 v1, 0x0

    .line 5
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/b;->a:Landroid/view/View;

    const v0, 0x7f090160

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ljoa/zipper/editor/control/b;->b:Landroid/widget/TextView;

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/b;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/control/b;->d:Z

    return p0
.end method


# virtual methods
.method public a(IZ)V
    .registers 6

    .line 2
    new-instance v0, Lme/drakeet/support/toast/ToastCompat;

    iget-object v1, p0, Ljoa/zipper/editor/control/b;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lme/drakeet/support/toast/ToastCompat;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    const/16 v2, 0x57

    .line 3
    invoke-virtual {v0, v2, v1, v1}, Lme/drakeet/support/toast/ToastCompat;->setGravity(III)V

    if-eqz p2, :cond_14

    const/4 p2, 0x1

    .line 4
    invoke-virtual {v0, p2}, Lme/drakeet/support/toast/ToastCompat;->setDuration(I)V

    goto :goto_17

    .line 5
    :cond_14
    invoke-virtual {v0, v1}, Lme/drakeet/support/toast/ToastCompat;->setDuration(I)V

    .line 6
    :goto_17
    iget-object p2, p0, Ljoa/zipper/editor/control/b;->b:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/b;->c:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/control/b;->a:Landroid/view/View;

    invoke-virtual {v0, p1}, Lme/drakeet/support/toast/ToastCompat;->setView(Landroid/view/View;)V

    .line 8
    invoke-virtual {v0}, Lme/drakeet/support/toast/ToastCompat;->show()V

    return-void
.end method

.method public a(Landroid/text/SpannableStringBuilder;I)V
    .registers 6

    .line 15
    new-instance v0, Lme/drakeet/support/toast/ToastCompat;

    iget-object v1, p0, Ljoa/zipper/editor/control/b;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lme/drakeet/support/toast/ToastCompat;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    const/16 v2, 0x57

    .line 16
    invoke-virtual {v0, v2, v1, v1}, Lme/drakeet/support/toast/ToastCompat;->setGravity(III)V

    .line 17
    iget-object v2, p0, Ljoa/zipper/editor/control/b;->b:Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 18
    iget-object p1, p0, Ljoa/zipper/editor/control/b;->a:Landroid/view/View;

    invoke-virtual {v0, p1}, Lme/drakeet/support/toast/ToastCompat;->setView(Landroid/view/View;)V

    .line 19
    invoke-virtual {v0}, Lme/drakeet/support/toast/ToastCompat;->show()V

    .line 20
    iput-boolean v1, p0, Ljoa/zipper/editor/control/b;->d:Z

    .line 21
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Ljoa/zipper/editor/control/b$a;

    invoke-direct {v1, p0, p2, v0}, Ljoa/zipper/editor/control/b$a;-><init>(Ljoa/zipper/editor/control/b;ILme/drakeet/support/toast/ToastCompat;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 22
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 5

    .line 9
    new-instance v0, Lme/drakeet/support/toast/ToastCompat;

    iget-object v1, p0, Ljoa/zipper/editor/control/b;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lme/drakeet/support/toast/ToastCompat;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    const/16 v2, 0x57

    .line 10
    invoke-virtual {v0, v2, v1, v1}, Lme/drakeet/support/toast/ToastCompat;->setGravity(III)V

    .line 11
    invoke-virtual {v0, v1}, Lme/drakeet/support/toast/ToastCompat;->setDuration(I)V

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/control/b;->b:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 13
    iget-object p1, p0, Ljoa/zipper/editor/control/b;->a:Landroid/view/View;

    invoke-virtual {v0, p1}, Lme/drakeet/support/toast/ToastCompat;->setView(Landroid/view/View;)V

    .line 14
    invoke-virtual {v0}, Lme/drakeet/support/toast/ToastCompat;->show()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method
