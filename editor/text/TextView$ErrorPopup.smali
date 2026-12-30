.class Ljoa/zipper/editor/text/TextView$ErrorPopup;
.super Landroid/widget/PopupWindow;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ErrorPopup"
.end annotation


# instance fields
.field private a:Z

.field private final b:Ljoa/zipper/editor/text/TextView;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/TextView;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    const/4 p2, 0x0

    .line 2
    iput-boolean p2, p0, Ljoa/zipper/editor/text/TextView$ErrorPopup;->a:Z

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$ErrorPopup;->b:Ljoa/zipper/editor/text/TextView;

    return-void
.end method


# virtual methods
.method a(Z)V
    .registers 3

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView$ErrorPopup;->a:Z

    if-eqz p1, :cond_d

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$ErrorPopup;->b:Ljoa/zipper/editor/text/TextView;

    const v0, 0x7f08016a

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_15

    .line 3
    :cond_d
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$ErrorPopup;->b:Ljoa/zipper/editor/text/TextView;

    const v0, 0x7f080169

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_15
    return-void
.end method

.method public update(IIIIZ)V
    .registers 6

    .line 1
    invoke-super/range {p0 .. p5}, Landroid/widget/PopupWindow;->update(IIIIZ)V

    .line 2
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->isAboveAnchor()Z

    move-result p1

    .line 3
    iget-boolean p2, p0, Ljoa/zipper/editor/text/TextView$ErrorPopup;->a:Z

    if-eq p1, p2, :cond_e

    .line 4
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView$ErrorPopup;->a(Z)V

    :cond_e
    return-void
.end method
