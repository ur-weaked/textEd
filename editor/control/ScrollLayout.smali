.class public Ljoa/zipper/editor/control/ScrollLayout;
.super Landroid/view/ViewGroup;
.source "SourceFile"


# instance fields
.field private a:Landroid/widget/Scroller;

.field private b:Landroid/view/VelocityTracker;

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/control/ScrollLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 2
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 3
    iput p2, p0, Ljoa/zipper/editor/control/ScrollLayout;->d:I

    .line 4
    iput p2, p0, Ljoa/zipper/editor/control/ScrollLayout;->e:I

    .line 5
    new-instance p2, Landroid/widget/Scroller;

    invoke-direct {p2, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ljoa/zipper/editor/control/ScrollLayout;->a:Landroid/widget/Scroller;

    .line 6
    iget p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->d:I

    iput p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    .line 7
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->f:I

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    .line 1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v1

    div-int/lit8 v2, v0, 0x2

    add-int/2addr v1, v2

    div-int/2addr v1, v0

    .line 3
    invoke-virtual {p0, v1}, Ljoa/zipper/editor/control/ScrollLayout;->a(I)V

    return-void
.end method

.method public a(I)V
    .registers 10

    .line 4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    mul-int v1, v1, p1

    if-eq v0, v1, :cond_3d

    .line 6
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    mul-int v0, v0, p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v1

    sub-int v5, v0, v1

    .line 7
    iget-object v2, p0, Ljoa/zipper/editor/control/ScrollLayout;->a:Landroid/widget/Scroller;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v3

    const/4 v4, 0x0

    const/4 v6, 0x0

    .line 8
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v0

    mul-int/lit8 v7, v0, 0x2

    .line 9
    invoke-virtual/range {v2 .. v7}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 10
    iput p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    .line 11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    :cond_3d
    return-void
.end method

.method public computeScroll()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->a:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->a:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    iget-object v1, p0, Ljoa/zipper/editor/control/ScrollLayout;->a:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->scrollTo(II)V

    .line 3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->postInvalidate()V

    :cond_1a
    return-void
.end method

.method public getCurScreen()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    return v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onInterceptTouchEvent-slop:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljoa/zipper/editor/control/ScrollLayout;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "; action = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScrollLayout"

    .line 3
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_45

    .line 5
    iget v4, p0, Ljoa/zipper/editor/control/ScrollLayout;->e:I

    if-eqz v4, :cond_45

    .line 6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInterceptTouchEvent-action:"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 7
    :cond_45
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    .line 8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v5, 0x0

    if-eqz v0, :cond_9e

    if-eq v0, v3, :cond_85

    if-eq v0, v2, :cond_58

    const/4 p1, 0x3

    if-eq v0, p1, :cond_85

    goto :goto_c5

    .line 9
    :cond_58
    iget p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->g:F

    sub-float/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-int p1, p1

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInterceptTouchEvent-move: xDiff = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "; mLastMotionX = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ljoa/zipper/editor/control/ScrollLayout;->g:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    iget v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->f:I

    if-le p1, v0, :cond_c5

    .line 12
    iput v3, p0, Ljoa/zipper/editor/control/ScrollLayout;->e:I

    goto :goto_c5

    .line 13
    :cond_85
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onInterceptTouchEvent-up: mLastMotionX = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->g:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    iput v5, p0, Ljoa/zipper/editor/control/ScrollLayout;->e:I

    goto :goto_c5

    .line 15
    :cond_9e
    iput v4, p0, Ljoa/zipper/editor/control/ScrollLayout;->g:F

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInterceptTouchEvent-down: x = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, "; y = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    iget-object p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->a:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    xor-int/2addr p1, v3

    iput p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->e:I

    .line 18
    :cond_c5
    :goto_c5
    iget p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->e:I

    if-eqz p1, :cond_ca

    goto :goto_cb

    :cond_ca
    const/4 v3, 0x0

    :goto_cb
    return v3
.end method

.method protected onLayout(ZIIII)V
    .registers 8

    if-eqz p1, :cond_27

    .line 1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    const/4 p3, 0x0

    const/4 p4, 0x0

    :goto_9
    if-ge p3, p1, :cond_27

    .line 2
    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 3
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_24

    .line 4
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, p4

    .line 5
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    .line 6
    invoke-virtual {p5, p4, p2, v0, v1}, Landroid/view/View;->layout(IIII)V

    move p4, v0

    :cond_24
    add-int/lit8 p3, p3, 0x1

    goto :goto_9

    :cond_27
    return-void
.end method

.method protected onMeasure(II)V
    .registers 8

    const-string v0, "ScrollLayout"

    const-string v1, "onMeasure"

    .line 1
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    .line 3
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 4
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v1, v2, :cond_3e

    .line 5
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    if-ne v1, v2, :cond_36

    .line 6
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_22
    if-ge v3, v1, :cond_2e

    .line 7
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Landroid/view/View;->measure(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    .line 8
    :cond_2e
    iget p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    mul-int p1, p1, v0

    invoke-virtual {p0, p1, v2}, Landroid/view/ViewGroup;->scrollTo(II)V

    return-void

    .line 9
    :cond_36
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ScrollLayout only can run at EXACTLY mode!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 10
    :cond_3e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ScrollLayout only canmCurScreen run at EXACTLY mode!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_47

    :goto_46
    throw p1

    :goto_47
    goto :goto_46
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->b:Landroid/view/VelocityTracker;

    if-nez v0, :cond_a

    .line 2
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->b:Landroid/view/VelocityTracker;

    .line 3
    :cond_a
    iget-object v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->b:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    const-string p1, "ScrollLayout"

    const/4 v2, 0x1

    if-eqz v0, :cond_90

    const/4 v3, 0x0

    if-eq v0, v2, :cond_38

    const/4 p1, 0x2

    if-eq v0, p1, :cond_2e

    const/4 p1, 0x3

    if-eq v0, p1, :cond_2a

    goto/16 :goto_a4

    .line 7
    :cond_2a
    iput v3, p0, Ljoa/zipper/editor/control/ScrollLayout;->e:I

    goto/16 :goto_a4

    .line 8
    :cond_2e
    iget p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->g:F

    sub-float/2addr p1, v1

    float-to-int p1, p1

    .line 9
    iput v1, p0, Ljoa/zipper/editor/control/ScrollLayout;->g:F

    .line 10
    invoke-virtual {p0, p1, v3}, Landroid/view/ViewGroup;->scrollBy(II)V

    goto :goto_a4

    :cond_38
    const-string v0, "event : up"

    .line 11
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->b:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    .line 13
    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 14
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    float-to-int v0, v0

    .line 15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "velocityX:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0x258

    if-le v0, v1, :cond_71

    .line 16
    iget v1, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    if-lez v1, :cond_71

    const-string v0, "snap left"

    .line 17
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    iget p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    sub-int/2addr p1, v2

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/ScrollLayout;->a(I)V

    goto :goto_8d

    :cond_71
    const/16 v1, -0x258

    if-ge v0, v1, :cond_8a

    .line 19
    iget v0, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    .line 20
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_8a

    const-string v0, "snap right"

    .line 21
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    iget p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    add-int/2addr p1, v2

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/ScrollLayout;->a(I)V

    goto :goto_8d

    .line 23
    :cond_8a
    invoke-virtual {p0}, Ljoa/zipper/editor/control/ScrollLayout;->a()V

    .line 24
    :goto_8d
    iput v3, p0, Ljoa/zipper/editor/control/ScrollLayout;->e:I

    goto :goto_a4

    :cond_90
    const-string v0, "event down!"

    .line 25
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    iget-object p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->a:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_a2

    .line 27
    iget-object p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->a:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->abortAnimation()V

    .line 28
    :cond_a2
    iput v1, p0, Ljoa/zipper/editor/control/ScrollLayout;->g:F

    :goto_a4
    return v2
.end method

.method public setToScreen(I)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 2
    iput p1, p0, Ljoa/zipper/editor/control/ScrollLayout;->c:I

    .line 3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    mul-int p1, p1, v1

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->scrollTo(II)V

    return-void
.end method
