.class public abstract Ljoa/zipper/editor/control/alphavalue/SliderViewBase;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field private final a:Landroid/graphics/Paint;

.field private final b:Landroid/graphics/Paint;

.field private final c:Landroid/graphics/Rect;

.field private d:I

.field private e:I

.field private final f:Landroid/graphics/Path;

.field private g:Landroid/graphics/Bitmap;

.field private final h:Landroid/graphics/Path;

.field private final i:Landroid/graphics/Paint;

.field private j:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->c:Landroid/graphics/Rect;

    .line 3
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->b(Landroid/content/Context;)Landroid/graphics/Paint;

    move-result-object p2

    iput-object p2, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->b:Landroid/graphics/Paint;

    .line 4
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a(Landroid/content/Context;)Landroid/graphics/Paint;

    move-result-object p2

    iput-object p2, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a:Landroid/graphics/Paint;

    .line 5
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a(Landroid/content/Context;)Landroid/graphics/Paint;

    move-result-object p2

    iput-object p2, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->i:Landroid/graphics/Paint;

    .line 6
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->c(Landroid/content/Context;)Landroid/graphics/Path;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->h:Landroid/graphics/Path;

    .line 7
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->f:Landroid/graphics/Path;

    return-void
.end method

.method private a(FF)F
    .registers 5

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->b()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_d

    iget p2, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->d:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    goto :goto_13

    :cond_d
    iget p1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->e:I

    int-to-float p1, p1

    div-float/2addr p2, p1

    sub-float p1, v1, p2

    :goto_13
    const/4 p2, 0x0

    .line 5
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private b(Landroid/content/Context;)Landroid/graphics/Paint;
    .registers 6

    .line 2
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800dd

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 4
    new-instance v2, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, v1, v3, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v1, 0x3fc00000    # 1.5f

    .line 5
    invoke-static {p1, v1}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 6
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, 0x1

    .line 7
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-object v0
.end method

.method private b()Z
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->d:I

    iget v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->e:I

    if-le v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private c(Landroid/content/Context;)Landroid/graphics/Path;
    .registers 5

    .line 2
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/high16 v1, 0x40e00000    # 7.0f

    .line 3
    invoke-static {p1, v1}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result p1

    .line 4
    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, p1, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-object v0
.end method

.method private c()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->i:Landroid/graphics/Paint;

    iget v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->j:F

    invoke-virtual {p0, v1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected abstract a(F)I
.end method

.method protected abstract a(II)Landroid/graphics/Bitmap;
.end method

.method public a(Landroid/content/Context;)Landroid/graphics/Paint;
    .registers 4

    .line 6
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const v1, -0x7f7f80

    .line 7
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x3fc00000    # 1.5f

    .line 8
    invoke-static {p1, v1}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 9
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, 0x1

    .line 10
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-object v0
.end method

.method protected a()V
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->d:I

    if-lez v0, :cond_11

    iget v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->e:I

    if-lez v1, :cond_11

    .line 2
    invoke-virtual {p0, v0, v1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a(II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->g:Landroid/graphics/Bitmap;

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->c()V

    :cond_11
    return-void
.end method

.method protected abstract b(F)V
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->f:Landroid/graphics/Path;

    iget-object v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->g:Landroid/graphics/Bitmap;

    iget-object v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->c:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->f:Landroid/graphics/Path;

    iget-object v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 5
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 6
    invoke-direct {p0}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->b()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 7
    iget v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->d:I

    int-to-float v0, v0

    iget v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->j:F

    mul-float v0, v0, v1

    iget v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->e:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_44

    .line 8
    :cond_32
    iget v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->d:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->e:I

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->j:F

    sub-float/2addr v2, v3

    mul-float v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 9
    :goto_44
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->h:Landroid/graphics/Path;

    iget-object v1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->i:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 10
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    .line 1
    iput p1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->d:I

    .line 2
    iput p2, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->e:I

    .line 3
    iget-object p3, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->c:Landroid/graphics/Rect;

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    .line 4
    iget-object p3, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p3

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p3, p4

    .line 5
    iget-object p4, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->f:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->reset()V

    .line 6
    iget-object p4, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->f:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    int-to-float p1, p1

    sub-float/2addr p1, p3

    int-to-float p2, p2

    sub-float/2addr p2, p3

    invoke-direct {v0, p3, p3, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object p1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p4, v0, p1}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_e

    const/4 v1, 0x2

    if-eq v0, v1, :cond_e

    .line 2
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 3
    :cond_e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a(FF)F

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->j:F

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->c()V

    .line 5
    iget p1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->j:F

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->b(F)V

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return v0
.end method

.method protected setPos(F)V
    .registers 2

    .line 1
    iput p1, p0, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->j:F

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->c()V

    return-void
.end method
