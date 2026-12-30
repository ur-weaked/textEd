.class Ljoa/zipper/editor/FileSelectorActivity$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/FileSelectorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/FileSelectorActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/FileSelectorActivity;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->a(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "SAVE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9b

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->i(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v0}, Ljoa/zipper/editor/FileSelectorActivity;->b(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_52

    .line 5
    :cond_3a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v2}, Ljoa/zipper/editor/FileSelectorActivity;->b(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 6
    :goto_52
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_95

    .line 7
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0e0053

    .line 8
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f0e00a6

    new-instance v1, Ljoa/zipper/editor/FileSelectorActivity$c$a;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/FileSelectorActivity$c$a;-><init>(Ljoa/zipper/editor/FileSelectorActivity$c;)V

    .line 9
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f0e0084

    const/4 v1, 0x0

    .line 10
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 11
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    const v1, 0x7f0e0052

    .line 12
    invoke-virtual {v0, v1}, Landroid/app/ListActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 13
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_a0

    .line 14
    :cond_95
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->j(Ljoa/zipper/editor/FileSelectorActivity;)V

    goto :goto_a0

    .line 15
    :cond_9b
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->k(Ljoa/zipper/editor/FileSelectorActivity;)V

    :goto_a0
    return-void
.end method
