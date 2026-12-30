.class Ljoa/zipper/editor/ActivityPicker$b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/ActivityPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field private final a:I

.field private final b:I

.field private final c:Landroid/util/DisplayMetrics;

.field private final d:Landroid/graphics/Rect;

.field private final e:Landroid/graphics/Canvas;


# direct methods
.method public constructor <init>(IILandroid/util/DisplayMetrics;)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/ActivityPicker$b;->d:Landroid/graphics/Rect;

    .line 3
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/ActivityPicker$b;->e:Landroid/graphics/Canvas;

    .line 4
    new-instance v1, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v2, 0x4

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 5
    iput-object p3, p0, Ljoa/zipper/editor/ActivityPicker$b;->c:Landroid/util/DisplayMetrics;

    .line 6
    iput p1, p0, Ljoa/zipper/editor/ActivityPicker$b;->a:I

    .line 7
    iput p2, p0, Ljoa/zipper/editor/ActivityPicker$b;->b:I

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 10

    .line 1
    iget v0, p0, Ljoa/zipper/editor/ActivityPicker$b;->a:I

    .line 2
    iget v1, p0, Ljoa/zipper/editor/ActivityPicker$b;->b:I

    if-nez p1, :cond_c

    .line 3
    new-instance p1, Ljoa/zipper/editor/ActivityPicker$a;

    invoke-direct {p1, v0, v1}, Ljoa/zipper/editor/ActivityPicker$a;-><init>(II)V

    return-object p1

    .line 4
    :cond_c
    :try_start_c
    instance-of v2, p1, Landroid/graphics/drawable/PaintDrawable;

    if-eqz v2, :cond_1a

    .line 5
    move-object v2, p1

    check-cast v2, Landroid/graphics/drawable/PaintDrawable;

    .line 6
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/PaintDrawable;->setIntrinsicWidth(I)V

    .line 7
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/PaintDrawable;->setIntrinsicHeight(I)V

    goto :goto_30

    .line 8
    :cond_1a
    instance-of v2, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_30

    .line 9
    move-object v2, p1

    check-cast v2, Landroid/graphics/drawable/BitmapDrawable;

    .line 10
    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    .line 11
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getDensity()I

    move-result v3

    if-nez v3, :cond_30

    .line 12
    iget-object v3, p0, Ljoa/zipper/editor/ActivityPicker$b;->c:Landroid/util/DisplayMetrics;

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/BitmapDrawable;->setTargetDensity(Landroid/util/DisplayMetrics;)V

    .line 13
    :cond_30
    :goto_30
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 14
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    if-lez v2, :cond_d7

    if-lez v3, :cond_d7

    if-lt v0, v2, :cond_7d

    if-ge v1, v3, :cond_41

    goto :goto_7d

    :cond_41
    if-ge v2, v0, :cond_d7

    if-ge v3, v1, :cond_d7

    .line 15
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 16
    iget v5, p0, Ljoa/zipper/editor/ActivityPicker$b;->a:I

    iget v6, p0, Ljoa/zipper/editor/ActivityPicker$b;->b:I

    invoke-static {v5, v6, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 17
    iget-object v5, p0, Ljoa/zipper/editor/ActivityPicker$b;->e:Landroid/graphics/Canvas;

    .line 18
    invoke-virtual {v5, v4}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 19
    iget-object v6, p0, Ljoa/zipper/editor/ActivityPicker$b;->d:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    sub-int v6, v0, v2

    .line 20
    div-int/lit8 v6, v6, 0x2

    sub-int v7, v1, v3

    .line 21
    div-int/lit8 v7, v7, 0x2

    add-int/2addr v2, v6

    add-int/2addr v3, v7

    .line 22
    invoke-virtual {p1, v6, v7, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 23
    invoke-virtual {p1, v5}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 24
    iget-object v2, p0, Ljoa/zipper/editor/ActivityPicker$b;->d:Landroid/graphics/Rect;

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 25
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    .line 26
    iget-object v2, p0, Ljoa/zipper/editor/ActivityPicker$b;->c:Landroid/util/DisplayMetrics;

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/BitmapDrawable;->setTargetDensity(Landroid/util/DisplayMetrics;)V

    goto :goto_d7

    :cond_7d
    :goto_7d
    int-to-float v4, v2

    int-to-float v5, v3

    div-float/2addr v4, v5

    if-le v2, v3, :cond_86

    int-to-float v1, v0

    div-float/2addr v1, v4

    float-to-int v1, v1

    goto :goto_8c

    :cond_86
    if-le v3, v2, :cond_8c

    int-to-float v0, v1

    mul-float v0, v0, v4

    float-to-int v0, v0

    .line 27
    :cond_8c
    :goto_8c
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_96

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_98

    :cond_96
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 28
    :goto_98
    iget v3, p0, Ljoa/zipper/editor/ActivityPicker$b;->a:I

    iget v4, p0, Ljoa/zipper/editor/ActivityPicker$b;->b:I

    invoke-static {v3, v4, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 29
    iget-object v3, p0, Ljoa/zipper/editor/ActivityPicker$b;->e:Landroid/graphics/Canvas;

    .line 30
    invoke-virtual {v3, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 31
    iget-object v4, p0, Ljoa/zipper/editor/ActivityPicker$b;->d:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 32
    iget v4, p0, Ljoa/zipper/editor/ActivityPicker$b;->a:I

    sub-int/2addr v4, v0

    div-int/lit8 v4, v4, 0x2

    .line 33
    iget v5, p0, Ljoa/zipper/editor/ActivityPicker$b;->b:I

    sub-int/2addr v5, v1

    div-int/lit8 v5, v5, 0x2

    add-int v6, v4, v0

    add-int v7, v5, v1

    .line 34
    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 35
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 36
    iget-object v3, p0, Ljoa/zipper/editor/ActivityPicker$b;->d:Landroid/graphics/Rect;

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 37
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    .line 38
    iget-object v2, p0, Ljoa/zipper/editor/ActivityPicker$b;->c:Landroid/util/DisplayMetrics;

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/BitmapDrawable;->setTargetDensity(Landroid/util/DisplayMetrics;)V
    :try_end_d1
    .catchall {:try_start_c .. :try_end_d1} :catchall_d2

    goto :goto_d7

    .line 39
    :catchall_d2
    new-instance p1, Ljoa/zipper/editor/ActivityPicker$a;

    invoke-direct {p1, v0, v1}, Ljoa/zipper/editor/ActivityPicker$a;-><init>(II)V

    :cond_d7
    :goto_d7
    return-object p1
.end method
