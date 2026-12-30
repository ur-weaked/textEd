.class Ljoa/zipper/editor/control/FileSaveDialog$d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/FileSaveDialog;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/FileSaveDialog;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/FileSaveDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_54

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_16

    goto :goto_54

    .line 3
    :cond_16
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {v0}, Ljoa/zipper/editor/control/FileSaveDialog;->A(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/FileSaveDialog$m;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {v0}, Ljoa/zipper/editor/control/FileSaveDialog;->A(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/FileSaveDialog$m;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/control/FileSaveDialog$m;->b()V

    .line 5
    :cond_27
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {v0, p1}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {v0}, Ljoa/zipper/editor/control/FileSaveDialog;->C(Ljoa/zipper/editor/control/FileSaveDialog;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Ljoa/zipper/editor/control/FileSaveDialog;I)I

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    new-instance v1, Ljoa/zipper/editor/control/FileSaveDialog$m;

    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-direct {v1, v2, p1}, Ljoa/zipper/editor/control/FileSaveDialog$m;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/lang/String;)V

    invoke-static {v0, v1}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Ljoa/zipper/editor/control/FileSaveDialog;Ljoa/zipper/editor/control/FileSaveDialog$m;)Ljoa/zipper/editor/control/FileSaveDialog$m;

    .line 10
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$d;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileSaveDialog;->A(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/FileSaveDialog$m;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileSaveDialog$m;->a()V

    :cond_54
    :goto_54
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method
