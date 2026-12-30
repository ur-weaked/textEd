.class Ljoa/zipper/editor/Main$l0;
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->t(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->x:Landroid/content/Intent;

    if-nez v0, :cond_81

    .line 2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.adamrocker.android.simeji.ACTION_INTERCEPT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.adamrocker.android.simeji.REPLACE"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v1

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    .line 5
    iget-object v2, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v2

    invoke-virtual {v2}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    .line 6
    iget-object v3, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v3}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v3

    invoke-virtual {v3}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    if-eq v1, v2, :cond_5a

    if-ge v2, v1, :cond_39

    goto :goto_3c

    :cond_39
    move v6, v2

    move v2, v1

    move v1, v6

    :goto_3c
    sub-int v4, v1, v2

    const v5, 0x18c00

    if-le v4, v5, :cond_51

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    const v1, 0x7f0e012f

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 8
    :cond_51
    invoke-interface {v3, v2, v1}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5c

    :cond_5a
    const-string v1, ""

    :goto_5c
    const-string v2, "replace_key"

    .line 9
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 10
    :try_start_61
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    const-class v3, Ljoa/zipper/editor/ActivityPicker;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "android.intent.extra.INTENT"

    .line 11
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 12
    iget-object v2, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v2, v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Landroid/content/Intent;)Landroid/content/Intent;

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    const/4 v2, 0x2

    invoke-static {v0, v2}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;I)I

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_80} :catch_8c

    goto :goto_8c

    .line 15
    :cond_81
    iget-object v0, p0, Ljoa/zipper/editor/Main$l0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->t(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->x:Landroid/content/Intent;

    invoke-static {v0, v1}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Landroid/content/Intent;)V

    :catch_8c
    :goto_8c
    return-void
.end method
