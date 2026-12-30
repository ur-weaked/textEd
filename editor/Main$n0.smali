.class Ljoa/zipper/editor/Main$n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 5

    .line 2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEARCH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "query"

    .line 3
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 4
    :try_start_c
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    const-class v2, Ljoa/zipper/editor/ActivityPicker;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "android.intent.extra.INTENT"

    .line 5
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1, v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Landroid/content/Intent;)Landroid/content/Intent;

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;I)I

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    const/4 v1, 0x4

    invoke-virtual {v0, p1, v1}, Landroidx/fragment/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_2b} :catch_2b

    :catch_2b
    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/Main$n0;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main$n0;->a(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v1

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v2

    invoke-virtual {v2}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    const/4 v3, 0x1

    if-eq v0, v1, :cond_47

    if-ge v1, v0, :cond_24

    goto :goto_27

    :cond_24
    move v6, v1

    move v1, v0

    move v0, v6

    :goto_27
    sub-int v4, v0, v1

    const v5, 0x18c00

    if-le v4, v5, :cond_3b

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    const v1, 0x7f0e012f

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 5
    :cond_3b
    invoke-interface {v2, v1, v0}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-direct {p0, v0}, Ljoa/zipper/editor/Main$n0;->a(Ljava/lang/String;)V

    goto :goto_93

    .line 7
    :cond_47
    iget-object v0, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    const v1, 0x7f0c003b

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090120

    .line 8
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 9
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {v2, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 10
    iget-object v4, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    const v5, 0x7f0e00e5

    invoke-virtual {v4, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 11
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 12
    iget-object v3, p0, Ljoa/zipper/editor/Main$n0;->a:Ljoa/zipper/editor/Main;

    const v4, 0x7f0e00a6

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljoa/zipper/editor/Main$n0$a;

    invoke-direct {v4, p0, v1}, Ljoa/zipper/editor/Main$n0$a;-><init>(Ljoa/zipper/editor/Main$n0;Landroid/widget/EditText;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 13
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 14
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 15
    new-instance v2, Ljoa/zipper/editor/Main$n0$b;

    invoke-direct {v2, p0, v1, v0}, Ljoa/zipper/editor/Main$n0$b;-><init>(Ljoa/zipper/editor/Main$n0;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 16
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    :goto_93
    return-void
.end method
