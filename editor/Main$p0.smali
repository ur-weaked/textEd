.class Ljoa/zipper/editor/Main$p0;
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$p0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main$p0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v1

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/Main$p0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v2

    invoke-virtual {v2}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    .line 5
    iget-object v3, p0, Ljoa/zipper/editor/Main$p0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v3}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v3

    invoke-virtual {v3}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    const v4, 0x18c00

    if-eq v1, v2, :cond_50

    if-ge v2, v1, :cond_32

    goto :goto_35

    :cond_32
    move v6, v2

    move v2, v1

    move v1, v6

    :goto_35
    sub-int v5, v1, v2

    if-le v5, v4, :cond_47

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/Main$p0;->a:Ljoa/zipper/editor/Main;

    const v1, 0x7f0e012f

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 7
    :cond_47
    invoke-interface {v3, v2, v1}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_51

    :cond_50
    const/4 v1, 0x0

    :goto_51
    if-nez v1, :cond_5d

    .line 8
    invoke-interface {v3}, Landroid/text/Editable;->length()I

    move-result v2

    if-gt v2, v4, :cond_5d

    .line 9
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_5d
    if-eqz v1, :cond_69

    const-string v2, "android.intent.extra.TEXT"

    .line 10
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 11
    :try_start_64
    iget-object v1, p0, Ljoa/zipper/editor/Main$p0;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_69
    .catch Landroid/content/ActivityNotFoundException; {:try_start_64 .. :try_end_69} :catch_69

    :catch_69
    :cond_69
    return-void
.end method
