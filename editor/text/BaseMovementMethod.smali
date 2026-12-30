.class public abstract Ljoa/zipper/editor/text/BaseMovementMethod;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/MovementMethod;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljoa/zipper/editor/text/TextView;)I
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v1

    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->c(Ljoa/zipper/editor/text/TextView;)I

    move-result p1

    add-int/2addr v1, p1

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result p1

    return p1
.end method

.method private b(Ljoa/zipper/editor/text/TextView;)I
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p1

    invoke-virtual {p1}, Landroid/text/TextPaint;->getFontSpacing()F

    move-result p1

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    return p1
.end method

.method private c(Ljoa/zipper/editor/text/TextView;)I
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method private d(Ljoa/zipper/editor/text/TextView;)I
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingRight()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method private e(Ljoa/zipper/editor/text/TextView;)I
    .registers 7

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->g(Ljoa/zipper/editor/text/TextView;)I

    move-result v1

    .line 3
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->a(Ljoa/zipper/editor/text/TextView;)I

    move-result p1

    if-le v1, p1, :cond_10

    const/4 p1, 0x0

    return p1

    :cond_10
    const v2, 0x7fffffff

    :goto_13
    if-gt v1, p1, :cond_25

    .line 4
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    if-ge v3, v2, :cond_22

    move v2, v3

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_25
    return v2
.end method

.method private f(Ljoa/zipper/editor/text/TextView;)I
    .registers 7

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->g(Ljoa/zipper/editor/text/TextView;)I

    move-result v1

    .line 3
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->a(Ljoa/zipper/editor/text/TextView;)I

    move-result p1

    if-le v1, p1, :cond_10

    const/4 p1, 0x0

    return p1

    :cond_10
    const/high16 v2, -0x80000000

    :goto_12
    if-gt v1, p1, :cond_24

    .line 4
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    if-le v3, v2, :cond_21

    move v2, v3

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_24
    return v2
.end method

.method private g(Ljoa/zipper/editor/text/TextView;)I
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result p1

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result p1

    return p1
.end method


# virtual methods
.method protected a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z
    .registers 10

    .line 2
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p2

    .line 3
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->c(Ljoa/zipper/editor/text/TextView;)I

    move-result v0

    .line 4
    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v1

    add-int/2addr v1, v0

    .line 5
    invoke-virtual {p2, v1}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    .line 6
    invoke-virtual {p2, v3}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v1, v5

    if-ge v4, v1, :cond_1c

    move v2, v3

    .line 7
    :cond_1c
    invoke-virtual {p2}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v1

    sub-int/2addr v1, v5

    if-gt v2, v1, :cond_37

    add-int/2addr v2, p3

    sub-int/2addr v2, v5

    .line 8
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 9
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v1

    add-int/2addr p3, v5

    .line 10
    invoke-virtual {p2, p3}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result p3

    sub-int/2addr p3, v0

    .line 11
    invoke-static {p1, p2, v1, p3}, Ljoa/zipper/editor/text/Touch;->scrollTo(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/Layout;II)V

    return v5

    :cond_37
    const/4 p1, 0x0

    return p1
.end method

