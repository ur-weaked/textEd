.class public Ljoa/zipper/editor/text/style/DrawableMarginSpan;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/LeadingMarginSpan;
.implements Ljoa/zipper/editor/text/style/LineHeightSpan;


# instance fields
.field private a:Landroid/graphics/drawable/Drawable;

.field private b:I


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->a:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;I)V
    .registers 3

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->a:Landroid/graphics/drawable/Drawable;

    .line 5
    iput p2, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->b:I

    return-void
.end method


# virtual methods
.method public chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V
    .registers 8

    .line 1
    check-cast p1, Landroid/text/Spanned;

    invoke-interface {p1, p0}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result p1

    if-ne p3, p1, :cond_2a

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    .line 3
    iget p2, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    add-int p3, p5, p2

    iget v0, p6, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr p3, v0

    sub-int/2addr p3, p4

    sub-int p3, p1, p3

    if-lez p3, :cond_1d

    add-int/2addr p2, p3

    .line 4
    iput p2, p6, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 5
    :cond_1d
    iget p2, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    add-int/2addr p5, p2

    iget p3, p6, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int/2addr p5, p3

    sub-int/2addr p5, p4

    sub-int/2addr p1, p5

    if-lez p1, :cond_2a

    add-int/2addr p2, p1

    .line 6
    iput p2, p6, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    :cond_2a
    return-void
.end method

.method public drawLeadingMargin(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLjoa/zipper/editor/text/Layout;)V
    .registers 13

    .line 1
    check-cast p8, Landroid/text/Spanned;

    invoke-interface {p8, p0}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result p2

    .line 2
    invoke-virtual {p12, p2}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result p2

    invoke-virtual {p12, p2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result p2

    .line 3
    iget-object p5, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p5}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p5

    .line 4
    iget-object p6, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p6}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p6

    .line 5
    iget-object p4, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->a:Landroid/graphics/drawable/Drawable;

    add-int/2addr p5, p3

    add-int/2addr p6, p2

    invoke-virtual {p4, p3, p2, p5, p6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 6
    iget-object p2, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getLeadingMargin(Z)I
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    iget v0, p0, Ljoa/zipper/editor/text/style/DrawableMarginSpan;->b:I

    add-int/2addr p1, v0

    return p1
.end method
