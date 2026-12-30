.class public Ljoa/zipper/editor/text/BoringLayout;
.super Ljoa/zipper/editor/text/Layout;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/TextUtils$EllipsizeCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/BoringLayout$Metrics;
    }
.end annotation


# static fields
.field private static final D:Landroid/text/TextPaint;


# instance fields
.field private A:I

.field private B:I

.field private C:I

.field private t:Ljava/lang/String;

.field private u:Landroid/graphics/Paint;

.field v:I

.field w:I

.field private x:I

.field private y:I

.field private z:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/BoringLayout;->D:Landroid/text/TextPaint;

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;Z)V
    .registers 20

    move-object v10, p0

    .line 1
    invoke-direct/range {p0 .. p6}, Ljoa/zipper/editor/text/Layout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V

    move v3, p3

    .line 2
    iput v3, v10, Ljoa/zipper/editor/text/BoringLayout;->A:I

    const/4 v0, 0x0

    .line 3
    iput v0, v10, Ljoa/zipper/editor/text/BoringLayout;->B:I

    .line 4
    iput v0, v10, Ljoa/zipper/editor/text/BoringLayout;->C:I

    const/4 v9, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    .line 5
    invoke-virtual/range {v0 .. v9}, Ljoa/zipper/editor/text/BoringLayout;->a(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZLjoa/zipper/editor/text/TextUtils$TruncateAt;I)V
    .registers 22

    move-object v10, p0

    move-object/from16 v0, p9

    .line 6
    invoke-direct/range {p0 .. p6}, Ljoa/zipper/editor/text/Layout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 7
    sget-object v2, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-ne v0, v2, :cond_e

    goto :goto_15

    :cond_e
    move/from16 v0, p10

    .line 8
    iput v0, v10, Ljoa/zipper/editor/text/BoringLayout;->A:I

    move v3, p3

    const/4 v9, 0x0

    goto :goto_1e

    :cond_15
    :goto_15
    move v3, p3

    .line 9
    iput v3, v10, Ljoa/zipper/editor/text/BoringLayout;->A:I

    .line 10
    iput v1, v10, Ljoa/zipper/editor/text/BoringLayout;->B:I

    .line 11
    iput v1, v10, Ljoa/zipper/editor/text/BoringLayout;->C:I

    const/4 v0, 0x1

    const/4 v9, 0x1

    .line 12
    :goto_1e
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    move-object v0, p0

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Ljoa/zipper/editor/text/BoringLayout;->a(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZZ)V

    return-void
.end method

.method public static isBoring(Ljava/lang/CharSequence;Landroid/text/TextPaint;)Ljoa/zipper/editor/text/BoringLayout$Metrics;
    .registers 3

    const/4 v0, 0x0

    .line 1
    invoke-static {p0, p1, v0}, Ljoa/zipper/editor/text/BoringLayout;->isBoring(Ljava/lang/CharSequence;Landroid/text/TextPaint;Ljoa/zipper/editor/text/BoringLayout$Metrics;)Ljoa/zipper/editor/text/BoringLayout$Metrics;

    move-result-object p0

    return-object p0
.end method

