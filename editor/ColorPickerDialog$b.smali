.class Ljoa/zipper/editor/ColorPickerDialog$b;
.super Landroid/view/View;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/ColorPickerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field private a:Landroid/graphics/Paint;

.field private b:Landroid/graphics/Paint;

.field private c:Landroid/graphics/Paint;

.field private d:Landroid/graphics/Paint;

.field private final e:[I

.field private f:[I

.field private g:Ljoa/zipper/editor/ColorPickerDialog$c;

.field private h:Landroid/graphics/Shader;

.field private i:Landroid/graphics/Shader;

.field private j:I

.field private k:F

.field private l:Ljava/lang/String;

.field m:I

.field n:I

.field o:Z

.field private p:Z

.field private q:Z

.field private r:I

.field private s:I

.field private t:I

.field private u:F

.field private v:F

.field private w:F

.field private x:F


# direct methods
.method constructor <init>(Landroid/content/Context;Ljoa/zipper/editor/ColorPickerDialog$c;IIZ)V
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    .line 1
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 2
    iput v4, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->k:F

    const/16 v5, 0x96

    .line 3
    iput v5, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    .line 4
    iput v5, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->s:I

    const/16 v6, 0x18

    .line 5
    iput v6, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->t:I

    neg-int v7, v5

    .line 6
    div-int/lit8 v7, v7, 0x2

    int-to-float v7, v7

    iput v7, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    const/16 v7, 0x96

    .line 7
    div-int/lit8 v7, v7, 0x2

    int-to-float v7, v7

    iput v7, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    int-to-double v7, v5

    const-wide v9, 0x3ff3333333333333L    # 1.2

    .line 8
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    double-to-float v7, v7

    iput v7, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->w:F

    int-to-double v7, v5

    const-wide/high16 v11, 0x3ff8000000000000L    # 1.5

    .line 9
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v11

    double-to-float v5, v7

    iput v5, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->x:F

    move-object/from16 v5, p2

    .line 10
    iput-object v5, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->g:Ljoa/zipper/editor/ColorPickerDialog$c;

    .line 11
    iput v2, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->m:I

    .line 12
    iput v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->n:I

    .line 13
    iput-boolean v3, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->o:Z

    if-eqz v3, :cond_4d

    .line 14
    iput v2, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    goto :goto_4f

    .line 15
    :cond_4d
    iput v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    .line 16
    :goto_4f
    iget v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    invoke-direct {v0, v1}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(I)F

    move-result v1

    iput v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->k:F

    const/4 v1, 0x7

    new-array v1, v1, [I

    .line 17
    fill-array-data v1, :array_12e

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->e:[I

    const/4 v1, 0x3

    new-array v1, v1, [I

    .line 18
    fill-array-data v1, :array_140

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->f:[I

    .line 19
    new-instance v1, Landroid/graphics/SweepGradient;

    iget-object v2, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->e:[I

    const/4 v3, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->h:Landroid/graphics/Shader;

    .line 20
    new-instance v1, Landroid/graphics/LinearGradient;

    iget v14, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    const/4 v15, 0x0

    iget v2, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    const/16 v17, 0x0

    iget-object v3, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->f:[I

    const/16 v19, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v13, v1

    move/from16 v16, v2

    move-object/from16 v18, v3

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->i:Landroid/graphics/Shader;

    .line 21
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->a:Landroid/graphics/Paint;

    .line 22
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 23
    iget-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->a:Landroid/graphics/Paint;

    iget-object v3, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->h:Landroid/graphics/Shader;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 24
    iget-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->a:Landroid/graphics/Paint;

    iget v3, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->t:I

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 25
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->b:Landroid/graphics/Paint;

    .line 26
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 27
    iget-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->b:Landroid/graphics/Paint;

    iget-object v3, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->i:Landroid/graphics/Shader;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 28
    iget-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->b:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 29
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    .line 30
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 31
    iget-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    iget v3, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->m:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 32
    iget-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 33
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->d:Landroid/graphics/Paint;

    .line 34
    iget v2, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->n:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 35
    iget-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->d:Landroid/graphics/Paint;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 36
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e00a6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->l:Ljava/lang/String;

    .line 37
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070052

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    .line 38
    iput v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    .line 39
    iput v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->s:I

    .line 40
    iput v6, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->t:I

    neg-int v2, v1

    .line 41
    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iput v2, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    .line 42
    div-int/lit8 v2, v1, 0x2

    int-to-float v2, v2

    iput v2, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    int-to-double v2, v1

    .line 43
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v9

    double-to-float v2, v2

    iput v2, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->w:F

    int-to-double v1, v1

    .line 44
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v11

    double-to-float v1, v1

    iput v1, v0, Ljoa/zipper/editor/ColorPickerDialog$b;->x:F

    return-void

    :array_12e
    .array-data 4
        -0x10000
        -0xff01
        -0xffff01
        -0xff0001
        -0xff0100
        -0x100
        -0x10000
    .end array-data

    :array_140
    .array-data 4
        -0x1000000
        -0x777778
        -0x1
    .end array-data
.end method

.method private a(I)F
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 7
    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p1, 0x0

    .line 8
    aget p1, v0, p1

    return p1
.end method

.method private a(FFF)I
    .registers 8

    const/4 v0, 0x3

    new-array v0, v0, [F

    const/4 v1, 0x0

    const/high16 v2, 0x43b40000    # 360.0f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_e

    const p1, 0x43b38000    # 359.0f

    goto :goto_13

    :cond_e
    cmpg-float v2, p1, v1

    if-gez v2, :cond_13

    const/4 p1, 0x0

    :cond_13
    :goto_13
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, p2, v2

    if-lez v3, :cond_1c

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_21

    :cond_1c
    cmpg-float v3, p2, v1

    if-gez v3, :cond_21

    const/4 p2, 0x0

    :cond_21
    :goto_21
    cmpl-float v3, p3, v2

    if-lez v3, :cond_28

    const/high16 p3, 0x3f800000    # 1.0f

    goto :goto_2d

    :cond_28
    cmpg-float v2, p3, v1

    if-gez v2, :cond_2d

    const/4 p3, 0x0

    :cond_2d
    :goto_2d
    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const/4 p1, 0x2

    aput p3, v0, p1

    .line 20
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    return p1
.end method

.method private a(IIF)I
    .registers 4

    sub-int/2addr p2, p1

    int-to-float p2, p2

    mul-float p3, p3, p2

    .line 9
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr p1, p2

    return p1
.end method

.method private a([IF)I
    .registers 8

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_9

    const/4 p2, 0x0

    .line 10
    aget p1, p1, p2

    return p1

    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_15

    .line 11
    array-length p2, p1

    add-int/lit8 p2, p2, -0x1

    aget p1, p1, p2

    return p1

    .line 12
    :cond_15
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    mul-float p2, p2, v0

    float-to-int v0, p2

    int-to-float v1, v0

    sub-float/2addr p2, v1

    .line 13
    aget v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    .line 14
    aget p1, p1, v0

    .line 15
    invoke-static {v1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    invoke-direct {p0, v0, v2, p2}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(IIF)I

    move-result v0

    .line 16
    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-direct {p0, v2, v3, p2}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(IIF)I

    move-result v2

    .line 17
    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-direct {p0, v3, v4, p2}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(IIF)I

    move-result v3

    .line 18
    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-direct {p0, v1, p1, p2}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(IIF)I

    move-result p1

    .line 19
    invoke-static {v0, v2, v3, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    return p1
.end method

.method private a(Landroid/graphics/Canvas;)V
    .registers 15

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_5d

    const/16 v2, 0xa

    new-array v3, v2, [I

    .line 1
    iput-object v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->f:[I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_10
    if-ge v3, v2, :cond_2a

    .line 2
    iget-object v5, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->f:[I

    iget v6, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->k:F

    invoke-direct {p0, v6, v4, v1}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(FFF)I

    move-result v6

    aput v6, v5, v3

    float-to-double v4, v4

    const-wide v6, 0x3fb999999999999aL    # 0.1

    .line 3
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    double-to-float v4, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 4
    :cond_2a
    new-instance v2, Landroid/graphics/LinearGradient;

    iget v6, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    const/4 v7, 0x0

    iget v8, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    const/4 v9, 0x0

    iget-object v10, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->f:[I

    const/4 v11, 0x0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v5, v2

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->i:Landroid/graphics/Shader;

    .line 5
    iget-object v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->b:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 6
    iget v5, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    int-to-float v3, v2

    mul-float v3, v3, v1

    add-float v6, v5, v3

    iget v7, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    int-to-float v2, v2

    mul-float v2, v2, v1

    add-float v8, v5, v2

    iget-object v9, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->b:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v2, 0x3c23d70a    # 0.01f

    add-float/2addr v1, v2

    goto :goto_2

    :cond_5d
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 1
    iget v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    int-to-float v0, v0

    iget-object v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->a:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    .line 2
    iget v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    int-to-float v2, v1

    int-to-float v1, v1

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 3
    new-instance v1, Landroid/graphics/RectF;

    neg-float v2, v0

    invoke-direct {v1, v2, v2, v0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->a:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 4
    invoke-direct {p0, p1}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(Landroid/graphics/Canvas;)V

    .line 5
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->w:F

    iget v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    iget v4, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->x:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->l:Ljava/lang/String;

    iget v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    int-to-double v3, v1

    const-wide v5, 0x3ff6666666666666L    # 1.4

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-float v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    add-float/2addr v1, v3

    iget-object v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->d:Landroid/graphics/Paint;

    const/high16 v4, -0x3ea00000    # -14.0f

    invoke-virtual {p1, v0, v4, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 7
    iget-boolean v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->p:Z

    if-eqz v0, :cond_97

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    .line 9
    iget-object v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 10
    iget-boolean v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->q:Z

    if-eqz v1, :cond_6e

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_75

    .line 12
    :cond_6e
    iget-object v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    const/16 v3, 0x80

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 13
    :goto_75
    new-instance v1, Landroid/graphics/RectF;

    iget v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    sub-float/2addr v3, v2

    iget v4, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->w:F

    sub-float/2addr v4, v2

    iget v5, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    add-float/2addr v5, v2

    iget v6, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->x:F

    add-float/2addr v6, v2

    invoke-direct {v1, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 14
    iget-object p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 15
    iget-object p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    :cond_97
    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 1
    iget p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    mul-int/lit8 p1, p1, 0x2

    iget p2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->s:I

    int-to-double v0, p2

    const-wide v2, 0x4006666666666666L    # 2.8

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int p2, v0

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->s:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    .line 3
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 4
    iget v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    int-to-float v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x1

    cmpg-float v4, v2, v4

    if-gtz v4, :cond_47

    .line 5
    iget v4, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->t:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2f

    const/4 v2, 0x0

    const/4 v3, 0x1

    goto :goto_63

    .line 6
    :cond_2f
    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    cmpl-float v3, v0, v2

    if-ltz v3, :cond_61

    iget v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    cmpg-float v4, v0, v3

    if-gez v4, :cond_61

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_61

    cmpg-float v2, v1, v3

    if-gez v2, :cond_61

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto :goto_64

    .line 7
    :cond_47
    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_61

    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->v:F

    cmpg-float v2, v0, v2

    if-gez v2, :cond_61

    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->w:F

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_61

    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->x:F

    cmpg-float v2, v1, v2

    if-gez v2, :cond_61

    const/4 v2, 0x1

    goto :goto_62

    :cond_61
    const/4 v2, 0x0

    :goto_62
    const/4 v3, 0x0

    :goto_63
    const/4 v4, 0x0

    .line 8
    :goto_64
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_87

    if-eq p1, v6, :cond_71

    const/4 v5, 0x2

    if-eq p1, v5, :cond_92

    goto/16 :goto_110

    .line 9
    :cond_71
    iget-boolean p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->p:Z

    if-eqz p1, :cond_110

    if-eqz v2, :cond_80

    .line 10
    iget-object p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->g:Ljoa/zipper/editor/ColorPickerDialog$c;

    iget v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->n:I

    iget v1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->m:I

    invoke-interface {p1, v0, v1}, Ljoa/zipper/editor/ColorPickerDialog$c;->a(II)V

    .line 11
    :cond_80
    iput-boolean v5, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->p:Z

    .line 12
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_110

    .line 13
    :cond_87
    iput-boolean v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->p:Z

    if-eqz v2, :cond_92

    .line 14
    iput-boolean v6, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->q:Z

    .line 15
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_110

    .line 16
    :cond_92
    iget-boolean p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->p:Z

    if-eqz p1, :cond_a0

    .line 17
    iget-boolean p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->q:Z

    if-eq p1, v2, :cond_110

    .line 18
    iput-boolean v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->q:Z

    .line 19
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_110

    :cond_a0
    if-eqz v3, :cond_e0

    float-to-double v1, v1

    float-to-double v3, v0

    .line 20
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    double-to-float p1, v0

    const v0, 0x40c90fdb

    div-float/2addr p1, v0

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_b5

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p1, v0

    .line 21
    :cond_b5
    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->e:[I

    invoke-direct {p0, v0, p1}, Ljoa/zipper/editor/ColorPickerDialog$b;->a([IF)I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    .line 22
    iget-boolean v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->o:Z

    if-eqz v0, :cond_cb

    .line 23
    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 24
    iget p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    iput p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->m:I

    goto :goto_d4

    .line 25
    :cond_cb
    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 26
    iget p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    iput p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->n:I

    .line 27
    :goto_d4
    iget p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    invoke-direct {p0, p1}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(I)F

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->k:F

    .line 28
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_110

    :cond_e0
    if-eqz v4, :cond_110

    .line 29
    iget p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->k:F

    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->u:F

    sub-float/2addr v0, v2

    iget v3, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->r:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    sub-float/2addr v1, v2

    iget v2, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->s:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-direct {p0, p1, v0, v1}, Ljoa/zipper/editor/ColorPickerDialog$b;->a(FFF)I

    move-result p1

    .line 30
    iput p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    .line 31
    iget-boolean v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->o:Z

    if-eqz v0, :cond_104

    .line 32
    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->c:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 33
    iget p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    iput p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->m:I

    goto :goto_10d

    .line 34
    :cond_104
    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 35
    iget p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->j:I

    iput p1, p0, Ljoa/zipper/editor/ColorPickerDialog$b;->n:I

    .line 36
    :goto_10d
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_110
    :goto_110
    return v6
.end method
