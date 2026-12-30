.class Ljoa/zipper/editor/Main$k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->onCreate(Landroid/os/Bundle;)V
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$k;->a:Ljoa/zipper/editor/Main;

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
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    .line 2
    :goto_9
    iget-object p2, p0, Ljoa/zipper/editor/Main$k;->a:Ljoa/zipper/editor/Main;

    invoke-static {p2}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 3
    iget-object p2, p0, Ljoa/zipper/editor/Main$k;->a:Ljoa/zipper/editor/Main;

    invoke-static {p2}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/Main$k;->a:Ljoa/zipper/editor/Main;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    return-void
.end method
