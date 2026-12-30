.class public Ljoa/zipper/editor/control/alphavalue/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:[F

.field private b:I

.field private final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljoa/zipper/editor/control/alphavalue/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 2
    fill-array-data v0, :array_1e

    iput-object v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->a:[F

    .line 3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->c:Ljava/util/List;

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->a:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 5
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/control/alphavalue/b;->b:I

    return-void

    :array_1e
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private b(Ljoa/zipper/editor/control/alphavalue/a;)V
    .registers 4

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljoa/zipper/editor/control/alphavalue/a;

    if-eq v1, p1, :cond_6

    .line 6
    invoke-interface {v1, p0}, Ljoa/zipper/editor/control/alphavalue/a;->a(Ljoa/zipper/editor/control/alphavalue/b;)V

    goto :goto_6

    :cond_18
    return-void
.end method


# virtual methods
.method public a(F)F
    .registers 6

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/control/alphavalue/b;->a:[F

    const/4 v2, 0x0

    aget v3, v1, v2

    aput v3, v0, v2

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    const/4 v1, 0x2

    aput p1, v0, v1

    .line 3
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    .line 4
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3e59b3d0    # 0.2126f

    mul-float v0, v0, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f371759    # 0.7152f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    const v1, 0x3d93dd98    # 0.0722f

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    const/high16 p1, 0x437f0000    # 255.0f

    div-float/2addr v0, p1

    return v0
.end method

.method public a()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->b:I

    return v0
.end method

.method public a(ILjoa/zipper/editor/control/alphavalue/a;)V
    .registers 3

    .line 6
    iput p1, p0, Ljoa/zipper/editor/control/alphavalue/b;->b:I

    .line 7
    invoke-direct {p0, p2}, Ljoa/zipper/editor/control/alphavalue/b;->b(Ljoa/zipper/editor/control/alphavalue/a;)V

    return-void
.end method

.method public a(Ljoa/zipper/editor/control/alphavalue/a;)V
    .registers 3

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b()I
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->b:I

    iget-object v1, p0, Ljoa/zipper/editor/control/alphavalue/b;->a:[F

    invoke-static {v0, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0
.end method

.method public b(ILjoa/zipper/editor/control/alphavalue/a;)V
    .registers 4

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->a:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 3
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/control/alphavalue/b;->b:I

    .line 4
    invoke-direct {p0, p2}, Ljoa/zipper/editor/control/alphavalue/b;->b(Ljoa/zipper/editor/control/alphavalue/a;)V

    return-void
.end method

.method public c()F
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/alphavalue/b;->a:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/control/alphavalue/b;->a(F)F

    move-result v0

    return v0
.end method
