.class public Ljoa/zipper/editor/text/Touch;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/Touch$FlingRunnable;,
        Ljoa/zipper/editor/text/Touch$DragState;
    }
.end annotation


# static fields
.field private static a:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelFling(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)V
    .registers 5

    .line 1
    invoke-interface {p1}, Landroid/text/Spannable;->length()I

    move-result v0

    const-class v1, Ljoa/zipper/editor/text/Touch$DragState;

    const/4 v2, 0x0

    invoke-interface {p1, v2, v0, v1}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljoa/zipper/editor/text/Touch$DragState;

    .line 2
    array-length v0, p1

    if-lez v0, :cond_20

    .line 3
    aget-object v0, p1, v2

    iget-object v0, v0, Ljoa/zipper/editor/text/Touch$DragState;->h:Ljoa/zipper/editor/text/Touch$FlingRunnable;

    if-eqz v0, :cond_20

    .line 4
    aget-object p1, p1, v2

    iget-object p1, p1, Ljoa/zipper/editor/text/Touch$DragState;->h:Ljoa/zipper/editor/text/Touch$FlingRunnable;

    invoke-static {p1}, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a(Ljoa/zipper/editor/text/Touch$FlingRunnable;)V

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->cancelLongPress()V

    :cond_20
    return-void
.end method

.method public static getInitialScrollX(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)I
    .registers 4

    .line 1
    invoke-interface {p1}, Landroid/text/Spannable;->length()I

    move-result p0

    const-class v0, Ljoa/zipper/editor/text/Touch$DragState;

    const/4 v1, 0x0

    invoke-interface {p1, v1, p0, v0}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljoa/zipper/editor/text/Touch$DragState;

    .line 2
    array-length p1, p0

    if-lez p1, :cond_15

    aget-object p0, p0, v1

    iget p0, p0, Ljoa/zipper/editor/text/Touch$DragState;->c:I

    goto :goto_16

    :cond_15
    const/4 p0, -0x1

    :goto_16
    return p0
.end method

.method public static getInitialScrollY(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)I
    .registers 4

    .line 1
    invoke-interface {p1}, Landroid/text/Spannable;->length()I

    move-result p0

    const-class v0, Ljoa/zipper/editor/text/Touch$DragState;

    const/4 v1, 0x0

    invoke-interface {p1, v1, p0, v0}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljoa/zipper/editor/text/Touch$DragState;

    .line 2
    array-length p1, p0

    if-lez p1, :cond_15

    aget-object p0, p0, v1

    iget p0, p0, Ljoa/zipper/editor/text/Touch$DragState;->d:I

    goto :goto_16

    :cond_15
    const/4 p0, -0x1

    :goto_16
    return p0
.end method

.method public static getMaxScrollX(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/Layout;I)I
    .registers 8

    .line 1
    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v0

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr p2, v1

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v1

    sub-int/2addr p2, v1

    .line 4
    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result p2

    const v1, 0x7fffffff

    const/4 v2, 0x0

    :goto_1b
    if-gt v0, p2, :cond_38

    int-to-float v1, v1

    .line 5
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-int v1, v1

    int-to-float v2, v2

    .line 6
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v3

    sget v4, Ljoa/zipper/editor/text/Touch;->a:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-int v2, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_38
    sub-int/2addr v2, v1

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    sub-int/2addr v2, p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingLeft()I

    move-result p1

    sub-int/2addr v2, p1

    .line 8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingRight()I

    move-result p0

    sub-int/2addr v2, p0

    return v2
.end method

