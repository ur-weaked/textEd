.class Ljoa/zipper/editor/FileSelectorActivity$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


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
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$a;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity$a;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p2}, Ljoa/zipper/editor/FileSelectorActivity;->a(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "SAVE"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6f

    .line 2
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x2f

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-gez p2, :cond_65

    .line 3
    iget-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity$a;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p2}, Ljoa/zipper/editor/FileSelectorActivity;->b(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "/"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_38

    .line 4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_50

    .line 5
    :cond_38
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p4, p0, Ljoa/zipper/editor/FileSelectorActivity$a;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p4}, Ljoa/zipper/editor/FileSelectorActivity;->b(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 6
    :goto_50
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$a;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->h(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_6f

    .line 8
    :cond_65
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$a;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->h(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/Button;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_6f
    :goto_6f
    return-void
.end method