.method public static isBoring(Ljava/lang/CharSequence;Landroid/text/TextPaint;Ljoa/zipper/editor/text/BoringLayout$Metrics;)Ljoa/zipper/editor/text/BoringLayout$Metrics;
    .registers 11

    const/16 v0, 0x1f4

    .line 2
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v0

    .line 3
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v1, :cond_32

    add-int/lit16 v4, v3, 0x1f4

    if-le v4, v1, :cond_14

    move v5, v1

    goto :goto_15

    :cond_14
    move v5, v4

    .line 4
    :goto_15
    invoke-static {p0, v3, v5, v0, v2}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    sub-int/2addr v5, v3

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v5, :cond_30

    .line 5
    aget-char v6, v0, v3

    const/16 v7, 0xa

    if-eq v6, v7, :cond_2e

    const/16 v7, 0x9

    if-eq v6, v7, :cond_2e

    const/16 v7, 0x590

    if-lt v6, v7, :cond_2b

    goto :goto_2e

    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_2e
    :goto_2e
    const/4 v1, 0x0

    goto :goto_33

    :cond_30
    move v3, v4

    goto :goto_c

    :cond_32
    const/4 v1, 0x1

    .line 6
    :goto_33
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    if-eqz v1, :cond_4d

    .line 7
    instance-of v0, p0, Landroid/text/Spanned;

    if-eqz v0, :cond_4d

    .line 8
    move-object v0, p0

    check-cast v0, Landroid/text/Spanned;

    .line 9
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const-class v4, Ljoa/zipper/editor/text/style/ParagraphStyle;

    invoke-interface {v0, v2, v3, v4}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 10
    array-length v0, v0

    if-lez v0, :cond_4d

    goto :goto_4e

    :cond_4d
    move v2, v1

    :goto_4e
    if-eqz v2, :cond_74

    if-nez p2, :cond_57

    .line 11
    new-instance p2, Ljoa/zipper/editor/text/BoringLayout$Metrics;

    invoke-direct {p2}, Ljoa/zipper/editor/text/BoringLayout$Metrics;-><init>()V

    .line 12
    :cond_57
    sget-object v6, Ljoa/zipper/editor/text/BoringLayout;->D:Landroid/text/TextPaint;

    monitor-enter v6

    .line 13
    :try_start_5a
    sget-object v1, Ljoa/zipper/editor/text/BoringLayout;->D:Landroid/text/TextPaint;

    const/4 v3, 0x0

    .line 14
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v4

    move-object v0, p1

    move-object v2, p0

    move-object v5, p2

    .line 15
    invoke-static/range {v0 .. v5}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    move-result p0

    invoke-static {p0}, Landroid/util/FloatMath;->ceil(F)F

    move-result p0

    float-to-int p0, p0

    .line 16
    monitor-exit v6
    :try_end_6e
    .catchall {:try_start_5a .. :try_end_6e} :catchall_71

    .line 17
    iput p0, p2, Ljoa/zipper/editor/text/BoringLayout$Metrics;->a:I

    return-object p2

    :catchall_71
    move-exception p0

    .line 18
    :try_start_72
    monitor-exit v6
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_71

    throw p0

    :cond_74
    const/4 p0, 0x0

    return-object p0
.end method

.method public static make(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;Z)Ljoa/zipper/editor/text/BoringLayout;
    .registers 18

    .line 1
    new-instance v9, Ljoa/zipper/editor/text/BoringLayout;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Ljoa/zipper/editor/text/BoringLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;Z)V

    return-object v9
.end method

.method public static make(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZLjoa/zipper/editor/text/TextUtils$TruncateAt;I)Ljoa/zipper/editor/text/BoringLayout;
    .registers 22

    .line 2
    new-instance v11, Ljoa/zipper/editor/text/BoringLayout;

    move-object v0, v11

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Ljoa/zipper/editor/text/BoringLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZLjoa/zipper/editor/text/TextUtils$TruncateAt;I)V

    return-object v11
.end method


