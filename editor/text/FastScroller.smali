.class Ljoa/zipper/editor/text/FastScroller;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/FastScroller$ScrollFade;
    }
.end annotation


# static fields
.field private static q:I = 0x1


# instance fields
.field private a:Landroid/graphics/drawable/Drawable;

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:Ljoa/zipper/editor/text/TextView;

.field private g:I

.field private h:Landroid/graphics/Paint;

.field private i:I

.field private j:Z

.field private k:[Ljava/lang/Object;

.field private l:Ljoa/zipper/editor/text/FastScroller$ScrollFade;

.field private m:I

.field private n:Landroid/os/Handler;

.field private o:Z

.field private p:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljoa/zipper/editor/text/TextView;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Ljoa/zipper/editor/text/FastScroller;->i:I

    .line 3
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->n:Landroid/os/Handler;

    const-wide/16 v0, 0x0

    .line 4
    iput-wide v0, p0, Ljoa/zipper/editor/text/FastScroller;->p:J

    .line 5
    iput-object p2, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    .line 6
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/FastScroller;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/text/FastScroller;)Ljoa/zipper/editor/text/TextView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    return-object p0
.end method

.method private a(F)V
    .registers 3

    .line 43
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getLineCount()I

    move-result v0

    int-to-float v0, v0

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 44
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/TextView;->moveToLine(I)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 5

    .line 8
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 9
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xe

    if-lt v1, v2, :cond_1f

    .line 10
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const v1, -0xbc5fb9

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/text/FastScroller;->a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x40a00000    # 5.0f

    .line 11
    invoke-static {p1, v0}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Ljoa/zipper/editor/text/FastScroller;->b:I

    goto :goto_29

    :cond_1f
    const v1, 0x7f08016c

    .line 12
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/text/FastScroller;->a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    .line 13
    :goto_29
    invoke-direct {p0}, Ljoa/zipper/editor/text/FastScroller;->c()V

    .line 14
    new-instance v0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/FastScroller$ScrollFade;-><init>(Ljoa/zipper/editor/text/FastScroller;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->l:Ljoa/zipper/editor/text/FastScroller$ScrollFade;

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->h:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 16
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->h:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 18
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    new-array v0, v1, [I

    const v1, 0x1010036

    const/4 v2, 0x0

    aput v1, v0, v2

    invoke-virtual {p1, v0}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 19
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->h:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 22
    iget-object p1, p0, Ljoa/zipper/editor/text/FastScroller;->h:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 23
    iput v2, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    return-void
.end method

.method private a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 2
    iput-object p2, p0, Ljoa/zipper/editor/text/FastScroller;->a:Landroid/graphics/drawable/Drawable;

    .line 3
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0xe

    if-lt p2, v0, :cond_16

    .line 4
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f07008c

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Ljoa/zipper/editor/text/FastScroller;->d:I

    goto :goto_23

    .line 5
    :cond_16
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f07008d

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Ljoa/zipper/editor/text/FastScroller;->d:I

    .line 6
    :goto_23
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f07008b

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    const/4 p1, 0x1

    .line 7
    iput-boolean p1, p0, Ljoa/zipper/editor/text/FastScroller;->o:Z

    return-void
.end method

.method private b()V
    .registers 9

    const-wide/16 v0, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 1
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 3
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    return-void
.end method

.method private c()V
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, " "

    aput-object v2, v0, v1

    .line 1
    iput-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->k:[Ljava/lang/Object;

    return-void
.end method

.method private d()Z
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-static {v0}, Landroidx/core/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method private e()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->a:Landroid/graphics/drawable/Drawable;

    const/16 v1, 0xd0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void
.end method


# virtual methods
.method a()V
    .registers 2

    const/4 v0, 0x0

    .line 24
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    return-void
.end method

.method a(IIII)V
    .registers 6

    .line 25
    iget-object p2, p0, Ljoa/zipper/editor/text/FastScroller;->a:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_e

    .line 26
    iget p3, p0, Ljoa/zipper/editor/text/FastScroller;->d:I

    sub-int p3, p1, p3

    const/4 p4, 0x0

    iget v0, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    invoke-virtual {p2, p3, p4, p1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_e
    return-void
.end method

.method a(Ljoa/zipper/editor/text/TextView;III)V
    .registers 7

    .line 27
    iget p1, p0, Ljoa/zipper/editor/text/FastScroller;->i:I

    const/4 v0, 0x0

    if-eq p1, p4, :cond_14

    if-lez p3, :cond_14

    .line 28
    iput p4, p0, Ljoa/zipper/editor/text/FastScroller;->i:I

    .line 29
    div-int p1, p4, p3

    sget v1, Ljoa/zipper/editor/text/FastScroller;->q:I

    if-lt p1, v1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    iput-boolean p1, p0, Ljoa/zipper/editor/text/FastScroller;->j:Z

    .line 30
    :cond_14
    iget-boolean p1, p0, Ljoa/zipper/editor/text/FastScroller;->j:Z

    if-nez p1, :cond_20

    .line 31
    iget p1, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    if-eqz p1, :cond_1f

    .line 32
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    :cond_1f
    return-void

    :cond_20
    sub-int/2addr p4, p3

    const/4 p1, 0x3

    if-lez p4, :cond_3f

    .line 33
    iget p3, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    if-eq p3, p1, :cond_3f

    .line 34
    iget-object p3, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result p3

    iget v1, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    sub-int/2addr p3, v1

    mul-int p3, p3, p2

    div-int/2addr p3, p4

    iput p3, p0, Ljoa/zipper/editor/text/FastScroller;->e:I

    .line 35
    iget-boolean p3, p0, Ljoa/zipper/editor/text/FastScroller;->o:Z

    if-eqz p3, :cond_3f

    .line 36
    invoke-direct {p0}, Ljoa/zipper/editor/text/FastScroller;->e()V

    .line 37
    iput-boolean v0, p0, Ljoa/zipper/editor/text/FastScroller;->o:Z

    .line 38
    :cond_3f
    iget p3, p0, Ljoa/zipper/editor/text/FastScroller;->g:I

    if-ne p2, p3, :cond_44

    return-void

    .line 39
    :cond_44
    iput p2, p0, Ljoa/zipper/editor/text/FastScroller;->g:I

    .line 40
    iget p2, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    if-eq p2, p1, :cond_57

    const/4 p1, 0x2

    .line 41
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    .line 42
    iget-object p1, p0, Ljoa/zipper/editor/text/FastScroller;->n:Landroid/os/Handler;

    iget-object p2, p0, Ljoa/zipper/editor/text/FastScroller;->l:Ljoa/zipper/editor/text/FastScroller$ScrollFade;

    const-wide/16 p3, 0x5dc

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_57
    return-void
.end method

.method a(FF)Z
    .registers 8

    .line 48
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_3d

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_3d

    .line 49
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 50
    iget v1, v0, Landroid/graphics/Rect;->left:I

    .line 51
    iget v2, v0, Landroid/graphics/Rect;->top:I

    .line 52
    iget v3, v0, Landroid/graphics/Rect;->right:I

    .line 53
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    .line 54
    iget v4, p0, Ljoa/zipper/editor/text/FastScroller;->b:I

    sub-int/2addr v1, v4

    add-int/2addr v3, v4

    if-ge v1, v3, :cond_3d

    if-ge v2, v0, :cond_3d

    int-to-float v1, v1

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_3d

    int-to-float v1, v3

    cmpg-float p1, p1, v1

    if-gez p1, :cond_3d

    int-to-float p1, v2

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_3d

    int-to-float p1, v0

    cmpg-float p1, p2, p1

    if-gez p1, :cond_3d

    const-string p1, "chinyh"

    const-string p2, "isPointInside"

    .line 55
    invoke-static {p1, p2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_3d
    const/4 p1, 0x0

    return p1
.end method

.method a(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 45
    iget v0, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    if-lez v0, :cond_1e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1e

    .line 46
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, v0, p1}, Ljoa/zipper/editor/text/FastScroller;->a(FF)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x3

    .line 47
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method b(Landroid/view/MotionEvent;)Z
    .registers 13

    .line 4
    iget v0, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 5
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-nez v0, :cond_2a

    .line 6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, v0, p1}, Ljoa/zipper/editor/text/FastScroller;->a(FF)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 7
    invoke-virtual {p0, v2}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/text/FastScroller;->k:[Ljava/lang/Object;

    if-nez p1, :cond_26

    .line 9
    invoke-direct {p0}, Ljoa/zipper/editor/text/FastScroller;->c()V

    .line 10
    :cond_26
    invoke-direct {p0}, Ljoa/zipper/editor/text/FastScroller;->b()V

    return v3

    :cond_2a
    const/4 v4, 0x2

    if-ne v0, v3, :cond_43

    .line 11
    iget p1, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    if-ne p1, v2, :cond_8a

    .line 12
    invoke-virtual {p0, v4}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    .line 13
    iget-object p1, p0, Ljoa/zipper/editor/text/FastScroller;->n:Landroid/os/Handler;

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->l:Ljoa/zipper/editor/text/FastScroller$ScrollFade;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->l:Ljoa/zipper/editor/text/FastScroller$ScrollFade;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v3

    :cond_43
    if-ne v0, v4, :cond_8a

    .line 16
    iget v0, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    if-ne v0, v2, :cond_8a

    .line 17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 18
    iget-wide v7, p0, Ljoa/zipper/editor/text/FastScroller;->p:J

    sub-long v7, v5, v7

    const-wide/16 v9, 0x1e

    cmp-long v0, v7, v9

    if-lez v0, :cond_89

    .line 19
    iput-wide v5, p0, Ljoa/zipper/editor/text/FastScroller;->p:J

    .line 20
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 21
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iget v2, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    div-int/lit8 v5, v2, 0x2

    sub-int/2addr p1, v5

    if-gez p1, :cond_6c

    goto :goto_74

    :cond_6c
    add-int v1, p1, v2

    if-le v1, v0, :cond_73

    sub-int v1, v0, v2

    goto :goto_74

    :cond_73
    move v1, p1

    .line 22
    :goto_74
    iget p1, p0, Ljoa/zipper/editor/text/FastScroller;->e:I

    sub-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-ge p1, v4, :cond_7e

    return v3

    .line 23
    :cond_7e
    iput v1, p0, Ljoa/zipper/editor/text/FastScroller;->e:I

    int-to-float p1, v1

    .line 24
    iget v1, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/FastScroller;->a(F)V

    :cond_89
    return v3

    :cond_8a
    return v1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    if-nez v0, :cond_5

    return-void

    .line 2
    :cond_5
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/text/FastScroller;->l:Ljoa/zipper/editor/text/FastScroller$ScrollFade;

    .line 5
    iget-object v3, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v3}, Landroid/view/View;->getScrollX()I

    move-result v3

    const/4 v4, -0x1

    .line 6
    iget v5, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    const/4 v6, 0x4

    if-ne v5, v6, :cond_37

    .line 7
    invoke-virtual {v2}, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->a()I

    move-result v4

    const/16 v2, 0x68

    if-ge v4, v2, :cond_2e

    .line 8
    iget-object v2, p0, Ljoa/zipper/editor/text/FastScroller;->a:Landroid/graphics/drawable/Drawable;

    mul-int/lit8 v5, v4, 0x2

    invoke-virtual {v2, v5}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 9
    :cond_2e
    iget v2, p0, Ljoa/zipper/editor/text/FastScroller;->d:I

    mul-int v2, v2, v4

    div-int/lit16 v2, v2, 0xd0

    const/4 v2, 0x1

    .line 10
    iput-boolean v2, p0, Ljoa/zipper/editor/text/FastScroller;->o:Z

    :cond_37
    int-to-float v2, v3

    int-to-float v5, v0

    .line 11
    invoke-virtual {p1, v2, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 12
    iget-object v2, p0, Ljoa/zipper/editor/text/FastScroller;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    neg-int v2, v3

    int-to-float v2, v2

    neg-int v3, v0

    int-to-float v3, v3

    .line 13
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    if-nez v4, :cond_4f

    const/4 p1, 0x0

    .line 14
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    goto :goto_5b

    .line 15
    :cond_4f
    iget-object p1, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    iget v2, p0, Ljoa/zipper/editor/text/FastScroller;->d:I

    sub-int v2, v1, v2

    iget v3, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    add-int/2addr v3, v0

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/view/View;->invalidate(IIII)V

    :goto_5b
    return-void
.end method

.method public getState()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    return v0
.end method

.method public setState(I)V
    .registers 7

    if-eqz p1, :cond_30

    const/4 v0, 0x2

    if-eq p1, v0, :cond_21

    const/4 v0, 0x3

    if-eq p1, v0, :cond_28

    const/4 v0, 0x4

    if-eq p1, v0, :cond_c

    goto :goto_3c

    .line 1
    :cond_c
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    iget v2, p0, Ljoa/zipper/editor/text/FastScroller;->d:I

    sub-int v2, v0, v2

    iget v3, p0, Ljoa/zipper/editor/text/FastScroller;->e:I

    iget v4, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    add-int/2addr v4, v3

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/view/View;->invalidate(IIII)V

    goto :goto_3c

    .line 3
    :cond_21
    iget v1, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    if-eq v1, v0, :cond_28

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/FastScroller;->e()V

    .line 5
    :cond_28
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->n:Landroid/os/Handler;

    iget-object v1, p0, Ljoa/zipper/editor/text/FastScroller;->l:Ljoa/zipper/editor/text/FastScroller$ScrollFade;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_3c

    .line 6
    :cond_30
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->n:Landroid/os/Handler;

    iget-object v1, p0, Ljoa/zipper/editor/text/FastScroller;->l:Ljoa/zipper/editor/text/FastScroller$ScrollFade;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 8
    :goto_3c
    iput p1, p0, Ljoa/zipper/editor/text/FastScroller;->m:I

    return-void
.end method

.method public setThumbPosition(II)V
    .registers 6

    if-lez p1, :cond_f

    if-lez p2, :cond_f

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller;->a:Landroid/graphics/drawable/Drawable;

    iget v1, p0, Ljoa/zipper/editor/text/FastScroller;->d:I

    add-int/2addr v1, p1

    iget v2, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    add-int/2addr v2, p2

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_f
    return-void
.end method

.method public updateScrollPosition(II)V
    .registers 5

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/FastScroller;->c:I

    sub-int v0, p1, v0

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->computeVerticalScrollRange()I

    move-result v1

    sub-int/2addr v1, p1

    if-gtz v1, :cond_18

    const/4 p1, -0x1

    .line 4
    invoke-virtual {p0, p1, p1}, Ljoa/zipper/editor/text/FastScroller;->setThumbPosition(II)V

    return-void

    :cond_18
    int-to-float p1, p2

    int-to-float p2, v1

    div-float/2addr p1, p2

    int-to-float p2, v0

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 5
    invoke-direct {p0}, Ljoa/zipper/editor/text/FastScroller;->d()Z

    move-result p2

    if-eqz p2, :cond_27

    const/4 p2, 0x0

    goto :goto_30

    .line 6
    :cond_27
    iget-object p2, p0, Ljoa/zipper/editor/text/FastScroller;->f:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    iget v0, p0, Ljoa/zipper/editor/text/FastScroller;->d:I

    sub-int/2addr p2, v0

    .line 7
    :goto_30
    invoke-virtual {p0, p2, p1}, Ljoa/zipper/editor/text/FastScroller;->setThumbPosition(II)V

    return-void
.end method
