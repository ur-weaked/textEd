.class Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;
.super Landroid/os/ResultReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CommitSelectionReceiver"
.end annotation


# instance fields
.field private final a:I

.field private final b:I

.field final synthetic c:Ljoa/zipper/editor/text/TextView;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/text/TextView;II)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->c:Ljoa/zipper/editor/text/TextView;

    .line 2
    invoke-virtual {p1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    .line 3
    iput p2, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->a:I

    .line 4
    iput p3, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->b:I

    return-void
.end method


# virtual methods
.method protected onReceiveResult(ILandroid/os/Bundle;)V
    .registers 4

    const/4 p2, 0x2

    if-ne p1, p2, :cond_42

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->c:Ljoa/zipper/editor/text/TextView;

    iget-object p1, p1, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    .line 2
    iget p2, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->a:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->b:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->c:Ljoa/zipper/editor/text/TextView;

    iget-object v0, v0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0, p2, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->c:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->n(Ljoa/zipper/editor/text/TextView;)Z

    move-result p1

    if-eqz p1, :cond_32

    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->c:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->o(Ljoa/zipper/editor/text/TextView;)Z

    move-result p1

    if-eqz p1, :cond_32

    const/4 p1, 0x1

    goto :goto_33

    :cond_32
    const/4 p1, 0x0

    .line 6
    :goto_33
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->c:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p2}, Ljoa/zipper/editor/text/TextView;->hasSelection()Z

    move-result p2

    if-eqz p2, :cond_42

    if-nez p1, :cond_42

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;->c:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->startTextSelectionMode()V

    :cond_42
    return-void
.end method
