.class public Ljoa/zipper/editor/control/alphavalue/AlphaView;
.super Ljoa/zipper/editor/control/alphavalue/SliderViewBase;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/control/alphavalue/a;


# instance fields
.field private k:Ljoa/zipper/editor/control/alphavalue/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/control/alphavalue/AlphaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 2
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 3
    new-instance p1, Ljoa/zipper/editor/control/alphavalue/b;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljoa/zipper/editor/control/alphavalue/b;-><init>(I)V

    iput-object p1, p0, Ljoa/zipper/editor/control/alphavalue/AlphaView;->k:Ljoa/zipper/editor/control/alphavalue/b;

    return-void
.end method


# virtual methods
.method protected a(F)I
    .registers 4

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/AlphaView;->k:Ljoa/zipper/editor/control/alphavalue/b;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/alphavalue/b;->c()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    mul-float p1, p1, v0

    add-float/2addr p1, v1

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_15

    const/high16 p1, -0x1000000

    goto :goto_16

    :cond_15
    const/4 p1, -0x1

    :goto_16
    return p1
.end method

.method protected a(II)Landroid/graphics/Bitmap;
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-le p1, p2, :cond_6

    const/4 v2, 0x1

    goto :goto_7

    :cond_6
    const/4 v2, 0x0

    .line 5
    :goto_7
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 6
    iget-object v4, p0, Ljoa/zipper/editor/control/alphavalue/AlphaView;->k:Ljoa/zipper/editor/control/alphavalue/b;

    invoke-virtual {v4}, Ljoa/zipper/editor/control/alphavalue/b;->b()I

    move-result v4

    .line 7
    new-array v5, v3, [I

    :goto_13
    if-ge v0, v3, :cond_32

    if-eqz v2, :cond_1b

    int-to-float v6, v0

    int-to-float v7, v3

    div-float/2addr v6, v7

    goto :goto_21

    :cond_1b
    const/high16 v6, 0x3f800000    # 1.0f

    int-to-float v7, v0

    int-to-float v8, v3

    div-float/2addr v7, v8

    sub-float/2addr v6, v7

    :goto_21
    const v7, 0xffffff

    and-int/2addr v7, v4

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float v6, v6, v8

    float-to-int v6, v6

    shl-int/lit8 v6, v6, 0x18

    or-int/2addr v6, v7

    .line 8
    aput v6, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_32
    if-eqz v2, :cond_35

    goto :goto_36

    :cond_35
    const/4 p1, 0x1

    :goto_36
    if-eqz v2, :cond_39

    const/4 p2, 0x1

    .line 9
    :cond_39
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljoa/zipper/editor/control/alphavalue/b;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/control/alphavalue/b;->a()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->setPos(F)V

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/control/alphavalue/SliderViewBase;->a()V

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected b(F)V
    .registers 4

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/AlphaView;->k:Ljoa/zipper/editor/control/alphavalue/b;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1, p0}, Ljoa/zipper/editor/control/alphavalue/b;->a(ILjoa/zipper/editor/control/alphavalue/a;)V

    return-void
.end method

.method public b(Ljoa/zipper/editor/control/alphavalue/b;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/alphavalue/AlphaView;->k:Ljoa/zipper/editor/control/alphavalue/b;

    .line 2
    invoke-virtual {p1, p0}, Ljoa/zipper/editor/control/alphavalue/b;->a(Ljoa/zipper/editor/control/alphavalue/a;)V

    return-void
.end method