# virtual methods
.method a(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZZ)V
    .registers 16

    .line 1
    instance-of p3, p1, Ljava/lang/String;

    if-eqz p3, :cond_f

    sget-object p3, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne p4, p3, :cond_f

    .line 2
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Ljoa/zipper/editor/text/BoringLayout;->t:Ljava/lang/String;

    goto :goto_12

    :cond_f
    const/4 p3, 0x0

    .line 3
    iput-object p3, p0, Ljoa/zipper/editor/text/BoringLayout;->t:Ljava/lang/String;

    .line 4
    :goto_12
    iput-object p2, p0, Ljoa/zipper/editor/text/BoringLayout;->u:Landroid/graphics/Paint;

    if-eqz p8, :cond_1b

    .line 5
    iget p3, p7, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget p4, p7, Landroid/graphics/Paint$FontMetricsInt;->top:I

    goto :goto_1f

    .line 6
    :cond_1b
    iget p3, p7, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget p4, p7, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    :goto_1f
    sub-int/2addr p3, p4

    const/high16 p4, 0x3f800000    # 1.0f

    cmpl-float p4, p5, p4

    if-nez p4, :cond_2b

    const/4 p4, 0x0

    cmpl-float p4, p6, p4

    if-eqz p4, :cond_33

    :cond_2b
    int-to-float p3, p3

    mul-float p3, p3, p5

    add-float/2addr p3, p6

    const/high16 p4, 0x3f000000    # 0.5f

    add-float/2addr p3, p4

    float-to-int p3, p3

    .line 7
    :cond_33
    iput p3, p0, Ljoa/zipper/editor/text/BoringLayout;->v:I

    if-eqz p8, :cond_3d

    .line 8
    iget p4, p7, Landroid/graphics/Paint$FontMetricsInt;->top:I

    add-int/2addr p3, p4

    iput p3, p0, Ljoa/zipper/editor/text/BoringLayout;->w:I

    goto :goto_42

    .line 9
    :cond_3d
    iget p4, p7, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    add-int/2addr p3, p4

    iput p3, p0, Ljoa/zipper/editor/text/BoringLayout;->w:I

    :goto_42
    if-eqz p9, :cond_4a

    .line 10
    iget p1, p7, Ljoa/zipper/editor/text/BoringLayout$Metrics;->a:I

    int-to-float p1, p1

    iput p1, p0, Ljoa/zipper/editor/text/BoringLayout;->z:F

    goto :goto_64

    .line 11
    :cond_4a
    sget-object p3, Ljoa/zipper/editor/text/BoringLayout;->D:Landroid/text/TextPaint;

    monitor-enter p3

    .line 12
    :try_start_4d
    sget-object v1, Ljoa/zipper/editor/text/BoringLayout;->D:Landroid/text/TextPaint;

    const/4 v3, 0x0

    .line 13
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v5, 0x0

    move-object v0, p2

    move-object v2, p1

    .line 14
    invoke-static/range {v0 .. v5}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    move-result p1

    invoke-static {p1}, Landroid/util/FloatMath;->ceil(F)F

    move-result p1

    float-to-int p1, p1

    int-to-float p1, p1

    iput p1, p0, Ljoa/zipper/editor/text/BoringLayout;->z:F

    .line 15
    monitor-exit p3
    :try_end_64
    .catchall {:try_start_4d .. :try_end_64} :catchall_75

    :goto_64
    if-eqz p8, :cond_74

    .line 16
    iget p1, p7, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iget p2, p7, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr p1, p2

    iput p1, p0, Ljoa/zipper/editor/text/BoringLayout;->x:I

    .line 17
    iget p1, p7, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget p2, p7, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    sub-int/2addr p1, p2

    iput p1, p0, Ljoa/zipper/editor/text/BoringLayout;->y:I

    :cond_74
    return-void

    :catchall_75
    move-exception p1

    .line 18
    :try_start_76
    monitor-exit p3
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_75

    throw p1
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;I)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/BoringLayout;->t:Ljava/lang/String;

    if-eqz v0, :cond_13

    if-nez p2, :cond_13

    const/4 p2, 0x0

    .line 2
    iget p3, p0, Ljoa/zipper/editor/text/BoringLayout;->v:I

    iget p4, p0, Ljoa/zipper/editor/text/BoringLayout;->w:I

    sub-int/2addr p3, p4

    int-to-float p3, p3

    iget-object p4, p0, Ljoa/zipper/editor/text/BoringLayout;->u:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p3, p4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_16

    .line 3
    :cond_13
    invoke-super {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/Layout;->draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;I)V

    :goto_16
    return-void
.end method

.method public ellipsized(II)V
    .registers 3

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/BoringLayout;->B:I

    sub-int/2addr p2, p1

    .line 2
    iput p2, p0, Ljoa/zipper/editor/text/BoringLayout;->C:I

    return-void
