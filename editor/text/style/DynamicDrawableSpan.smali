.class public abstract Ljoa/zipper/editor/text/style/DynamicDrawableSpan;
.super Ljoa/zipper/editor/text/style/ReplacementSpan;
.source "SourceFile"


# instance fields
.field protected final a:I

.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/ReplacementSpan;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Ljoa/zipper/editor/text/style/DynamicDrawableSpan;->a:I

    return-void
.end method

.method private a()Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/DynamicDrawableSpan;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_b

    .line 2
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-nez v0, :cond_19

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/DynamicDrawableSpan;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 4
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Ljoa/zipper/editor/text/style/DynamicDrawableSpan;->b:Ljava/lang/ref/WeakReference;

    :cond_19
    return-object v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .registers 10

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/DynamicDrawableSpan;->a()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 3
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p8, p3

    .line 4
    iget p3, p0, Ljoa/zipper/editor/text/style/DynamicDrawableSpan;->a:I

    const/4 p4, 0x1

    if-ne p3, p4, :cond_1a

    .line 5
    invoke-virtual {p9}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    sub-int/2addr p8, p3

    :cond_1a
    int-to-float p3, p8

    .line 6
    invoke-virtual {p1, p5, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 7
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 8
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public abstract getDrawable()Landroid/graphics/drawable/Drawable;
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .registers 6

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/DynamicDrawableSpan;->a()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    if-eqz p5, :cond_16

    .line 3
    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    neg-int p2, p2

    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    const/4 p3, 0x0

    .line 4
    iput p3, p5, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 5
    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 6
    iput p3, p5, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 7
    :cond_16
    iget p1, p1, Landroid/graphics/Rect;->right:I

    return p1
.end method

.method public getVerticalAlignment()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/DynamicDrawableSpan;->a:I

    return v0
.end method