.method protected b(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z
    .registers 6

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->e(Ljoa/zipper/editor/text/TextView;)I

    move-result p2

    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v0

    if-le v0, p2, :cond_1e

    .line 4
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->b(Ljoa/zipper/editor/text/TextView;)I

    move-result v1

    mul-int v1, v1, p3

    sub-int/2addr v0, v1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 5
    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/view/View;->scrollTo(II)V

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method protected c(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z
    .registers 6

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->f(Ljoa/zipper/editor/text/TextView;)I

    move-result p2

    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->d(Ljoa/zipper/editor/text/TextView;)I

    move-result v0

    sub-int/2addr p2, v0

    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v0

    if-ge v0, p2, :cond_23

    .line 4
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/BaseMovementMethod;->b(Ljoa/zipper/editor/text/TextView;)I

    move-result v1

    mul-int v1, v1, p3

    add-int/2addr v0, v1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 5
    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/view/View;->scrollTo(II)V

    const/4 p1, 0x1

    return p1

    :cond_23
    const/4 p1, 0x0

    return p1
.end method

.method protected d(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z
    .registers 7

    .line 2
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p2

    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v0

    .line 4
    invoke-virtual {p2, v0}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v1

    .line 5
    invoke-virtual {p2, v1}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v2

    if-ne v2, v0, :cond_14

    add-int/lit8 v1, v1, -0x1

    :cond_14
    const/4 v0, 0x0

    if-ltz v1, :cond_2a

    sub-int/2addr v1, p3

    const/4 p3, 0x1

    add-int/2addr v1, p3

    .line 6
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 7
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v1

    invoke-virtual {p2, v0}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    invoke-static {p1, p2, v1, v0}, Ljoa/zipper/editor/text/Touch;->scrollTo(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/Layout;II)V

    return p3

    :cond_2a
    return v0
.end method

.method public onGenericMotionEvent(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z
    .registers 10

    .line 1
    invoke-static {p3}, Ljoa/zipper/editor/h;->a(Landroid/view/MotionEvent;)I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_78

    .line 2
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v2, 0x8

    if-eq v0, v2, :cond_12

    goto :goto_78

    .line 3
    :cond_12
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    const/16 v2, 0x9

    const/4 v3, 0x0

    if-eqz v0, :cond_23

    .line 4
    invoke-static {p3, v2}, Ljoa/zipper/editor/h;->a(Landroid/view/MotionEvent;I)F

    move-result p3

    const/4 v0, 0x0

    goto :goto_2e

    .line 5
    :cond_23
    invoke-static {p3, v2}, Ljoa/zipper/editor/h;->a(Landroid/view/MotionEvent;I)F

    move-result v0

    neg-float v0, v0

    const/16 v2, 0xa

    .line 6
    invoke-static {p3, v2}, Ljoa/zipper/editor/h;->a(Landroid/view/MotionEvent;I)F

    move-result p3

    :goto_2e
    cmpg-float v2, p3, v3

    if-gez v2, :cond_3f

    neg-float p3, p3

    float-to-double v4, p3

    .line 7
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int p3, v4

    invoke-virtual {p0, p1, p2, p3}, Ljoa/zipper/editor/text/BaseMovementMethod;->b(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z

    move-result p3

    :goto_3d
    or-int/2addr v1, p3

    goto :goto_4e

    :cond_3f
    cmpl-float v2, p3, v3

    if-lez v2, :cond_4e

    float-to-double v4, p3

    .line 8
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int p3, v4

    invoke-virtual {p0, p1, p2, p3}, Ljoa/zipper/editor/text/BaseMovementMethod;->c(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z

    move-result p3

    goto :goto_3d

    :cond_4e
    :goto_4e
    cmpg-float p3, v0, v3

    if-gez p3, :cond_64

    neg-float p3, v0

    float-to-double v2, p3

    .line 9
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p3, v2

    invoke-virtual {p0, p1, p2, p3}, Ljoa/zipper/editor/text/BaseMovementMethod;->d(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z

    move-result p2

    or-int/2addr v1, p2

    if-eqz v1, :cond_78

    .line 10
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->moveCursorToVisibleOffset()Z

    goto :goto_78

    :cond_64
    cmpl-float p3, v0, v3

    if-lez p3, :cond_78

    float-to-double v2, v0

    .line 11
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p3, v2

    invoke-virtual {p0, p1, p2, p3}, Ljoa/zipper/editor/text/BaseMovementMethod;->a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z

    move-result p2

    or-int/2addr v1, p2

    if-eqz v1, :cond_78

    .line 12
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->moveCursorToVisibleOffset()Z

    :cond_78
    :goto_78
    return v1
.end method