.end method

.method public getBottomPadding()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/BoringLayout;->y:I

    return v0
.end method

.method public getEllipsisCount(I)I
    .registers 2

    .line 1
    iget p1, p0, Ljoa/zipper/editor/text/BoringLayout;->C:I

    return p1
.end method

.method public getEllipsisStart(I)I
    .registers 2

    .line 1
    iget p1, p0, Ljoa/zipper/editor/text/BoringLayout;->B:I

    return p1
.end method

.method public getEllipsizedWidth()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/BoringLayout;->A:I

    return v0
.end method

.method public getHeight()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/BoringLayout;->v:I

    return v0
.end method

.method public getLineContainsTab(I)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public getLineCount()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getLineDescent(I)I
    .registers 2

    .line 1
    iget p1, p0, Ljoa/zipper/editor/text/BoringLayout;->w:I

    return p1
.end method

.method public final getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;
    .registers 2

    .line 1
    sget-object p1, Ljoa/zipper/editor/text/Layout;->s:Ljoa/zipper/editor/text/Layout$Directions;

    return-object p1
.end method

.method public getLineMax(I)F
    .registers 2

    .line 1
    iget p1, p0, Ljoa/zipper/editor/text/BoringLayout;->z:F

    return p1
.end method

.method public getLineStart(I)I
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    .line 1
    :cond_4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    return p1
.end method

.method public getLineTop(I)I
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    .line 1
    :cond_4
    iget p1, p0, Ljoa/zipper/editor/text/BoringLayout;->v:I

    return p1
.end method

.method public getParagraphDirection(I)I
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public getRealLine(I)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public getTopPadding()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/BoringLayout;->x:I

    return v0
.end method

.method public isRealNewLine(I)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public realLineToVirtualLine(I)I
    .registers 2

    const/4 p1, -0x1

    return p1
.end method

.method public replaceOrMake(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;Z)Ljoa/zipper/editor/text/BoringLayout;
    .registers 20

    move-object v10, p0

    .line 1
    invoke-virtual/range {p0 .. p6}, Ljoa/zipper/editor/text/Layout;->a(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V

    move v3, p3

    .line 2
    iput v3, v10, Ljoa/zipper/editor/text/BoringLayout;->A:I

    const/4 v0, 0x0

    .line 3
    iput v0, v10, Ljoa/zipper/editor/text/BoringLayout;->B:I

    .line 4
    iput v0, v10, Ljoa/zipper/editor/text/BoringLayout;->C:I

    const/4 v9, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    .line 5
    invoke-virtual/range {v0 .. v9}, Ljoa/zipper/editor/text/BoringLayout;->a(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZZ)V

    return-object v10
.end method

.method public replaceOrMake(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZLjoa/zipper/editor/text/TextUtils$TruncateAt;I)Ljoa/zipper/editor/text/BoringLayout;
    .registers 22

    move-object v10, p0

    move-object/from16 v0, p9

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 6
    sget-object v2, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-ne v0, v2, :cond_b

    goto :goto_12

    :cond_b
    move/from16 v0, p10

    .line 7
    iput v0, v10, Ljoa/zipper/editor/text/BoringLayout;->A:I

    move v3, p3

    const/4 v9, 0x0

    goto :goto_1e

    .line 8
    :cond_12
    :goto_12
    invoke-virtual/range {p0 .. p6}, Ljoa/zipper/editor/text/Layout;->a(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V

    move v3, p3

    .line 9
    iput v3, v10, Ljoa/zipper/editor/text/BoringLayout;->A:I

    .line 10
    iput v1, v10, Ljoa/zipper/editor/text/BoringLayout;->B:I

    .line 11
    iput v1, v10, Ljoa/zipper/editor/text/BoringLayout;->C:I

    const/4 v0, 0x1

    const/4 v9, 0x1

    .line 12
    :goto_1e
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    move-object v0, p0

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Ljoa/zipper/editor/text/BoringLayout;->a(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZZ)V

    return-object v10
.end method