.method public static onTouchEvent(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z
    .registers 9

    .line 1
    invoke-interface {p1}, Landroid/text/Spannable;->length()I

    move-result v0

    const-class v1, Ljoa/zipper/editor/text/Touch$DragState;

    const/4 v2, 0x0

    invoke-interface {p1, v2, v0, v1}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/Touch$DragState;

    .line 2
    array-length v1, v0

    if-lez v1, :cond_25

    .line 3
    aget-object v1, v0, v2

    iget-object v1, v1, Ljoa/zipper/editor/text/Touch$DragState;->g:Landroid/view/VelocityTracker;

    if-nez v1, :cond_1e

    .line 4
    aget-object v1, v0, v2

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v3

    iput-object v3, v1, Ljoa/zipper/editor/text/Touch$DragState;->g:Landroid/view/VelocityTracker;

    .line 5
    :cond_1e
    aget-object v1, v0, v2

    iget-object v1, v1, Ljoa/zipper/editor/text/Touch$DragState;->g:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 6
    :cond_25
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_18e

    if-eq v1, v3, :cond_108

    const/4 v4, 0x2

    if-eq v1, v4, :cond_33

    goto/16 :goto_107

    .line 7
    :cond_33
    array-length v1, v0

    if-lez v1, :cond_107

    .line 8
    aget-object v1, v0, v2

    iget-boolean v1, v1, Ljoa/zipper/editor/text/Touch$DragState;->e:Z

    if-nez v1, :cond_6f

    .line 9
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    .line 10
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    aget-object v5, v0, v2

    iget v5, v5, Ljoa/zipper/editor/text/Touch$DragState;->a:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    int-to-float v1, v1

    cmpl-float v4, v4, v1

    if-gez v4, :cond_6b

    .line 11
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    aget-object v5, v0, v2

    iget v5, v5, Ljoa/zipper/editor/text/Touch$DragState;->b:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v1, v4, v1

    if-ltz v1, :cond_6f

    .line 12
    :cond_6b
    aget-object v1, v0, v2

    iput-boolean v3, v1, Ljoa/zipper/editor/text/Touch$DragState;->e:Z

    .line 13
    :cond_6f
    aget-object v1, v0, v2

    iget-boolean v1, v1, Ljoa/zipper/editor/text/Touch$DragState;->e:Z

    if-eqz v1, :cond_107

    .line 14
    aget-object v1, v0, v2

    iput-boolean v3, v1, Ljoa/zipper/editor/text/Touch$DragState;->f:Z

    .line 15
    invoke-static {p1, v3}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    if-eq v1, v3, :cond_8a

    const/high16 v1, 0x10000

    .line 16
    invoke-static {p1, v1}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result p1

    if-eqz p1, :cond_88

    goto :goto_8a

    :cond_88
    const/4 p1, 0x0

    goto :goto_8b

    :cond_8a
    :goto_8a
    const/4 p1, 0x1

    :goto_8b
    if-eqz p1, :cond_9f

    .line 17
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    aget-object v1, v0, v2

    iget v1, v1, Ljoa/zipper/editor/text/Touch$DragState;->a:F

    sub-float/2addr p1, v1

    .line 18
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    aget-object v4, v0, v2

    iget v4, v4, Ljoa/zipper/editor/text/Touch$DragState;->b:F

    goto :goto_b0

    .line 19
    :cond_9f
    aget-object p1, v0, v2

    iget p1, p1, Ljoa/zipper/editor/text/Touch$DragState;->a:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr p1, v1

    .line 20
    aget-object v1, v0, v2

    iget v1, v1, Ljoa/zipper/editor/text/Touch$DragState;->b:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    :goto_b0
    sub-float/2addr v1, v4

    .line 21
    aget-object v4, v0, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    iput v5, v4, Ljoa/zipper/editor/text/Touch$DragState;->a:F

    .line 22
    aget-object v0, v0, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, v0, Ljoa/zipper/editor/text/Touch$DragState;->b:F

    .line 23
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p2

    float-to-int p1, p1

    add-int/2addr p2, p1

    .line 24
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p1

    float-to-int v0, v1

    add-int/2addr p1, v0

    .line 25
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v0

    .line 26
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    .line 27
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v1

    .line 28
    invoke-virtual {v1}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    sub-int/2addr v5, v0

    sub-int/2addr v4, v5

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 29
    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 30
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    .line 31
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v2

    .line 32
    invoke-static {p0, v1, p2, p1}, Ljoa/zipper/editor/text/Touch;->scrollTo(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/Layout;II)V

    .line 33
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p1

    if-ne v0, p1, :cond_103

    .line 34
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p1

    if-eq v2, p1, :cond_106

    .line 35
    :cond_103
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->cancelLongPress()V

    :cond_106
    return v3

    :cond_107
    :goto_107
    return v2

    .line 36
    :cond_108
    invoke-static {p1, v3}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result p2

    if-eq p2, v3, :cond_117

    .line 37
    invoke-static {p1}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result p1

    if-eqz p1, :cond_115

    goto :goto_117

    :cond_115
    const/4 p1, 0x0

    goto :goto_118

    :cond_117
    :goto_117
    const/4 p1, 0x1

    .line 38
    :goto_118
    array-length p2, v0

    if-lez p2, :cond_174

    aget-object p2, v0, v2

    iget-boolean p2, p2, Ljoa/zipper/editor/text/Touch$DragState;->f:Z

    if-eqz p2, :cond_174

    if-nez p1, :cond_170

    .line 39
    aget-object p1, v0, v2

    iget-object p1, p1, Ljoa/zipper/editor/text/Touch$DragState;->g:Landroid/view/VelocityTracker;

    .line 40
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    .line 41
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v1

    const/16 v4, 0x3e8

    int-to-float v1, v1

    .line 42
    invoke-virtual {p1, v4, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 43
    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result p1

    float-to-int p1, p1

    .line 44
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-le v1, p2, :cond_16c

    .line 45
    aget-object p2, v0, v2

    iget-object p2, p2, Ljoa/zipper/editor/text/Touch$DragState;->h:Ljoa/zipper/editor/text/Touch$FlingRunnable;

    if-nez p2, :cond_163

    .line 46
    aget-object p2, v0, v2

    new-instance v1, Ljoa/zipper/editor/text/Touch$FlingRunnable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Ljoa/zipper/editor/text/Touch$FlingRunnable;-><init>(Landroid/content/Context;)V

    iput-object v1, p2, Ljoa/zipper/editor/text/Touch$DragState;->h:Ljoa/zipper/editor/text/Touch$FlingRunnable;

    .line 47
    :cond_163
    aget-object p2, v0, v2

    iget-object p2, p2, Ljoa/zipper/editor/text/Touch$DragState;->h:Ljoa/zipper/editor/text/Touch$FlingRunnable;

    neg-int p1, p1

    invoke-virtual {p2, p0, p1}, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a(Ljoa/zipper/editor/text/TextView;I)V

    goto :goto_178

    .line 48
    :cond_16c
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->moveCursorToVisibleOffset()Z

    goto :goto_178

    .line 49
    :cond_170
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->moveCursorToVisibleOffset()Z

    goto :goto_178

    .line 50
    :cond_174
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->moveCursorToVisibleOffset()Z

    const/4 v3, 0x0

    .line 51
    :goto_178
    array-length p0, v0

    if-lez p0, :cond_18d

    aget-object p0, v0, v2

    iget-object p0, p0, Ljoa/zipper/editor/text/Touch$DragState;->g:Landroid/view/VelocityTracker;

    if-eqz p0, :cond_18d

    .line 52
    aget-object p0, v0, v2

    iget-object p0, p0, Ljoa/zipper/editor/text/Touch$DragState;->g:Landroid/view/VelocityTracker;

    invoke-virtual {p0}, Landroid/view/VelocityTracker;->recycle()V

    .line 53
    aget-object p0, v0, v2

    const/4 p1, 0x0

    iput-object p1, p0, Ljoa/zipper/editor/text/Touch$DragState;->g:Landroid/view/VelocityTracker;

    :cond_18d
    return v3

    .line 54
    :cond_18e
    array-length v1, v0

    if-lez v1, :cond_1a1

    .line 55
    aget-object v1, v0, v2

    iget-object v1, v1, Ljoa/zipper/editor/text/Touch$DragState;->h:Ljoa/zipper/editor/text/Touch$FlingRunnable;

    if-eqz v1, :cond_1a1

    .line 56
    aget-object v1, v0, v2

    iget-object v1, v1, Ljoa/zipper/editor/text/Touch$DragState;->h:Ljoa/zipper/editor/text/Touch$FlingRunnable;

    invoke-static {v1}, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a(Ljoa/zipper/editor/text/Touch$FlingRunnable;)V

    .line 57
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->cancelLongPress()V

    :cond_1a1
    const/4 v1, 0x0

    .line 58
    :goto_1a2
    array-length v4, v0

    if-ge v1, v4, :cond_1ad

    .line 59
    aget-object v4, v0, v1

    invoke-interface {p1, v4}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a2

    .line 60
    :cond_1ad
    new-instance v0, Ljoa/zipper/editor/text/Touch$DragState;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p0

    invoke-direct {v0, v1, p2, v4, p0}, Ljoa/zipper/editor/text/Touch$DragState;-><init>(FFII)V

    const/16 p0, 0x11

    .line 62
    invoke-interface {p1, v0, v2, v2, p0}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    return v3
.end method

.method public static scrollTo(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/Layout;II)V
    .registers 12

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v0

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    .line 3
    invoke-virtual {p1, p3}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v1

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v2, p3

    sub-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v0

    const/4 v2, 0x0

    const v3, 0x7fffffff

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1d
    if-gt v1, v0, :cond_40

    int-to-float v3, v3

    .line 5
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    float-to-int v3, v3

    int-to-float v5, v5

    .line 6
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v6

    sget v7, Ljoa/zipper/editor/text/Touch;->a:I

    int-to-float v7, v7

    add-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-int v5, v5

    if-nez v4, :cond_3d

    .line 7
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphAlignment(I)Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object v4

    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 8
    :cond_40
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingRight()I

    move-result v0

    add-int/2addr p1, v0

    .line 9
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    sub-int v1, v5, v3

    sub-int/2addr v0, p1

    if-ge v1, v0, :cond_61

    .line 10
    sget-object p1, Ljoa/zipper/editor/text/Layout$Alignment;->c:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne v4, p1, :cond_5b

    sub-int p1, v0, v1

    .line 11
    div-int/lit8 v2, p1, 0x2

    goto :goto_61

    .line 12
    :cond_5b
    sget-object p1, Ljoa/zipper/editor/text/Layout$Alignment;->b:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne v4, p1, :cond_61

    sub-int v2, v0, v1

    :cond_61
    :goto_61
    sub-int/2addr v5, v0

    sub-int/2addr v5, v2

    .line 13
    invoke-static {p2, v5}, Ljava/lang/Math;->min(II)I

    move-result p1

    sub-int/2addr v3, v2

    .line 14
    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 15
    invoke-virtual {p0, p1, p3}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method

.method public static setLineNumberWidth(I)V
    .registers 1

    .line 1
    sput p0, Ljoa/zipper/editor/text/Touch;->a:I

    return-void
.end method
