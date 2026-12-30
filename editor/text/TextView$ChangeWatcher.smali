.class Ljoa/zipper/editor/text/TextView$ChangeWatcher;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/text/SpanWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChangeWatcher"
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/text/TextView;


# direct methods
.method private constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$ChangeWatcher;->a:Ljoa/zipper/editor/text/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/TextView$1;)V
    .registers 3

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView$ChangeWatcher;-><init>(Ljoa/zipper/editor/text/TextView;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$ChangeWatcher;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Editable;)V

    .line 2
    invoke-static {p1}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v0

    if-eqz v0, :cond_10

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$ChangeWatcher;->a:Ljoa/zipper/editor/text/TextView;

    invoke-static {v0, p1}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    :cond_10
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$ChangeWatcher;->a:Ljoa/zipper/editor/text/TextView;

    invoke-static {v0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView;Ljava/lang/CharSequence;III)V

    return-void
.end method

.method public onSpanAdded(Landroid/text/Spannable;Ljava/lang/Object;II)V
    .registers 13

    .line 1
    instance-of v0, p2, Ljoa/zipper/editor/text/style/ForegroundColorSpan;

    if-eqz v0, :cond_5

    return-void

    .line 2
    :cond_5
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$ChangeWatcher;->a:Ljoa/zipper/editor/text/TextView;

    const/4 v4, -0x1

    const/4 v6, -0x1

    move-object v2, p1

    move-object v3, p2

    move v5, p3

    move v7, p4

    invoke-virtual/range {v1 .. v7}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Spanned;Ljava/lang/Object;IIII)V

    return-void
.end method

.method public onSpanChanged(Landroid/text/Spannable;Ljava/lang/Object;IIII)V
    .registers 14

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$ChangeWatcher;->a:Ljoa/zipper/editor/text/TextView;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p5

    move v5, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Spanned;Ljava/lang/Object;IIII)V

    return-void
.end method

.method public onSpanRemoved(Landroid/text/Spannable;Ljava/lang/Object;II)V
    .registers 13

    .line 1
    instance-of v0, p2, Ljoa/zipper/editor/text/style/ForegroundColorSpan;

    if-eqz v0, :cond_5

    return-void

    .line 2
    :cond_5
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$ChangeWatcher;->a:Ljoa/zipper/editor/text/TextView;

    const/4 v5, -0x1

    const/4 v7, -0x1

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v6, p4

    invoke-virtual/range {v1 .. v7}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Spanned;Ljava/lang/Object;IIII)V

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$ChangeWatcher;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/TextView;->a(Ljava/lang/CharSequence;III)V

    return-void
.end method
