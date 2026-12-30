.class Ljoa/zipper/editor/text/TextView$HandleView;
.super Landroid/view/View;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HandleView"
.end annotation


# instance fields
.field private a:Z

.field private b:Landroid/graphics/drawable/Drawable;

.field private c:Landroid/widget/PopupWindow;

.field private d:I

.field private e:I

.field private f:Ljoa/zipper/editor/text/TextView$CursorController;

.field private g:Z

.field private h:F

.field private i:F

.field private j:F

.field private k:F

.field private l:I

.field private m:F

.field private n:I

.field private o:I

.field final synthetic p:Ljoa/zipper/editor/text/TextView;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/TextView$CursorController;I)V
    .registers 7

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    .line 2
    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->d(Ljoa/zipper/editor/text/TextView;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->a:Z

    .line 4
    iput-object p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->f:Ljoa/zipper/editor/text/TextView$CursorController;

    .line 5
    new-instance p2, Landroid/widget/PopupWindow;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->e(Ljoa/zipper/editor/text/TextView;)Landroid/content/Context;

    move-result-object p1

    const/4 v1, 0x0

    const v2, 0x10102c8

    invoke-direct {p2, p1, v1, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->c:Landroid/widget/PopupWindow;

    .line 6
    invoke-virtual {p2, v0}, Landroid/widget/PopupWindow;->setClippingEnabled(Z)V

    .line 7
    invoke-virtual {p0, p3}, Ljoa/zipper/editor/text/TextView$HandleView;->setOrientation(I)V

    return-void
.end method

.method private a(II)V
    .registers 10

    .line 24
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {v0}, Ljoa/zipper/editor/text/TextView;->f(Ljoa/zipper/editor/text/TextView;)I

    move-result v0

    sub-int/2addr p1, v0

    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->d:I

    .line 25
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->g(Ljoa/zipper/editor/text/TextView;)I

    move-result p1

    sub-int/2addr p2, p1

    iput p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->e:I

    .line 26
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView$HandleView;->a()Z

    move-result p1

    if-eqz p1, :cond_81

    const/4 p1, 0x0

    .line 27
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->c:Landroid/widget/PopupWindow;

    invoke-virtual {p2}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_45

    .line 28
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object p2, p1, Ljoa/zipper/editor/text/TextView;->a:[I

    .line 29
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 30
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->c:Landroid/widget/PopupWindow;

    aget v2, p2, v1

    iget v3, p0, Ljoa/zipper/editor/text/TextView$HandleView;->d:I

    add-int/2addr v2, v3

    aget v3, p2, v0

    iget v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->e:I

    add-int/2addr v3, v4

    iget v4, p0, Landroid/view/View;->mRight:I

    iget v5, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v4, v5

    iget v5, p0, Landroid/view/View;->mBottom:I

    iget v6, p0, Landroid/view/View;->mTop:I

    sub-int/2addr v5, v6

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/widget/PopupWindow;->update(IIII)V

    move-object p1, p2

    goto :goto_48

    .line 31
    :cond_45
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$HandleView;->show()V

    .line 32
    :goto_48
    iget-boolean p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->g:Z

    if-eqz p2, :cond_84

    if-nez p1, :cond_56

    .line 33
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object p2, p1, Ljoa/zipper/editor/text/TextView;->a:[I

    .line 34
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationInWindow([I)V

    move-object p1, p2

    .line 35
    :cond_56
    aget p2, p1, v1

    iget v2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->n:I

    if-ne p2, v2, :cond_62

    aget p2, p1, v0

    iget v2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->o:I

    if-eq p2, v2, :cond_84

    .line 36
    :cond_62
    iget p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->h:F

    aget v2, p1, v1

    iget v3, p0, Ljoa/zipper/editor/text/TextView$HandleView;->n:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    add-float/2addr p2, v2

    iput p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->h:F

    .line 37
    iget p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->i:F

    aget v2, p1, v0

    iget v3, p0, Ljoa/zipper/editor/text/TextView$HandleView;->o:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    add-float/2addr p2, v2

    iput p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->i:F

    .line 38
    aget p2, p1, v1

    iput p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->n:I

    .line 39
    aget p1, p1, v0

    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->o:I

    goto :goto_84

    .line 40
    :cond_81
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$HandleView;->hide()V

    :cond_84
    :goto_84
    return-void
.end method

.method private a()Z
    .registers 12

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->g:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 2
    :cond_6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->d()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    return v2

    .line 3
    :cond_10
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v0

    .line 4
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v3}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v3

    .line 5
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v4}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v4

    .line 6
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v5}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v5

    .line 7
    iget-object v6, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    .line 8
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v7

    .line 9
    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v8

    .line 10
    iget-object v9, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object v10, v9, Ljoa/zipper/editor/text/TextView;->b:Landroid/graphics/Rect;

    if-nez v10, :cond_3f

    .line 11
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    iput-object v10, v9, Ljoa/zipper/editor/text/TextView;->b:Landroid/graphics/Rect;

    .line 12
    :cond_3f
    iget-object v9, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object v9, v9, Ljoa/zipper/editor/text/TextView;->b:Landroid/graphics/Rect;

    add-int/2addr v4, v2

    .line 13
    iput v4, v9, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, v2

    .line 14
    iput v0, v9, Landroid/graphics/Rect;->top:I

    sub-int/2addr v7, v5

    .line 15
    iput v7, v9, Landroid/graphics/Rect;->right:I

    sub-int/2addr v8, v3

    .line 16
    iput v8, v9, Landroid/graphics/Rect;->bottom:I

    .line 17
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_89

    const/4 v3, 0x0

    .line 18
    invoke-interface {v0, v6, v9, v3}, Landroid/view/ViewParent;->getChildVisibleRect(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Point;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto :goto_89

    .line 19
    :cond_5d
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object v0, v0, Ljoa/zipper/editor/text/TextView;->a:[I

    .line 20
    invoke-virtual {v6, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 21
    aget v3, v0, v2

    iget v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->d:I

    add-int/2addr v3, v4

    iget v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->j:F

    float-to-int v4, v4

    add-int/2addr v3, v4

    .line 22
    aget v0, v0, v1

    iget v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->e:I

    add-int/2addr v0, v4

    iget v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->k:F

    float-to-int v4, v4

    add-int/2addr v0, v4

    .line 23
    iget v4, v9, Landroid/graphics/Rect;->left:I

    if-lt v3, v4, :cond_87

    iget v4, v9, Landroid/graphics/Rect;->right:I

    if-gt v3, v4, :cond_87

    iget v3, v9, Landroid/graphics/Rect;->top:I

    if-lt v0, v3, :cond_87

    iget v3, v9, Landroid/graphics/Rect;->bottom:I

    if-gt v0, v3, :cond_87

    goto :goto_88

    :cond_87
    const/4 v1, 0x0

    :goto_88
    return v1

    :cond_89
    :goto_89
    return v2
.end method


# virtual methods
.method a(IZ)V
    .registers 9

    .line 41
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 42
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 43
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {v2}, Ljoa/zipper/editor/text/TextView;->b(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/Layout;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v2

    .line 44
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {v3}, Ljoa/zipper/editor/text/TextView;->b(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/Layout;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v3

    .line 45
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {v4}, Ljoa/zipper/editor/text/TextView;->b(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/Layout;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v2

    .line 46
    invoke-static {}, Ljoa/zipper/editor/text/TextView;->h()Landroid/graphics/Rect;

    move-result-object v4

    .line 47
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {v5}, Ljoa/zipper/editor/text/TextView;->b(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/Layout;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result p1

    iget v5, p0, Ljoa/zipper/editor/text/TextView$HandleView;->j:F

    sub-float/2addr p1, v5

    float-to-int p1, p1

    iget-object v5, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    .line 48
    invoke-static {v5}, Ljoa/zipper/editor/text/TextView;->i(Ljoa/zipper/editor/text/TextView;)I

    move-result v5

    add-int/2addr p1, v5

    iget-object v5, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {v5}, Ljoa/zipper/editor/text/TextView;->h(Ljoa/zipper/editor/text/TextView;)I

    move-result v5

    add-int/2addr p1, v5

    iput p1, v4, Landroid/graphics/Rect;->left:I

    if-eqz p2, :cond_4f

    goto :goto_53

    .line 49
    :cond_4f
    iget p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->l:I

    sub-int v2, v3, p1

    :goto_53
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->k(Ljoa/zipper/editor/text/TextView;)I

    move-result p1

    add-int/2addr v2, p1

    iput v2, v4, Landroid/graphics/Rect;->top:I

    .line 50
    iget p1, v4, Landroid/graphics/Rect;->left:I

    add-int/2addr p1, v0

    iput p1, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v1

    .line 51
    iput v2, v4, Landroid/graphics/Rect;->bottom:I

    .line 52
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1, v4}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView;Landroid/graphics/Rect;)V

    .line 53
    iget p1, v4, Landroid/graphics/Rect;->left:I

    iget p2, v4, Landroid/graphics/Rect;->top:I

    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/TextView$HandleView;->a(II)V

    return-void
.end method

.method public hide()V
    .registers 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->g:Z

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->c:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method public isDragging()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->g:Z

    return v0
.end method

.method public isShowing()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->c:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    iget v1, p0, Landroid/view/View;->mRight:I

    iget v2, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v1, v2

    iget v2, p0, Landroid/view/View;->mBottom:I

    iget v3, p0, Landroid/view/View;->mTop:I

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 2
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->a:Z

    if-eqz v0, :cond_35

    .line 3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v0, 0x43340000    # 180.0f

    .line 4
    iget v1, p0, Landroid/view/View;->mRight:I

    iget v2, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Landroid/view/View;->mBottom:I

    iget v3, p0, Landroid/view/View;->mTop:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 6
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_3a

    .line 7
    :cond_35
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :goto_3a
    return-void
.end method

.method public onMeasure(II)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    iget-object p2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    .line 2
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    .line 3
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_48

    if-eq v0, v2, :cond_45

    const/4 v3, 0x2

    if-eq v0, v3, :cond_13

    const/4 p1, 0x3

    if-eq v0, p1, :cond_45

    goto :goto_6d

    .line 2
    :cond_13
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    .line 3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    .line 4
    iget v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->h:F

    sub-float/2addr v0, v1

    iget v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->j:F

    add-float/2addr v0, v1

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    invoke-static {v1}, Ljoa/zipper/editor/text/TextView;->h(Ljoa/zipper/editor/text/TextView;)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 5
    iget v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->i:F

    sub-float/2addr p1, v1

    iget v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->k:F

    add-float/2addr p1, v1

    iget v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->m:F

    add-float/2addr p1, v1

    .line 6
    :try_start_32
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->f:Ljoa/zipper/editor/text/TextView$CursorController;

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-interface {v1, p0, v0, p1}, Ljoa/zipper/editor/text/TextView$CursorController;->updatePosition(Ljoa/zipper/editor/text/TextView$HandleView;II)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_3f} :catch_40

    goto :goto_6d

    :catch_40
    move-exception p1

    .line 7
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    goto :goto_6d

    .line 8
    :cond_45
    iput-boolean v1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->g:Z

    goto :goto_6d

    .line 9
    :cond_48
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    .line 10
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    .line 11
    iget v3, p0, Ljoa/zipper/editor/text/TextView$HandleView;->d:I

    int-to-float v3, v3

    sub-float/2addr v0, v3

    iput v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->h:F

    .line 12
    iget v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->e:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->i:F

    .line 13
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object v0, p1, Ljoa/zipper/editor/text/TextView;->a:[I

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 15
    aget p1, v0, v1

    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->n:I

    .line 16
    aget p1, v0, v2

    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->o:I

    .line 17
    iput-boolean v2, p0, Ljoa/zipper/editor/text/TextView$HandleView;->g:Z

    :goto_6d
    return v2
.end method

.method public setOrientation(I)V
    .registers 5

    if-eqz p1, :cond_4e

    const/4 v0, 0x2

    if-eq p1, v0, :cond_29

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object v1, p1, Ljoa/zipper/editor/text/TextView;->I:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_1a

    .line 2
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08019b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p1, Ljoa/zipper/editor/text/TextView;->I:Landroid/graphics/drawable/Drawable;

    .line 3
    :cond_1a
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object p1, p1, Ljoa/zipper/editor/text/TextView;->I:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    .line 4
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    .line 5
    div-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->j:F

    goto :goto_74

    .line 6
    :cond_29
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object v0, p1, Ljoa/zipper/editor/text/TextView;->H:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_3e

    .line 7
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08019c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p1, Ljoa/zipper/editor/text/TextView;->H:Landroid/graphics/drawable/Drawable;

    .line 8
    :cond_3e
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object p1, p1, Ljoa/zipper/editor/text/TextView;->H:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    .line 9
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    .line 10
    div-int/lit8 p1, p1, 0x4

    int-to-float p1, p1

    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->j:F

    goto :goto_74

    .line 11
    :cond_4e
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object v0, p1, Ljoa/zipper/editor/text/TextView;->G:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_63

    .line 12
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08019a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p1, Ljoa/zipper/editor/text/TextView;->G:Landroid/graphics/drawable/Drawable;

    .line 13
    :cond_63
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object p1, p1, Ljoa/zipper/editor/text/TextView;->G:Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    .line 14
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    mul-int/lit8 p1, p1, 0x3

    .line 15
    div-int/lit8 p1, p1, 0x4

    int-to-float p1, p1

    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->j:F

    .line 16
    :goto_74
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    neg-int v0, p1

    int-to-float v0, v0

    const v1, 0x3e99999a    # 0.3f

    mul-float v0, v0, v1

    .line 17
    iput v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->m:F

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->k:F

    .line 19
    iput p1, p0, Ljoa/zipper/editor/text/TextView$HandleView;->l:I

    .line 20
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public show()V
    .registers 7

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView$HandleView;->a()Z

    move-result v0

    if-nez v0, :cond_a

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$HandleView;->hide()V

    return-void

    .line 3
    :cond_a
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->c:Landroid/widget/PopupWindow;

    invoke-virtual {v0, p0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->a:[I

    .line 5
    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v0, 0x0

    .line 6
    aget v2, v1, v0

    iget v3, p0, Ljoa/zipper/editor/text/TextView$HandleView;->d:I

    add-int/2addr v2, v3

    aput v2, v1, v0

    const/4 v2, 0x1

    .line 7
    aget v3, v1, v2

    iget v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->e:I

    add-int/2addr v3, v4

    aput v3, v1, v2

    .line 8
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView$HandleView;->c:Landroid/widget/PopupWindow;

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView$HandleView;->p:Ljoa/zipper/editor/text/TextView;

    aget v5, v1, v0

    aget v1, v1, v2

    invoke-virtual {v3, v4, v0, v5, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    return-void
.end method
