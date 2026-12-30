.class public abstract Ljoa/zipper/editor/text/Layout;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/Layout$Alignment;,
        Ljoa/zipper/editor/text/Layout$SpannedEllipsizer;,
        Ljoa/zipper/editor/text/Layout$Ellipsizer;,
        Ljoa/zipper/editor/text/Layout$Directions;
    }
.end annotation


# static fields
.field protected static final m:[Ljoa/zipper/editor/text/style/ParagraphStyle;

.field static final n:Ljoa/zipper/editor/text/EmojiFactoryWrapper;

.field static final o:I

.field static final p:I

.field protected static q:Landroid/graphics/Rect;

.field private static r:I

.field static final s:Ljoa/zipper/editor/text/Layout$Directions;


# instance fields
.field protected a:Z

.field private b:Landroid/graphics/RectF;

.field private c:F

.field protected d:Ljava/lang/CharSequence;

.field protected e:Landroid/text/TextPaint;

.field f:Landroid/text/TextPaint;

.field protected g:I

.field protected h:Ljoa/zipper/editor/text/Layout$Alignment;

.field private i:F

.field private j:F

.field protected k:Z

.field protected l:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 1
    const-class v0, Ljoa/zipper/editor/text/style/ParagraphStyle;

    .line 2
    invoke-static {v0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->emptyArray(Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/style/ParagraphStyle;

    sput-object v0, Ljoa/zipper/editor/text/Layout;->m:[Ljoa/zipper/editor/text/style/ParagraphStyle;

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/EmojiFactoryWrapper;

    invoke-direct {v0}, Ljoa/zipper/editor/text/EmojiFactoryWrapper;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/Layout;->n:Ljoa/zipper/editor/text/EmojiFactoryWrapper;

    if-eqz v0, :cond_22

    .line 4
    invoke-virtual {v0}, Ljoa/zipper/editor/text/EmojiFactoryWrapper;->getMinimumAndroidPua()I

    move-result v0

    sput v0, Ljoa/zipper/editor/text/Layout;->o:I

    .line 5
    sget-object v0, Ljoa/zipper/editor/text/Layout;->n:Ljoa/zipper/editor/text/EmojiFactoryWrapper;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EmojiFactoryWrapper;->getMaximumAndroidPua()I

    move-result v0

    sput v0, Ljoa/zipper/editor/text/Layout;->p:I

    goto :goto_27

    :cond_22
    const/4 v0, -0x1

    .line 6
    sput v0, Ljoa/zipper/editor/text/Layout;->o:I

    .line 7
    sput v0, Ljoa/zipper/editor/text/Layout;->p:I

    .line 8
    :goto_27
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/Layout;->q:Landroid/graphics/Rect;

    const/16 v0, 0x14

    .line 9
    sput v0, Ljoa/zipper/editor/text/Layout;->r:I

    .line 10
    new-instance v0, Ljoa/zipper/editor/text/Layout$Directions;

    const/4 v1, 0x1

    new-array v1, v1, [S

    const/4 v2, 0x0

    const/16 v3, 0x7fff

    aput-short v3, v1, v2

    invoke-direct {v0, v1}, Ljoa/zipper/editor/text/Layout$Directions;-><init>([S)V

    sput-object v0, Ljoa/zipper/editor/text/Layout;->s:Ljoa/zipper/editor/text/Layout$Directions;

    .line 11
    new-instance v0, Ljoa/zipper/editor/text/Layout$Directions;

    const/4 v1, 0x2

    new-array v1, v1, [S

    fill-array-data v1, :array_4e

    invoke-direct {v0, v1}, Ljoa/zipper/editor/text/Layout$Directions;-><init>([S)V

    return-void

    nop

    :array_4e
    .array-data 2
        0x0s
        0x7fffs
    .end array-data
.end method

.method protected constructor <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/text/Layout;->a:Z

    .line 3
    sget-object v0, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    iput-object v0, p0, Ljoa/zipper/editor/text/Layout;->h:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ltz p3, :cond_24

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    .line 5
    iput-object p2, p0, Ljoa/zipper/editor/text/Layout;->e:Landroid/text/TextPaint;

    .line 6
    new-instance p2, Landroid/text/TextPaint;

    invoke-direct {p2}, Landroid/text/TextPaint;-><init>()V

    iput-object p2, p0, Ljoa/zipper/editor/text/Layout;->f:Landroid/text/TextPaint;

    .line 7
    iput p3, p0, Ljoa/zipper/editor/text/Layout;->g:I

    .line 8
    iput-object p4, p0, Ljoa/zipper/editor/text/Layout;->h:Ljoa/zipper/editor/text/Layout$Alignment;

    .line 9
    iput p5, p0, Ljoa/zipper/editor/text/Layout;->i:F

    .line 10
    iput p6, p0, Ljoa/zipper/editor/text/Layout;->j:F

    .line 11
    instance-of p1, p1, Landroid/text/Spanned;

    iput-boolean p1, p0, Ljoa/zipper/editor/text/Layout;->k:Z

    return-void

    .line 12
    :cond_24
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Layout: "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " < 0"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(IZZ)F
    .registers 5

    .line 10
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 11
    invoke-direct {p0, p1, p2, p3, v0}, Ljoa/zipper/editor/text/Layout;->a(IZZI)F

    move-result p1

    return p1
.end method

.method private a(IZZI)F
    .registers 23

    move-object/from16 v0, p0

    move/from16 v1, p4

    .line 12
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v5

    .line 13
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineVisibleEnd(I)I

    move-result v14

    .line 14
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v15

    .line 15
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineContainsTab(I)Z

    move-result v16

    .line 16
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;

    move-result-object v9

    if-eqz v16, :cond_2b

    .line 17
    iget-object v2, v0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    instance-of v3, v2, Landroid/text/Spanned;

    if-eqz v3, :cond_2b

    .line 18
    check-cast v2, Landroid/text/Spanned;

    const-class v3, Ljoa/zipper/editor/text/style/TabStopSpan;

    invoke-interface {v2, v5, v14, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljoa/zipper/editor/text/style/TabStopSpan;

    goto :goto_2c

    :cond_2b
    const/4 v2, 0x0

    :goto_2c
    move-object/from16 v17, v2

    .line 19
    iget-object v2, v0, Ljoa/zipper/editor/text/Layout;->e:Landroid/text/TextPaint;

    iget-object v3, v0, Ljoa/zipper/editor/text/Layout;->f:Landroid/text/TextPaint;

    iget-object v4, v0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    move/from16 v6, p1

    move v7, v14

    move v8, v15

    move/from16 v10, p2

    move/from16 v11, p3

    move/from16 v12, v16

    move-object/from16 v13, v17

    invoke-static/range {v2 .. v13}, Ljoa/zipper/editor/text/Layout;->a(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IIIILjoa/zipper/editor/text/Layout$Directions;ZZZ[Ljava/lang/Object;)F

    move-result v2

    const/4 v3, -0x1

    move/from16 v4, p1

    if-le v4, v14, :cond_72

    if-ne v15, v3, :cond_5f

    .line 20
    iget-object v6, v0, Ljoa/zipper/editor/text/Layout;->e:Landroid/text/TextPaint;

    iget-object v7, v0, Ljoa/zipper/editor/text/Layout;->f:Landroid/text/TextPaint;

    iget-object v8, v0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    const/4 v11, 0x0

    move v9, v14

    move/from16 v10, p1

    move/from16 v12, v16

    move-object/from16 v13, v17

    invoke-static/range {v6 .. v13}, Ljoa/zipper/editor/text/Layout;->a(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;Z[Ljava/lang/Object;)F

    move-result v4

    sub-float/2addr v2, v4

    goto :goto_72

    .line 21
    :cond_5f
    iget-object v6, v0, Ljoa/zipper/editor/text/Layout;->e:Landroid/text/TextPaint;

    iget-object v7, v0, Ljoa/zipper/editor/text/Layout;->f:Landroid/text/TextPaint;

    iget-object v8, v0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    const/4 v11, 0x0

    move v9, v14

    move/from16 v10, p1

    move/from16 v12, v16

    move-object/from16 v13, v17

    invoke-static/range {v6 .. v13}, Ljoa/zipper/editor/text/Layout;->a(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;Z[Ljava/lang/Object;)F

    move-result v4

    add-float/2addr v2, v4

    .line 22
    :cond_72
    :goto_72
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphAlignment(I)Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object v4

    .line 23
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphLeft(I)I

    move-result v5

    .line 24
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphRight(I)I

    move-result v6

    .line 25
    sget-object v7, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne v4, v7, :cond_89

    if-ne v15, v3, :cond_87

    :goto_84
    int-to-float v1, v6

    :goto_85
    add-float/2addr v1, v2

    return v1

    :cond_87
    :goto_87
    int-to-float v1, v5

    goto :goto_85

    .line 26
    :cond_89
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineMax(I)F

    move-result v1

    .line 27
    sget-object v7, Ljoa/zipper/editor/text/Layout$Alignment;->b:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne v4, v7, :cond_9a

    if-ne v15, v3, :cond_97

    int-to-float v3, v5

    add-float/2addr v3, v1

    :goto_95
    add-float/2addr v3, v2

    return v3

    :cond_97
    int-to-float v3, v6

    sub-float/2addr v3, v1

    goto :goto_95

    :cond_9a
    float-to-int v1, v1

    and-int/lit8 v1, v1, -0x2

    if-ne v15, v3, :cond_a6

    sub-int v3, v6, v5

    sub-int/2addr v3, v1

    .line 28
    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v6, v3

    goto :goto_84

    :cond_a6
    sub-int/2addr v6, v5

    sub-int/2addr v6, v1

    .line 29
    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    goto :goto_87
.end method

.method private a(I[Ljava/lang/Object;Z)F
    .registers 12

    .line 30
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v3

    if-eqz p3, :cond_b

    .line 31
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result p3

    goto :goto_f

    .line 32
    :cond_b
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineVisibleEnd(I)I

    move-result p3

    :goto_f
    move v4, p3

    .line 33
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineContainsTab(I)Z

    move-result v6

    if-nez p2, :cond_26

    if-eqz v6, :cond_26

    .line 34
    iget-object p1, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    instance-of p3, p1, Landroid/text/Spanned;

    if-eqz p3, :cond_26

    .line 35
    check-cast p1, Landroid/text/Spanned;

    const-class p2, Ljoa/zipper/editor/text/style/TabStopSpan;

    invoke-interface {p1, v3, v4, p2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p2

    :cond_26
    move-object v7, p2

    .line 36
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->e:Landroid/text/TextPaint;

    iget-object v1, p0, Ljoa/zipper/editor/text/Layout;->f:Landroid/text/TextPaint;

    iget-object v2, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Ljoa/zipper/editor/text/Layout;->a(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;Z[Ljava/lang/Object;)F

    move-result p1

    return p1
.end method

.method private static a(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IIIILjoa/zipper/editor/text/Layout$Directions;ZZZ[Ljava/lang/Object;)F
    .registers 33

    move-object/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    const/4 v11, 0x0

    if-eqz p10, :cond_17

    sub-int v0, v9, v7

    .line 98
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v0

    .line 99
    invoke-static {v6, v7, v9, v0, v11}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    move-object v12, v0

    const/4 v0, 0x0

    const/4 v13, -0x1

    if-eqz p9, :cond_22

    if-ne v10, v13, :cond_22

    xor-int/lit8 v1, p8, 0x1

    goto :goto_24

    :cond_22
    move/from16 v1, p8

    :goto_24
    const/4 v2, 0x0

    const/4 v14, 0x0

    .line 100
    :goto_26
    invoke-static/range {p7 .. p7}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v3

    array-length v3, v3

    if-ge v14, v3, :cond_13f

    if-eqz p9, :cond_31

    xor-int/lit8 v1, v1, 0x1

    :cond_31
    move v15, v1

    .line 101
    invoke-static/range {p7 .. p7}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v1

    aget-short v1, v1, v14

    add-int/2addr v1, v2

    sub-int v3, v9, v7

    if-le v1, v3, :cond_3f

    move v5, v3

    goto :goto_40

    :cond_3f
    move v5, v1

    :goto_40
    if-eqz p10, :cond_44

    move v1, v2

    goto :goto_45

    :cond_44
    move v1, v5

    :goto_45
    move/from16 v16, v0

    move v4, v1

    :goto_48
    if-gt v4, v5, :cond_133

    if-eqz p10, :cond_51

    if-ge v4, v5, :cond_51

    .line 102
    aget-char v0, v12, v4

    goto :goto_52

    :cond_51
    const/4 v0, 0x0

    :goto_52
    const v1, 0xd800

    if-lt v0, v1, :cond_64

    const v1, 0xdfff

    if-gt v0, v1, :cond_64

    add-int/lit8 v1, v4, 0x1

    if-ge v1, v5, :cond_64

    .line 103
    invoke-static {v12, v4}, Ljava/lang/Character;->codePointAt([CI)I

    move-result v0

    :cond_64
    const/16 v3, 0x9

    if-eq v4, v5, :cond_70

    if-eq v0, v3, :cond_70

    move v0, v4

    move v3, v5

    move-object/from16 v4, p11

    goto/16 :goto_12c

    :cond_70
    add-int v1, v7, v4

    const/4 v0, 0x1

    if-lt v8, v1, :cond_79

    if-eqz v15, :cond_b1

    if-gt v8, v1, :cond_b1

    :cond_79
    if-ne v10, v0, :cond_95

    and-int/lit8 v17, v14, 0x1

    if-nez v17, :cond_95

    add-int v0, v7, v2

    const/4 v1, 0x0

    move-object/from16 p5, p0

    move-object/from16 p6, p1

    move-object/from16 p7, p2

    move/from16 p8, v0

    move/from16 p9, p4

    move-object/from16 p10, v1

    .line 104
    invoke-static/range {p5 .. p10}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    move-result v0

    add-float v16, v16, v0

    return v16

    :cond_95
    if-ne v10, v13, :cond_b1

    and-int/lit8 v17, v14, 0x1

    if-eqz v17, :cond_b1

    add-int v0, v7, v2

    const/4 v1, 0x0

    move-object/from16 p5, p0

    move-object/from16 p6, p1

    move-object/from16 p7, p2

    move/from16 p8, v0

    move/from16 p9, p4

    move-object/from16 p10, v1

    .line 105
    invoke-static/range {p5 .. p10}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    move-result v0

    sub-float v16, v16, v0

    return v16

    :cond_b1
    add-int v17, v7, v2

    const/16 v18, 0x0

    const/4 v2, 0x1

    move-object/from16 v0, p0

    move/from16 p8, v1

    move-object/from16 v1, p1

    const/4 v11, 0x1

    move-object/from16 v2, p2

    move/from16 v3, v17

    move/from16 v19, v4

    move/from16 v4, p8

    move/from16 v20, v5

    move-object/from16 v5, v18

    .line 106
    invoke-static/range {v0 .. v5}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    move-result v0

    move/from16 v1, p8

    if-lt v8, v1, :cond_d5

    if-eqz v15, :cond_103

    if-gt v8, v1, :cond_103

    :cond_d5
    if-ne v10, v11, :cond_ec

    const/4 v1, 0x0

    move-object/from16 p5, p0

    move-object/from16 p6, p1

    move-object/from16 p7, p2

    move/from16 p8, v17

    move/from16 p9, p4

    move-object/from16 p10, v1

    .line 107
    invoke-static/range {p5 .. p10}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    move-result v1

    sub-float/2addr v0, v1

    add-float v16, v16, v0

    return v16

    :cond_ec
    if-ne v10, v13, :cond_103

    const/4 v1, 0x0

    move-object/from16 p5, p0

    move-object/from16 p6, p1

    move-object/from16 p7, p2

    move/from16 p8, v17

    move/from16 p9, p4

    move-object/from16 p10, v1

    .line 108
    invoke-static/range {p5 .. p10}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    move-result v1

    sub-float/2addr v0, v1

    sub-float v16, v16, v0

    return v16

    :cond_103
    if-ne v10, v13, :cond_108

    sub-float v16, v16, v0

    goto :goto_10a

    :cond_108
    add-float v16, v16, v0

    :goto_10a
    move/from16 v0, v19

    move/from16 v3, v20

    if-eq v0, v3, :cond_127

    .line 109
    aget-char v2, v12, v0

    const/16 v4, 0x9

    if-ne v2, v4, :cond_127

    if-ne v8, v1, :cond_119

    return v16

    :cond_119
    int-to-float v1, v10

    mul-float v2, v16, v1

    move-object/from16 v4, p11

    .line 110
    invoke-static {v6, v7, v9, v2, v4}, Ljoa/zipper/editor/text/Layout;->a(Ljava/lang/CharSequence;IIF[Ljava/lang/Object;)F

    move-result v2

    mul-float v1, v1, v2

    move/from16 v16, v1

    goto :goto_129

    :cond_127
    move-object/from16 v4, p11

    :goto_129
    add-int/lit8 v1, v0, 0x1

    move v2, v1

    :goto_12c
    add-int/lit8 v0, v0, 0x1

    move v4, v0

    move v5, v3

    const/4 v11, 0x0

    goto/16 :goto_48

    :cond_133
    move-object/from16 v4, p11

    move v3, v5

    add-int/lit8 v14, v14, 0x1

    move v2, v3

    move v1, v15

    move/from16 v0, v16

    const/4 v11, 0x0

    goto/16 :goto_26

    :cond_13f
    if-eqz p10, :cond_144

    .line 111
    invoke-static {v12}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    :cond_144
    return v0
.end method

.method static a(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;Z[Ljava/lang/Object;)F
    .registers 27

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move-object/from16 v10, p5

    const/4 v11, 0x0

    if-eqz p6, :cond_17

    sub-int v0, v9, v8

    .line 112
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v0

    .line 113
    invoke-static {v7, v8, v9, v0, v11}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    move-object v12, v0

    sub-int v13, v9, v8

    const/4 v0, 0x0

    if-eqz v10, :cond_22

    .line 114
    iput v11, v10, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 115
    iput v11, v10, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    :cond_22
    if-eqz p6, :cond_26

    const/4 v1, 0x0

    goto :goto_27

    :cond_26
    move v1, v13

    :goto_27
    move v15, v1

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v14, 0x0

    :goto_2e
    if-gt v15, v13, :cond_c9

    if-eqz p6, :cond_37

    if-ge v15, v13, :cond_37

    .line 116
    aget-char v1, v12, v15

    goto :goto_38

    :cond_37
    const/4 v1, 0x0

    :goto_38
    const v11, 0xd800

    if-lt v1, v11, :cond_48

    const v11, 0xdfff

    if-gt v1, v11, :cond_48

    if-ge v15, v13, :cond_48

    .line 117
    invoke-static {v12, v15}, Ljava/lang/Character;->codePointAt([CI)I

    move-result v1

    :cond_48
    if-eq v15, v13, :cond_55

    const/16 v11, 0x9

    if-eq v1, v11, :cond_55

    move v1, v0

    move-object/from16 v18, v12

    move-object/from16 v0, p7

    goto/16 :goto_c1

    :cond_55
    const/4 v11, 0x0

    .line 118
    iput v11, v6, Landroid/text/TextPaint;->baselineShift:I

    add-int v16, v8, v0

    add-int v17, v8, v15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v11, v2

    move-object/from16 v2, p2

    move-object/from16 v18, v12

    move v12, v3

    move/from16 v3, v16

    move/from16 v16, v11

    move v11, v4

    move/from16 v4, v17

    move/from16 v17, v12

    move v12, v5

    move-object/from16 v5, p5

    .line 119
    invoke-static/range {v0 .. v5}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    move-result v0

    add-float/2addr v14, v0

    if-eqz v10, :cond_92

    .line 120
    iget v0, v6, Landroid/text/TextPaint;->baselineShift:I

    if-gez v0, :cond_88

    .line 121
    iget v1, v10, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    add-int/2addr v1, v0

    iput v1, v10, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 122
    iget v1, v10, Landroid/graphics/Paint$FontMetricsInt;->top:I

    add-int/2addr v1, v0

    iput v1, v10, Landroid/graphics/Paint$FontMetricsInt;->top:I

    goto :goto_92

    .line 123
    :cond_88
    iget v1, v10, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    add-int/2addr v1, v0

    iput v1, v10, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 124
    iget v1, v10, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    add-int/2addr v1, v0

    iput v1, v10, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    :cond_92
    :goto_92
    move-object/from16 v0, p7

    if-eq v15, v13, :cond_9a

    .line 125
    invoke-static {v7, v8, v9, v14, v0}, Ljoa/zipper/editor/text/Layout;->a(Ljava/lang/CharSequence;IIF[Ljava/lang/Object;)F

    move-result v14

    :cond_9a
    if-eqz v10, :cond_b8

    .line 126
    iget v5, v10, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    if-ge v5, v12, :cond_a1

    goto :goto_a2

    :cond_a1
    move v5, v12

    .line 127
    :goto_a2
    iget v4, v10, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    if-le v4, v11, :cond_a7

    goto :goto_a8

    :cond_a7
    move v4, v11

    .line 128
    :goto_a8
    iget v3, v10, Landroid/graphics/Paint$FontMetricsInt;->top:I

    move/from16 v1, v17

    if-ge v3, v1, :cond_af

    goto :goto_b0

    :cond_af
    move v3, v1

    .line 129
    :goto_b0
    iget v1, v10, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    move/from16 v2, v16

    if-le v1, v2, :cond_bf

    move v2, v1

    goto :goto_bf

    :cond_b8
    move/from16 v2, v16

    move/from16 v1, v17

    move v3, v1

    move v4, v11

    move v5, v12

    :cond_bf
    :goto_bf
    add-int/lit8 v1, v15, 0x1

    :goto_c1
    add-int/lit8 v15, v15, 0x1

    move v0, v1

    move-object/from16 v12, v18

    const/4 v11, 0x0

    goto/16 :goto_2e

    :cond_c9
    move v1, v3

    move v11, v4

    move-object/from16 v18, v12

    move v12, v5

    if-eqz v10, :cond_d8

    .line 130
    iput v12, v10, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 131
    iput v11, v10, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 132
    iput v1, v10, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 133
    iput v2, v10, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    :cond_d8
    if-eqz p6, :cond_dd

    .line 134
    invoke-static/range {v18 .. v18}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    :cond_dd
    return v14
.end method

.method static a(Ljava/lang/CharSequence;IIF[Ljava/lang/Object;)F
    .registers 8

    .line 135
    instance-of v0, p0, Landroid/text/Spanned;

    if-eqz v0, :cond_3e

    const/4 v0, 0x0

    if-nez p4, :cond_11

    .line 136
    check-cast p0, Landroid/text/Spanned;

    const-class p4, Ljoa/zipper/editor/text/style/TabStopSpan;

    invoke-interface {p0, p1, p2, p4}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p4

    const/4 p0, 0x1

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    const p1, 0x7f7fffff    # Float.MAX_VALUE

    const p2, 0x7f7fffff    # Float.MAX_VALUE

    .line 137
    :goto_18
    array-length v1, p4

    if-ge v0, v1, :cond_39

    if-nez p0, :cond_24

    .line 138
    aget-object v1, p4, v0

    instance-of v1, v1, Ljoa/zipper/editor/text/style/TabStopSpan;

    if-nez v1, :cond_24

    goto :goto_36

    .line 139
    :cond_24
    aget-object v1, p4, v0

    check-cast v1, Ljoa/zipper/editor/text/style/TabStopSpan;

    invoke-interface {v1}, Ljoa/zipper/editor/text/style/TabStopSpan;->getTabStop()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v2, v1, p2

    if-gez v2, :cond_36

    cmpl-float v2, v1, p3

    if-lez v2, :cond_36

    move p2, v1

    :cond_36
    :goto_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_39
    cmpl-float p0, p2, p1

    if-eqz p0, :cond_3e

    return p2

    .line 140
    :cond_3e
    sget p0, Ljoa/zipper/editor/text/Layout;->r:I

    int-to-float p1, p0

    add-float/2addr p3, p1

    int-to-float p1, p0

    div-float/2addr p3, p1

    float-to-int p1, p3

    mul-int p1, p1, p0

    int-to-float p0, p1

    return p0
.end method

.method private a(I)I
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 41
    :cond_4
    iget-object v1, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    .line 42
    invoke-interface {v1, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const v3, 0xdc00

    if-lt v2, v3, :cond_26

    const v3, 0xdfff

    if-gt v2, v3, :cond_26

    add-int/lit8 v2, p1, -0x1

    .line 43
    invoke-interface {v1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const v3, 0xd800

    if-lt v2, v3, :cond_26

    const v3, 0xdbff

    if-gt v2, v3, :cond_26

    add-int/lit8 p1, p1, -0x1

    .line 44
    :cond_26
    iget-boolean v2, p0, Ljoa/zipper/editor/text/Layout;->k:Z

    if-eqz v2, :cond_4b

    .line 45
    check-cast v1, Landroid/text/Spanned;

    const-class v2, Ljoa/zipper/editor/text/style/ReplacementSpan;

    invoke-interface {v1, p1, p1, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljoa/zipper/editor/text/style/ReplacementSpan;

    .line 46
    :goto_34
    array-length v3, v2

    if-ge v0, v3, :cond_4b

    .line 47
    aget-object v3, v2, v0

    invoke-interface {v1, v3}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v3

    .line 48
    aget-object v4, v2, v0

    invoke-interface {v1, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    if-ge v3, p1, :cond_48

    if-le v4, p1, :cond_48

    move p1, v3

    :cond_48
    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_4b
    return p1
.end method

.method private a(IIIIILandroid/graphics/Path;)V
    .registers 24

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 49
    invoke-virtual/range {p0 .. p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v4

    .line 50
    invoke-virtual/range {p0 .. p1}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result v5

    .line 51
    invoke-virtual/range {p0 .. p1}, Ljoa/zipper/editor/text/Layout;->getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;

    move-result-object v6

    if-le v5, v4, :cond_24

    .line 52
    iget-object v7, v0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    add-int/lit8 v8, v5, -0x1

    invoke-interface {v7, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    const/16 v8, 0xa

    if-ne v7, v8, :cond_24

    add-int/lit8 v5, v5, -0x1

    :cond_24
    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 53
    :goto_26
    invoke-static {v6}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v9

    array-length v9, v9

    if-ge v8, v9, :cond_64

    .line 54
    invoke-static {v6}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v9

    aget-short v9, v9, v8

    add-int/2addr v9, v4

    if-le v9, v5, :cond_37

    move v9, v5

    :cond_37
    if-gt v2, v9, :cond_5c

    if-lt v3, v4, :cond_5c

    .line 55
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 56
    invoke-static {v3, v9}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-eq v4, v10, :cond_5c

    .line 57
    invoke-direct {v0, v4, v7, v7, v1}, Ljoa/zipper/editor/text/Layout;->a(IZZI)F

    move-result v12

    const/4 v4, 0x1

    .line 58
    invoke-direct {v0, v10, v4, v7, v1}, Ljoa/zipper/editor/text/Layout;->a(IZZI)F

    move-result v14

    move/from16 v4, p4

    int-to-float v13, v4

    move/from16 v10, p5

    int-to-float v15, v10

    .line 59
    sget-object v16, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v11, p6

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    goto :goto_60

    :cond_5c
    move/from16 v4, p4

    move/from16 v10, p5

    :goto_60
    add-int/lit8 v8, v8, 0x1

    move v4, v9

    goto :goto_26

    :cond_64
    return-void
.end method

.method private a(III[CI)V
    .registers 11

    .line 141
    invoke-virtual {p0, p3}, Ljoa/zipper/editor/text/Layout;->getEllipsisCount(I)I

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 142
    :cond_7
    invoke-virtual {p0, p3}, Ljoa/zipper/editor/text/Layout;->getEllipsisStart(I)I

    move-result v1

    .line 143
    invoke-virtual {p0, p3}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p3

    move v2, v1

    :goto_10
    add-int v3, v1, v0

    if-ge v2, v3, :cond_29

    if-ne v2, v1, :cond_19

    const/16 v3, 0x2026

    goto :goto_1c

    :cond_19
    const v3, 0xfeff

    :goto_1c
    add-int v4, v2, p3

    if-lt v4, p1, :cond_26

    if-ge v4, p2, :cond_26

    add-int/2addr v4, p5

    sub-int/2addr v4, p1

    .line 144
    aput-char v3, p4, v4

    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_29
    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/text/Layout;III[CI)V
    .registers 6

    .line 1
    invoke-direct/range {p0 .. p5}, Ljoa/zipper/editor/text/Layout;->a(III[CI)V

    return-void
.end method

.method public static getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F
    .registers 14

    .line 2
    new-instance v8, Landroid/text/TextPaint;

    invoke-direct {v8}, Landroid/text/TextPaint;-><init>()V

    const/4 v0, 0x0

    move v3, p1

    const/4 p1, 0x0

    :goto_8
    if-gt v3, p2, :cond_28

    const/16 v0, 0xa

    .line 3
    invoke-static {p0, v0, v3, p2}, Ljoa/zipper/editor/text/TextUtils;->indexOf(Ljava/lang/CharSequence;CII)I

    move-result v0

    if-gez v0, :cond_14

    move v9, p2

    goto :goto_15

    :cond_14
    move v9, v0

    :goto_15
    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p3

    move-object v1, v8

    move-object v2, p0

    move v4, v9

    .line 4
    invoke-static/range {v0 .. v7}, Ljoa/zipper/editor/text/Layout;->a(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;Z[Ljava/lang/Object;)F

    move-result v0

    cmpl-float v1, v0, p1

    if-lez v1, :cond_25

    move p1, v0

    :cond_25
    add-int/lit8 v3, v9, 0x1

    goto :goto_8

    :cond_28
    return p1
.end method

.method public static getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F
    .registers 4

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1}, Ljoa/zipper/editor/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F

    move-result p0

    return p0
.end method

.method public static setTabSize(I)V
    .registers 1

    .line 1
    sput p0, Ljoa/zipper/editor/text/Layout;->r:I

    return-void
.end method


# virtual methods
.method protected a(III)I
    .registers 7

    .line 37
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    .line 38
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_b

    return p3

    :cond_b
    :goto_b
    if-le p3, p2, :cond_28

    add-int/lit8 p1, p3, -0x1

    .line 39
    :try_start_f
    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1
    :try_end_13
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_f .. :try_end_13} :catch_24

    const/16 v2, 0xa

    if-ne v1, v2, :cond_18

    return p1

    :cond_18
    const/16 p1, 0x20

    if-eq v1, p1, :cond_21

    const/16 p1, 0x9

    if-eq v1, p1, :cond_21

    goto :goto_28

    :cond_21
    add-int/lit8 p3, p3, -0x1

    goto :goto_b

    :catch_24
    move-exception p1

    .line 40
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_28
    :goto_28
    return p3
.end method

.method protected a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIILjoa/zipper/editor/text/Layout$Directions;FIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z[Ljava/lang/Object;Landroid/graphics/Paint;[Landroid/graphics/Path;)V
    .registers 45

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    move-object/from16 v15, p2

    move/from16 v13, p3

    move/from16 v12, p4

    move/from16 v11, p7

    move/from16 v10, p9

    move-object/from16 v9, p11

    move-object/from16 v8, p15

    if-nez p13, :cond_34

    const/4 v6, 0x0

    const/16 v16, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    move-object v11, v9

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move/from16 v13, v16

    .line 60
    invoke-static/range {v1 .. v13}, Ljoa/zipper/editor/text/Styled;->a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z)F

    return-void

    :cond_34
    sub-int v7, v12, v13

    .line 61
    invoke-static {v7}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v6

    const/4 v5, 0x0

    .line 62
    invoke-static {v15, v13, v12, v6, v5}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 63
    :goto_41
    invoke-static/range {p6 .. p6}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v3

    array-length v3, v3

    if-ge v4, v3, :cond_31d

    .line 64
    invoke-static/range {p6 .. p6}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v3

    aget-short v3, v3, v4

    add-int/2addr v3, v2

    if-le v3, v7, :cond_52

    move v3, v7

    :cond_52
    if-eqz p13, :cond_57

    move/from16 v16, v2

    goto :goto_59

    :cond_57
    move/from16 v16, v3

    :goto_59
    move/from16 v27, v16

    move/from16 v16, v1

    move/from16 v1, v27

    :goto_5f
    if-gt v1, v3, :cond_2f8

    const/16 v15, 0x9

    const/16 v17, 0x1

    if-eq v1, v3, :cond_221

    .line 65
    aget-char v5, v6, v1

    if-ne v5, v15, :cond_80

    move-object/from16 v12, p12

    move/from16 v25, v3

    move/from16 v23, v4

    move-object/from16 v20, v6

    move/from16 v19, v7

    move v15, v10

    move v8, v13

    const/16 v18, 0x0

    move-object v13, v0

    move v10, v1

    move-object v0, v9

    const/16 v9, 0x9

    goto/16 :goto_235

    :cond_80
    if-eqz v8, :cond_108

    if-eqz p13, :cond_108

    .line 66
    aget-char v5, v6, v1

    const/16 v15, 0x3000

    if-ne v5, v15, :cond_108

    add-int v5, v13, v2

    add-int v15, v13, v1

    and-int/lit8 v2, v4, 0x1

    if-eqz v2, :cond_95

    const/16 v19, 0x1

    goto :goto_97

    :cond_95
    const/16 v19, 0x0

    :goto_97
    add-float v20, v11, v16

    move v2, v1

    if-eq v15, v12, :cond_9f

    const/16 v21, 0x1

    goto :goto_a1

    :cond_9f
    const/16 v21, 0x0

    :goto_a1
    move-object/from16 v1, p1

    move v0, v2

    move-object/from16 v2, p2

    move/from16 v22, v3

    move v3, v5

    move/from16 v23, v4

    move v4, v15

    const/16 v18, 0x0

    move/from16 v5, p5

    move-object v15, v6

    move/from16 v6, v19

    move/from16 v19, v7

    move/from16 v7, v20

    move-object/from16 v20, v15

    move-object v15, v8

    move/from16 v8, p8

    move/from16 v24, v0

    move-object v0, v9

    move/from16 v9, p9

    move v15, v10

    move/from16 v10, p10

    move v14, v11

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move/from16 v13, v21

    .line 67
    invoke-static/range {v1 .. v13}, Ljoa/zipper/editor/text/Styled;->a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z)F

    move-result v1

    add-float v16, v16, v1

    const-string v1, "\u3000"

    .line 68
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float v2, v14, v16

    int-to-float v3, v15

    move v13, v14

    move-object/from16 v14, p1

    .line 69
    invoke-virtual {v14, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v2, 0x2

    .line 70
    aget-object v2, p16, v2

    move-object/from16 v12, p15

    invoke-virtual {v14, v2, v12}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    neg-float v2, v13

    sub-float v2, v2, v16

    neg-int v3, v15

    int-to-float v3, v3

    .line 71
    invoke-virtual {v14, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    add-float v16, v16, v1

    add-int/lit8 v1, v24, 0x1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v2, p5

    move-object/from16 v11, p14

    move v4, v1

    move-object v1, v12

    move v6, v13

    move-object v5, v14

    move/from16 v3, v22

    move/from16 v0, v24

    goto/16 :goto_2e0

    :cond_108
    move/from16 v24, v1

    move/from16 v22, v3

    move/from16 v23, v4

    move-object/from16 v20, v6

    move/from16 v19, v7

    move-object v12, v8

    move-object v0, v9

    move v15, v10

    move v13, v11

    const/16 v18, 0x0

    if-eqz p13, :cond_200

    .line 72
    aget-char v1, v20, v24

    const v3, 0xd800

    if-lt v1, v3, :cond_200

    aget-char v1, v20, v24

    const v3, 0xdfff

    if-gt v1, v3, :cond_200

    add-int/lit8 v11, v24, 0x1

    move/from16 v10, v22

    if-ge v11, v10, :cond_1f8

    move-object/from16 v9, v20

    move/from16 v1, v24

    .line 73
    invoke-static {v9, v1}, Ljava/lang/Character;->codePointAt([CI)I

    move-result v3

    .line 74
    sget v4, Ljoa/zipper/editor/text/Layout;->o:I

    if-lt v3, v4, :cond_1ed

    sget v4, Ljoa/zipper/editor/text/Layout;->p:I

    if-gt v3, v4, :cond_1ed

    .line 75
    sget-object v4, Ljoa/zipper/editor/text/Layout;->n:Ljoa/zipper/editor/text/EmojiFactoryWrapper;

    .line 76
    invoke-virtual {v4, v3}, Ljoa/zipper/editor/text/EmojiFactoryWrapper;->getBitmapFromAndroidPua(I)Landroid/graphics/Bitmap;

    move-result-object v8

    if-eqz v8, :cond_1ed

    move/from16 v7, p3

    add-int v3, v7, v2

    add-int v6, v7, v1

    and-int/lit8 v1, v23, 0x1

    if-eqz v1, :cond_153

    const/16 v20, 0x1

    goto :goto_155

    :cond_153
    const/16 v20, 0x0

    :goto_155
    add-float v21, v13, v16

    move/from16 v5, p4

    if-eq v6, v5, :cond_15e

    const/16 v22, 0x1

    goto :goto_160

    :cond_15e
    const/16 v22, 0x0

    :goto_160
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v4, v6

    move/from16 v5, p5

    move/from16 v24, v6

    move/from16 v6, v20

    move/from16 v7, v21

    move-object/from16 v20, v8

    move/from16 v8, p8

    move-object/from16 v21, v9

    move/from16 v9, p9

    move/from16 v25, v10

    move/from16 v10, p10

    move/from16 v26, v11

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move v14, v13

    move/from16 v13, v22

    .line 77
    invoke-static/range {v1 .. v13}, Ljoa/zipper/editor/text/Styled;->a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z)F

    move-result v1

    add-float v16, v16, v1

    move-object/from16 v13, p0

    .line 78
    iget-object v1, v13, Ljoa/zipper/editor/text/Layout;->b:Landroid/graphics/RectF;

    if-nez v1, :cond_195

    .line 79
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v13, Ljoa/zipper/editor/text/Layout;->b:Landroid/graphics/RectF;

    :cond_195
    move-object/from16 v12, p12

    .line 80
    invoke-virtual {v12, v0}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    add-int/lit8 v5, v24, 0x1

    const/4 v6, 0x0

    move-object/from16 v1, p11

    move-object/from16 v2, p12

    move-object/from16 v3, p2

    move/from16 v4, v24

    .line 81
    invoke-static/range {v1 .. v6}, Ljoa/zipper/editor/text/Styled;->measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F

    .line 82
    invoke-virtual/range {v20 .. v20}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 83
    invoke-virtual/range {p12 .. p12}, Landroid/text/TextPaint;->ascent()F

    move-result v2

    neg-float v2, v2

    div-float v1, v2, v1

    .line 84
    invoke-virtual/range {v20 .. v20}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    .line 85
    iget-object v1, v13, Ljoa/zipper/editor/text/Layout;->b:Landroid/graphics/RectF;

    add-float v4, v14, v16

    int-to-float v5, v15

    sub-float v2, v5, v2

    add-float v6, v4, v3

    invoke-virtual {v1, v4, v2, v6, v5}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v1, 0x0

    .line 86
    iget-object v2, v13, Ljoa/zipper/editor/text/Layout;->b:Landroid/graphics/RectF;

    move v11, v14

    move-object/from16 v4, v20

    move-object/from16 v14, p1

    invoke-virtual {v14, v4, v1, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    add-float v16, v16, v3

    add-int/lit8 v1, v26, 0x1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v2, p5

    move v4, v1

    move v6, v11

    move-object v5, v14

    move-object/from16 v20, v21

    move/from16 v3, v25

    move/from16 v0, v26

    move-object/from16 v11, p14

    move-object/from16 v1, p15

    goto/16 :goto_2e0

    :cond_1ed
    move-object/from16 v12, p12

    move-object/from16 v21, v9

    move/from16 v25, v10

    move v11, v13

    move-object/from16 v13, p0

    move v10, v1

    goto :goto_20b

    :cond_1f8
    move-object/from16 v12, p12

    move/from16 v25, v10

    move v11, v13

    move-object/from16 v21, v20

    goto :goto_207

    :cond_200
    move-object/from16 v12, p12

    move v11, v13

    move-object/from16 v21, v20

    move/from16 v25, v22

    :goto_207
    move/from16 v10, v24

    move-object/from16 v13, p0

    :goto_20b
    move-object/from16 v8, p2

    move/from16 v9, p3

    move-object/from16 v1, p15

    move v4, v2

    move v0, v10

    move v6, v11

    move-object v5, v14

    move-object/from16 v20, v21

    move/from16 v3, v25

    move/from16 v10, p4

    move/from16 v2, p5

    move-object/from16 v11, p14

    goto/16 :goto_2e0

    :cond_221
    move-object/from16 v12, p12

    move-object v13, v0

    move/from16 v25, v3

    move/from16 v23, v4

    move-object/from16 v20, v6

    move/from16 v19, v7

    move-object v0, v9

    move v15, v10

    const/16 v9, 0x9

    const/16 v18, 0x0

    move v10, v1

    move/from16 v8, p3

    :goto_235
    add-int v3, v8, v2

    add-int v4, v8, v10

    and-int/lit8 v1, v23, 0x1

    if-eqz v1, :cond_23f

    const/4 v6, 0x1

    goto :goto_240

    :cond_23f
    const/4 v6, 0x0

    :goto_240
    add-float v7, v11, v16

    move/from16 v5, p4

    if-ne v4, v5, :cond_24c

    if-eqz p13, :cond_249

    goto :goto_24c

    :cond_249
    const/16 v21, 0x0

    goto :goto_24e

    :cond_24c
    :goto_24c
    const/16 v21, 0x1

    :goto_24e
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v0, v5

    move/from16 v5, p5

    move v0, v8

    move/from16 v8, p8

    const/16 v0, 0x9

    move/from16 v9, p9

    move v0, v10

    move/from16 v10, p10

    move v14, v11

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move/from16 v13, v21

    .line 87
    invoke-static/range {v1 .. v13}, Ljoa/zipper/editor/text/Styled;->a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z)F

    move-result v1

    add-float v16, v16, v1

    move/from16 v3, v25

    if-eq v0, v3, :cond_2aa

    .line 88
    aget-char v1, v20, v0

    const/16 v2, 0x9

    if-ne v1, v2, :cond_2aa

    move-object/from16 v1, p15

    if-eqz v1, :cond_291

    add-float v2, v14, v16

    int-to-float v4, v15

    move-object/from16 v5, p1

    move v6, v14

    .line 89
    invoke-virtual {v5, v2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 90
    aget-object v2, p16, v18

    invoke-virtual {v5, v2, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    neg-float v2, v6

    sub-float v2, v2, v16

    neg-int v4, v15

    int-to-float v4, v4

    .line 91
    invoke-virtual {v5, v2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_294

    :cond_291
    move-object/from16 v5, p1

    move v6, v14

    :goto_294
    move/from16 v2, p5

    int-to-float v4, v2

    mul-float v7, v16, v4

    move-object/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    move-object/from16 v11, p14

    .line 92
    invoke-static {v8, v9, v10, v7, v11}, Ljoa/zipper/editor/text/Layout;->a(Ljava/lang/CharSequence;IIF[Ljava/lang/Object;)F

    move-result v7

    mul-float v4, v4, v7

    move/from16 v16, v4

    goto :goto_2b9

    :cond_2aa
    move-object/from16 v5, p1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v2, p5

    move-object/from16 v11, p14

    move-object/from16 v1, p15

    move v6, v14

    :goto_2b9
    if-eqz v1, :cond_2de

    if-ne v0, v3, :cond_2de

    .line 93
    invoke-interface/range {p2 .. p2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v10, v4, :cond_2de

    invoke-interface {v8, v10}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v7, 0xa

    if-ne v4, v7, :cond_2de

    add-float v4, v6, v16

    int-to-float v7, v15

    .line 94
    invoke-virtual {v5, v4, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 95
    aget-object v4, p16, v17

    invoke-virtual {v5, v4, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    neg-float v4, v6

    sub-float v4, v4, v16

    neg-int v7, v15

    int-to-float v7, v7

    .line 96
    invoke-virtual {v5, v4, v7}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_2de
    add-int/lit8 v4, v0, 0x1

    :goto_2e0
    add-int/lit8 v0, v0, 0x1

    move v2, v4

    move-object v14, v5

    move v11, v6

    move v13, v9

    move v12, v10

    move v10, v15

    move/from16 v7, v19

    move-object/from16 v6, v20

    move/from16 v4, v23

    const/4 v5, 0x0

    move-object/from16 v9, p11

    move-object v15, v8

    move-object v8, v1

    move v1, v0

    move-object/from16 v0, p0

    goto/16 :goto_5f

    :cond_2f8
    move/from16 v2, p5

    move/from16 v23, v4

    move-object/from16 v20, v6

    move/from16 v19, v7

    move-object v1, v8

    move v6, v11

    move v9, v13

    move-object v5, v14

    move-object v8, v15

    const/16 v18, 0x0

    move-object/from16 v11, p14

    move v15, v10

    move v10, v12

    add-int/lit8 v4, v23, 0x1

    move-object/from16 v0, p0

    move v2, v3

    move v11, v6

    move v10, v15

    move-object/from16 v6, v20

    const/4 v5, 0x0

    move-object/from16 v9, p11

    move-object v15, v8

    move-object v8, v1

    move/from16 v1, v16

    goto/16 :goto_41

    :cond_31d
    move-object/from16 v20, v6

    if-eqz p13, :cond_324

    .line 97
    invoke-static/range {v20 .. v20}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    :cond_324
    return-void
.end method

.method a(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V
    .registers 7

    if-ltz p3, :cond_13

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    .line 3
    iput-object p2, p0, Ljoa/zipper/editor/text/Layout;->e:Landroid/text/TextPaint;

    .line 4
    iput p3, p0, Ljoa/zipper/editor/text/Layout;->g:I

    .line 5
    iput-object p4, p0, Ljoa/zipper/editor/text/Layout;->h:Ljoa/zipper/editor/text/Layout$Alignment;

    .line 6
    iput p5, p0, Ljoa/zipper/editor/text/Layout;->i:F

    .line 7
    iput p6, p0, Ljoa/zipper/editor/text/Layout;->j:F

    .line 8
    instance-of p1, p1, Landroid/text/Spanned;

    iput-boolean p1, p0, Ljoa/zipper/editor/text/Layout;->k:Z

    return-void

    .line 9
    :cond_13
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Layout: "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " < 0"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public dispose()V
    .registers 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/Layout;->a:Z

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 13

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 1
    invoke-virtual/range {v0 .. v10}, Ljoa/zipper/editor/text/Layout;->draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;IILandroid/graphics/Paint;ILandroid/graphics/Paint;Landroid/graphics/Paint;[Landroid/graphics/Path;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;I)V
    .registers 16

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 2
    invoke-virtual/range {v0 .. v10}, Ljoa/zipper/editor/text/Layout;->draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;IILandroid/graphics/Paint;ILandroid/graphics/Paint;Landroid/graphics/Paint;[Landroid/graphics/Path;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;IILandroid/graphics/Paint;ILandroid/graphics/Paint;Landroid/graphics/Paint;[Landroid/graphics/Path;)V
    .registers 41

    move-object/from16 v15, p0

    move-object/from16 v0, p1

    move/from16 v1, p4

    move/from16 v14, p7

    .line 3
    sget-object v2, Ljoa/zipper/editor/text/Layout;->q:Landroid/graphics/Rect;

    monitor-enter v2

    .line 4
    :try_start_b
    sget-object v3, Ljoa/zipper/editor/text/Layout;->q:Landroid/graphics/Rect;

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 5
    monitor-exit v2

    return-void

    .line 6
    :cond_15
    sget-object v3, Ljoa/zipper/editor/text/Layout;->q:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 7
    sget-object v4, Ljoa/zipper/editor/text/Layout;->q:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    .line 8
    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_1ce

    .line 9
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v2

    invoke-virtual {v15, v2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v2

    if-lez v3, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v3, 0x0

    :goto_2a
    if-ge v4, v2, :cond_2d

    goto :goto_2e

    :cond_2d
    move v4, v2

    .line 10
    :goto_2e
    invoke-virtual {v15, v3}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v2

    .line 11
    invoke-virtual {v15, v4}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v11

    .line 12
    invoke-virtual {v15, v2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v3

    .line 13
    invoke-virtual {v15, v2}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v4

    .line 14
    iget-object v10, v15, Ljoa/zipper/editor/text/Layout;->e:Landroid/text/TextPaint;

    .line 15
    iget-object v9, v15, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    .line 16
    iget-boolean v13, v15, Ljoa/zipper/editor/text/Layout;->k:Z

    .line 17
    sget-object v18, Ljoa/zipper/editor/text/Layout;->m:[Ljoa/zipper/editor/text/style/ParagraphStyle;

    const/4 v8, 0x0

    if-eqz p2, :cond_66

    if-eqz v14, :cond_4f

    int-to-float v5, v14

    .line 18
    invoke-virtual {v0, v5, v8}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_4f
    if-eqz v1, :cond_55

    int-to-float v5, v1

    .line 19
    invoke-virtual {v0, v8, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 20
    :cond_55
    invoke-virtual/range {p1 .. p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    if-eqz v1, :cond_5f

    neg-int v1, v1

    int-to-float v1, v1

    .line 21
    invoke-virtual {v0, v8, v1}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_5f
    if-eqz v14, :cond_66

    neg-int v1, v14

    int-to-float v1, v1

    .line 22
    invoke-virtual {v0, v1, v8}, Landroid/graphics/Canvas;->translate(FF)V

    .line 23
    :cond_66
    iget v1, v15, Ljoa/zipper/editor/text/Layout;->c:F

    cmpl-float v1, v1, v8

    if-nez v1, :cond_79

    const-string v1, "  "

    move-object/from16 v7, p8

    .line 24
    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    float-to-int v1, v1

    int-to-float v1, v1

    iput v1, v15, Ljoa/zipper/editor/text/Layout;->c:F

    goto :goto_7b

    :cond_79
    move-object/from16 v7, p8

    :goto_7b
    move v5, v2

    move/from16 v16, v3

    const/4 v3, -0x1

    :goto_7f
    if-gt v5, v11, :cond_1cd

    add-int/lit8 v2, v5, 0x1

    .line 25
    invoke-virtual {v15, v2}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v1

    .line 26
    invoke-virtual {v15, v5, v4, v1}, Ljoa/zipper/editor/text/Layout;->a(III)I

    move-result v17

    .line 27
    invoke-virtual {v15, v2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v19

    .line 28
    invoke-virtual {v15, v5}, Ljoa/zipper/editor/text/Layout;->getLineDescent(I)I

    move-result v20

    sub-int v12, v19, v20

    .line 29
    invoke-virtual {v15, v5}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v20

    move/from16 v8, p5

    if-ne v8, v5, :cond_cd

    if-eqz p6, :cond_cd

    .line 30
    invoke-virtual {v15, v5}, Ljoa/zipper/editor/text/Layout;->getLineBaseline(I)I

    move-result v23

    add-int/lit8 v6, v23, 0x1

    const/16 v23, 0x0

    int-to-float v6, v6

    .line 31
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v24

    move/from16 p3, v1

    add-int v1, v24, v14

    int-to-float v1, v1

    move/from16 v24, p3

    move/from16 v25, v1

    move-object/from16 v1, p1

    move/from16 v26, v11

    move v11, v2

    move/from16 v2, v23

    move/from16 v27, v3

    move v3, v6

    move/from16 v23, v4

    move/from16 v4, v25

    move/from16 v28, v5

    move v5, v6

    const/4 v8, -0x1

    move-object/from16 v6, p6

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_d9

    :cond_cd
    move/from16 v24, v1

    move/from16 v27, v3

    move/from16 v23, v4

    move/from16 v28, v5

    move/from16 v26, v11

    const/4 v8, -0x1

    move v11, v2

    :goto_d9
    if-eqz v14, :cond_13b

    move/from16 v6, v28

    .line 32
    invoke-virtual {v15, v6}, Ljoa/zipper/editor/text/Layout;->isRealNewLine(I)Z

    move-result v1

    if-eqz v1, :cond_10e

    move/from16 v1, v27

    if-ne v1, v8, :cond_ee

    .line 33
    invoke-virtual {v15, v6}, Ljoa/zipper/editor/text/Layout;->getRealLine(I)I

    move-result v1

    move/from16 v25, v1

    goto :goto_f2

    :cond_ee
    add-int/lit8 v3, v1, 0x1

    move/from16 v25, v3

    .line 34
    :goto_f2
    invoke-static/range {v25 .. v25}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 35
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    int-to-float v1, v14

    iget v5, v15, Ljoa/zipper/editor/text/Layout;->c:F

    sub-float v5, v1, v5

    int-to-float v1, v12

    move/from16 v27, v1

    move-object/from16 v1, p1

    move v8, v6

    move/from16 v6, v27

    move-object/from16 v7, p8

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    goto :goto_113

    :cond_10e
    move v8, v6

    move/from16 v1, v27

    move/from16 v25, v1

    .line 36
    :goto_113
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v8, v1, :cond_120

    .line 37
    invoke-virtual {v15, v11}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v1

    goto :goto_124

    .line 38
    :cond_120
    invoke-virtual {v15, v8}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v1

    :goto_124
    add-int/lit8 v2, v14, -0x4

    int-to-float v4, v2

    .line 39
    invoke-virtual {v15, v8}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v2

    int-to-float v3, v2

    int-to-float v5, v1

    move-object/from16 v1, p1

    move v2, v4

    move-object/from16 v6, p8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    int-to-float v1, v14

    const/4 v7, 0x0

    .line 40
    invoke-virtual {v0, v1, v7}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_142

    :cond_13b
    move/from16 v1, v27

    move/from16 v8, v28

    const/4 v7, 0x0

    move/from16 v25, v1

    .line 41
    :goto_142
    invoke-virtual {v15, v8}, Ljoa/zipper/editor/text/Layout;->getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;

    move-result-object v6

    .line 42
    invoke-virtual {v15, v8}, Ljoa/zipper/editor/text/Layout;->getLineContainsTab(I)Z

    move-result v22

    .line 43
    sget-object v1, Ljoa/zipper/editor/text/Layout;->s:Ljoa/zipper/editor/text/Layout$Directions;

    if-ne v6, v1, :cond_16f

    if-nez v13, :cond_16f

    if-nez v22, :cond_16f

    const/4 v1, 0x0

    int-to-float v5, v1

    int-to-float v6, v12

    move-object/from16 v1, p1

    move-object v2, v9

    move/from16 v3, v23

    move/from16 v4, v17

    const/4 v8, 0x0

    move-object v7, v10

    .line 44
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    move-object/from16 v23, v9

    move-object/from16 v28, v10

    move/from16 v29, v11

    move/from16 v27, v13

    move v0, v14

    const/16 v20, 0x0

    const/16 v21, -0x1

    goto :goto_1a6

    :cond_16f
    const/4 v8, 0x0

    const/4 v7, 0x0

    int-to-float v1, v7

    const/4 v5, 0x0

    const/16 v21, -0x1

    move v8, v1

    .line 45
    iget-object v1, v15, Ljoa/zipper/editor/text/Layout;->f:Landroid/text/TextPaint;

    move/from16 v27, v13

    move-object v13, v1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v9

    move/from16 v4, v23

    const/4 v0, 0x0

    move/from16 v5, v17

    move-object/from16 v17, v6

    move/from16 v6, v20

    const/16 v20, 0x0

    move-object/from16 v7, v17

    move-object/from16 v23, v9

    move/from16 v9, v16

    move-object/from16 v28, v10

    move v10, v12

    move/from16 v29, v11

    move/from16 v11, v19

    move-object/from16 v12, v28

    move v0, v14

    move/from16 v14, v22

    move-object/from16 v15, v18

    move-object/from16 v16, p9

    move-object/from16 v17, p10

    invoke-virtual/range {v1 .. v17}, Ljoa/zipper/editor/text/Layout;->a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIILjoa/zipper/editor/text/Layout$Directions;FIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z[Ljava/lang/Object;Landroid/graphics/Paint;[Landroid/graphics/Path;)V

    :goto_1a6
    if-eqz v0, :cond_1b1

    neg-int v1, v0

    int-to-float v1, v1

    move-object/from16 v2, p1

    const/4 v3, 0x0

    .line 46
    invoke-virtual {v2, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_1b4

    :cond_1b1
    move-object/from16 v2, p1

    const/4 v3, 0x0

    :goto_1b4
    move-object/from16 v15, p0

    move-object/from16 v7, p8

    move v14, v0

    move-object v0, v2

    move/from16 v16, v19

    move-object/from16 v9, v23

    move/from16 v4, v24

    move/from16 v3, v25

    move/from16 v11, v26

    move/from16 v13, v27

    move-object/from16 v10, v28

    move/from16 v5, v29

    const/4 v8, 0x0

    goto/16 :goto_7f

    :cond_1cd
    return-void

    :catchall_1ce
    move-exception v0

    .line 47
    :try_start_1cf
    monitor-exit v2
    :try_end_1d0
    .catchall {:try_start_1cf .. :try_end_1d0} :catchall_1ce

    goto :goto_1d2

    :goto_1d1
    throw v0

    :goto_1d2
    goto :goto_1d1
.end method

.method public final getAlignment()Ljoa/zipper/editor/text/Layout$Alignment;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->h:Ljoa/zipper/editor/text/Layout$Alignment;

    return-object v0
.end method

.method public abstract getBottomPadding()I
.end method

.method public getCursorPath(ILandroid/graphics/Path;Ljava/lang/CharSequence;)V
    .registers 15

    .line 1
    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    .line 2
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 3
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 4
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    .line 5
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v3, v4

    .line 6
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getSecondaryHorizontal(I)F

    move-result p1

    sub-float/2addr p1, v4

    .line 7
    invoke-static {p3, v2}, Landroid/text/method/TextKeyListener;->getMetaState(Ljava/lang/CharSequence;I)I

    move-result v5

    .line 8
    invoke-static {p3}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v6

    or-int/2addr v5, v6

    const/4 v6, 0x2

    .line 9
    invoke-static {p3, v6}, Landroid/text/method/TextKeyListener;->getMetaState(Ljava/lang/CharSequence;I)I

    move-result p3

    if-nez v5, :cond_32

    if-eqz p3, :cond_30

    goto :goto_32

    :cond_30
    const/4 v7, 0x0

    goto :goto_3b

    :cond_32
    :goto_32
    sub-int v7, v0, v1

    shr-int/2addr v7, v6

    if-eqz p3, :cond_38

    add-int/2addr v1, v7

    :cond_38
    if-eqz v5, :cond_3b

    sub-int/2addr v0, v7

    :cond_3b
    :goto_3b
    cmpg-float v8, v3, v4

    if-gez v8, :cond_41

    const/high16 v3, 0x3f000000    # 0.5f

    :cond_41
    cmpg-float v8, p1, v4

    if-gez v8, :cond_47

    const/high16 p1, 0x3f000000    # 0.5f

    :cond_47
    cmpl-float v8, v3, p1

    if-nez v8, :cond_54

    int-to-float v8, v1

    .line 10
    invoke-virtual {p2, v3, v8}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float v8, v0

    .line 11
    invoke-virtual {p2, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_66

    :cond_54
    int-to-float v8, v1

    .line 12
    invoke-virtual {p2, v3, v8}, Landroid/graphics/Path;->moveTo(FF)V

    add-int v8, v1, v0

    shr-int/2addr v8, v2

    int-to-float v8, v8

    .line 13
    invoke-virtual {p2, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 14
    invoke-virtual {p2, p1, v8}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float v8, v0

    .line 15
    invoke-virtual {p2, p1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_66
    if-ne v5, v6, :cond_7c

    int-to-float v5, v0

    .line 16
    invoke-virtual {p2, p1, v5}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float v8, v7

    sub-float v9, p1, v8

    add-int/2addr v0, v7

    int-to-float v0, v0

    .line 17
    invoke-virtual {p2, v9, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 18
    invoke-virtual {p2, p1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr p1, v8

    .line 19
    invoke-virtual {p2, p1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_99

    :cond_7c
    if-ne v5, v2, :cond_99

    int-to-float v5, v0

    .line 20
    invoke-virtual {p2, p1, v5}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float v8, v7

    sub-float v9, p1, v8

    add-int/2addr v0, v7

    int-to-float v0, v0

    .line 21
    invoke-virtual {p2, v9, v0}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v10, v0, v4

    .line 22
    invoke-virtual {p2, v9, v10}, Landroid/graphics/Path;->moveTo(FF)V

    add-float/2addr v8, p1

    .line 23
    invoke-virtual {p2, v8, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 24
    invoke-virtual {p2, v8, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 25
    invoke-virtual {p2, p1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    :cond_99
    :goto_99
    if-ne p3, v6, :cond_af

    int-to-float p1, v1

    .line 26
    invoke-virtual {p2, v3, p1}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float p3, v7

    sub-float v0, v3, p3

    sub-int/2addr v1, v7

    int-to-float v1, v1

    .line 27
    invoke-virtual {p2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 28
    invoke-virtual {p2, v3, p1}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v3, p3

    .line 29
    invoke-virtual {p2, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_cb

    :cond_af
    if-ne p3, v2, :cond_cb

    int-to-float p1, v1

    .line 30
    invoke-virtual {p2, v3, p1}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float p3, v7

    sub-float v0, v3, p3

    sub-int/2addr v1, v7

    int-to-float v1, v1

    .line 31
    invoke-virtual {p2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v4, v1

    .line 32
    invoke-virtual {p2, v0, v4}, Landroid/graphics/Path;->moveTo(FF)V

    add-float/2addr p3, v3

    .line 33
    invoke-virtual {p2, p3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 34
    invoke-virtual {p2, p3, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 35
    invoke-virtual {p2, v3, p1}, Landroid/graphics/Path;->lineTo(FF)V

    :cond_cb
    :goto_cb
    return-void
.end method

.method public abstract getEllipsisCount(I)I
.end method

.method public abstract getEllipsisStart(I)I
.end method

.method public getEllipsizedWidth()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/Layout;->g:I

    return v0
.end method

.method public getHeight()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    return v0
.end method

.method public final getLineAscent(I)I
    .registers 4

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v1

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineDescent(I)I

    move-result p1

    sub-int/2addr v1, p1

    sub-int/2addr v0, v1

    return v0
.end method

.method public final getLineBaseline(I)I
    .registers 3

    add-int/lit8 v0, p1, 0x1

    .line 1
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineDescent(I)I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method public final getLineBottom(I)I
    .registers 2

    add-int/lit8 p1, p1, 0x1

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result p1

    return p1
.end method

.method public getLineBounds(ILandroid/graphics/Rect;)I
    .registers 4

    if-eqz p2, :cond_17

    const/4 v0, 0x0

    .line 1
    iput v0, p2, Landroid/graphics/Rect;->left:I

    .line 2
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    iput v0, p2, Landroid/graphics/Rect;->top:I

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/Layout;->g:I

    iput v0, p2, Landroid/graphics/Rect;->right:I

    add-int/lit8 v0, p1, 0x1

    .line 4
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    iput v0, p2, Landroid/graphics/Rect;->bottom:I

    .line 5
    :cond_17
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineBaseline(I)I

    move-result p1

    return p1
.end method

.method public abstract getLineContainsTab(I)Z
.end method

.method public abstract getLineCount()I
.end method

.method public abstract getLineDescent(I)I
.end method

.method public abstract getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;
.end method

.method public final getLineEnd(I)I
    .registers 2

    add-int/lit8 p1, p1, 0x1

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p1

    return p1
.end method

.method public getLineForOffset(I)I
    .registers 6

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    const/4 v1, -0x1

    :goto_5
    sub-int v2, v0, v1

    const/4 v3, 0x1

    if-le v2, v3, :cond_18

    add-int v2, v0, v1

    .line 2
    div-int/lit8 v2, v2, 0x2

    .line 3
    invoke-virtual {p0, v2}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v3

    if-le v3, p1, :cond_16

    move v0, v2

    goto :goto_5

    :cond_16
    move v1, v2

    goto :goto_5

    :cond_18
    if-gez v1, :cond_1c

    const/4 p1, 0x0

    return p1

    :cond_1c
    return v1
.end method

.method public getLineForVertical(I)I
    .registers 6

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    const/4 v1, -0x1

    :goto_5
    sub-int v2, v0, v1

    const/4 v3, 0x1

    if-le v2, v3, :cond_18

    add-int v2, v0, v1

    .line 2
    div-int/lit8 v2, v2, 0x2

    .line 3
    invoke-virtual {p0, v2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v3

    if-le v3, p1, :cond_16

    move v0, v2

    goto :goto_5

    :cond_16
    move v1, v2

    goto :goto_5

    :cond_18
    if-gez v1, :cond_1c

    const/4 p1, 0x0

    return p1

    :cond_1c
    return v1
.end method

.method public getLineLeft(I)F
    .registers 7

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v0

    .line 2
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphAlignment(I)Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object v1

    .line 3
    sget-object v2, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-ne v1, v2, :cond_1c

    if-ne v0, v4, :cond_1b

    .line 4
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphRight(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineMax(I)F

    move-result p1

    :goto_19
    sub-float/2addr v0, p1

    return v0

    :cond_1b
    return v3

    .line 5
    :cond_1c
    sget-object v2, Ljoa/zipper/editor/text/Layout$Alignment;->b:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne v1, v2, :cond_2b

    if-ne v0, v4, :cond_23

    return v3

    .line 6
    :cond_23
    iget v0, p0, Ljoa/zipper/editor/text/Layout;->g:I

    int-to-float v0, v0

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineMax(I)F

    move-result p1

    goto :goto_19

    .line 7
    :cond_2b
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphLeft(I)I

    move-result v0

    .line 8
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphRight(I)I

    move-result v1

    .line 9
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineMax(I)F

    move-result p1

    float-to-int p1, p1

    and-int/lit8 p1, p1, -0x2

    sub-int/2addr v1, v0

    sub-int/2addr v1, p1

    .line 10
    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    int-to-float p1, v0

    return p1
.end method

.method public getLineMax(I)F
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    invoke-direct {p0, p1, v0, v1}, Ljoa/zipper/editor/text/Layout;->a(I[Ljava/lang/Object;Z)F

    move-result p1

    return p1
.end method

.method public getLineRight(I)F
    .registers 6

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v0

    .line 2
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphAlignment(I)Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object v1

    .line 3
    sget-object v2, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    const/4 v3, -0x1

    if-ne v1, v2, :cond_1e

    if-ne v0, v3, :cond_13

    .line 4
    iget p1, p0, Ljoa/zipper/editor/text/Layout;->g:I

    int-to-float p1, p1

    return p1

    .line 5
    :cond_13
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphLeft(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineMax(I)F

    move-result p1

    add-float/2addr v0, p1

    return v0

    .line 6
    :cond_1e
    sget-object v2, Ljoa/zipper/editor/text/Layout$Alignment;->b:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne v1, v2, :cond_2d

    if-ne v0, v3, :cond_29

    .line 7
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineMax(I)F

    move-result p1

    return p1

    .line 8
    :cond_29
    iget p1, p0, Ljoa/zipper/editor/text/Layout;->g:I

    int-to-float p1, p1

    return p1

    .line 9
    :cond_2d
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphLeft(I)I

    move-result v0

    .line 10
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphRight(I)I

    move-result v1

    .line 11
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineMax(I)F

    move-result p1

    float-to-int p1, p1

    and-int/lit8 p1, p1, -0x2

    sub-int v0, v1, v0

    sub-int/2addr v0, p1

    .line 12
    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v0

    int-to-float p1, v1

    return p1
.end method

.method public abstract getLineStart(I)I
.end method

.method public abstract getLineTop(I)I
.end method

.method public getLineVisibleEnd(I)I
    .registers 4

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Ljoa/zipper/editor/text/Layout;->a(III)I

    move-result p1

    return p1
.end method

.method public getLineWidth(I)F
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1
    invoke-direct {p0, p1, v0, v1}, Ljoa/zipper/editor/text/Layout;->a(I[Ljava/lang/Object;Z)F

    move-result p1

    return p1
.end method

.method public getOffsetForHorizontal(IF)I
    .registers 19

    move-object/from16 v0, p0

    .line 1
    invoke-virtual/range {p0 .. p1}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 2
    invoke-virtual/range {p0 .. p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v3

    .line 3
    invoke-virtual/range {p0 .. p1}, Ljoa/zipper/editor/text/Layout;->getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;

    move-result-object v4

    .line 4
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v5

    sub-int/2addr v5, v2

    move/from16 v6, p1

    if-ne v6, v5, :cond_1b

    add-int/lit8 v1, v1, 0x1

    .line 5
    :cond_1b
    invoke-virtual {v0, v3}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v5

    sub-float v5, v5, p2

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/4 v6, 0x0

    move v6, v5

    const/4 v7, 0x0

    move v5, v3

    .line 6
    :goto_29
    invoke-static {v4}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v8

    array-length v8, v8

    if-ge v7, v8, :cond_ac

    .line 7
    invoke-static {v4}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v8

    aget-short v8, v8, v7

    add-int/2addr v8, v3

    and-int/lit8 v9, v7, 0x1

    if-nez v9, :cond_3d

    const/4 v9, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v9, -0x1

    :goto_3e
    if-le v8, v1, :cond_41

    move v8, v1

    :cond_41
    add-int/lit8 v10, v8, -0x1

    add-int/2addr v10, v2

    add-int/lit8 v11, v3, 0x1

    add-int/lit8 v12, v11, -0x1

    :goto_48
    sub-int v13, v10, v12

    if-le v13, v2, :cond_65

    add-int v13, v10, v12

    .line 8
    div-int/lit8 v13, v13, 0x2

    .line 9
    invoke-direct {v0, v13}, Ljoa/zipper/editor/text/Layout;->a(I)I

    move-result v14

    .line 10
    invoke-virtual {v0, v14}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v14

    int-to-float v15, v9

    mul-float v14, v14, v15

    mul-float v15, v15, p2

    cmpl-float v14, v14, v15

    if-ltz v14, :cond_63

    move v10, v13

    goto :goto_48

    :cond_63
    move v12, v13

    goto :goto_48

    :cond_65
    if-ge v12, v11, :cond_68

    goto :goto_69

    :cond_68
    move v11, v12

    :goto_69
    if-ge v11, v8, :cond_97

    .line 11
    invoke-direct {v0, v11}, Ljoa/zipper/editor/text/Layout;->a(I)I

    move-result v9

    .line 12
    invoke-virtual {v0, v9}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v10

    sub-float v10, v10, p2

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    .line 13
    iget-object v11, v0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v11, v9}, Ljoa/zipper/editor/text/TextUtils;->getOffsetAfter(Ljava/lang/CharSequence;I)I

    move-result v11

    if-ge v11, v8, :cond_91

    .line 14
    invoke-virtual {v0, v11}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v12

    sub-float v12, v12, p2

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpg-float v13, v12, v10

    if-gez v13, :cond_91

    move v9, v11

    move v10, v12

    :cond_91
    cmpg-float v11, v10, v6

    if-gez v11, :cond_97

    move v5, v9

    move v6, v10

    .line 15
    :cond_97
    invoke-virtual {v0, v3}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v9

    sub-float v9, v9, p2

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v10, v9, v6

    if-gez v10, :cond_a7

    move v5, v3

    move v6, v9

    :cond_a7
    add-int/lit8 v7, v7, 0x1

    move v3, v8

    goto/16 :goto_29

    .line 16
    :cond_ac
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v2

    sub-float v2, v2, p2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v6

    if-gez v2, :cond_bb

    goto :goto_bc

    :cond_bb
    move v1, v5

    :goto_bc
    return v1
.end method

.method public getOffsetToLeftOf(I)I
    .registers 14

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 2
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v1

    .line 3
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result v2

    .line 4
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;

    move-result-object v3

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-eq v0, v4, :cond_1a

    add-int/lit8 v2, v2, -0x1

    .line 6
    :cond_1a
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v4

    const/high16 v5, -0x31000000

    .line 7
    iget-object v6, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v6, p1}, Ljoa/zipper/editor/text/TextUtils;->getOffsetBefore(Ljava/lang/CharSequence;I)I

    move-result v6

    if-lt v6, v1, :cond_38

    if-gt v6, v2, :cond_38

    .line 8
    invoke-virtual {p0, v6}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v7

    cmpg-float v8, v7, v4

    if-gez v8, :cond_38

    cmpl-float v8, v7, v5

    if-lez v8, :cond_38

    move v5, v7

    goto :goto_39

    :cond_38
    move v6, p1

    .line 9
    :goto_39
    iget-object v7, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v7, p1}, Ljoa/zipper/editor/text/TextUtils;->getOffsetAfter(Ljava/lang/CharSequence;I)I

    move-result v7

    if-lt v7, v1, :cond_51

    if-gt v7, v2, :cond_51

    .line 10
    invoke-virtual {p0, v7}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v8

    cmpg-float v9, v8, v4

    if-gez v9, :cond_51

    cmpl-float v9, v8, v5

    if-lez v9, :cond_51

    move v6, v7

    move v5, v8

    :cond_51
    const/4 v7, 0x0

    move v8, v1

    .line 11
    :goto_53
    invoke-static {v3}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v9

    array-length v9, v9

    if-ge v7, v9, :cond_a6

    .line 12
    invoke-static {v3}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v9

    aget-short v9, v9, v7

    add-int/2addr v9, v8

    if-le v9, v2, :cond_64

    move v9, v2

    .line 13
    :cond_64
    invoke-virtual {p0, v8}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v10

    cmpg-float v11, v10, v4

    if-gez v11, :cond_72

    cmpl-float v11, v10, v5

    if-lez v11, :cond_72

    move v6, v8

    move v5, v10

    .line 14
    :cond_72
    iget-object v10, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v10, v8}, Ljoa/zipper/editor/text/TextUtils;->getOffsetAfter(Ljava/lang/CharSequence;I)I

    move-result v8

    if-lt v8, v1, :cond_8a

    if-gt v8, v2, :cond_8a

    .line 15
    invoke-virtual {p0, v8}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v10

    cmpg-float v11, v10, v4

    if-gez v11, :cond_8a

    cmpl-float v11, v10, v5

    if-lez v11, :cond_8a

    move v6, v8

    move v5, v10

    .line 16
    :cond_8a
    iget-object v8, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v8, v9}, Ljoa/zipper/editor/text/TextUtils;->getOffsetBefore(Ljava/lang/CharSequence;I)I

    move-result v8

    if-lt v8, v1, :cond_a2

    if-gt v8, v2, :cond_a2

    .line 17
    invoke-virtual {p0, v8}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v10

    cmpg-float v11, v10, v4

    if-gez v11, :cond_a2

    cmpl-float v11, v10, v5

    if-lez v11, :cond_a2

    move v6, v8

    move v5, v10

    :cond_a2
    add-int/lit8 v7, v7, 0x1

    move v8, v9

    goto :goto_53

    .line 18
    :cond_a6
    invoke-virtual {p0, v2}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    cmpg-float v3, v1, v4

    if-gez v3, :cond_b3

    cmpl-float v1, v1, v5

    if-lez v1, :cond_b3

    goto :goto_b4

    :cond_b3
    move v2, v6

    :goto_b4
    if-eq v2, p1, :cond_b7

    return v2

    .line 19
    :cond_b7
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result p1

    const/high16 v1, 0x47800000    # 65536.0f

    if-lez p1, :cond_c9

    if-nez v0, :cond_c2

    return v2

    :cond_c2
    add-int/lit8 v0, v0, -0x1

    .line 20
    invoke-virtual {p0, v0, v1}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1

    .line 21
    :cond_c9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ne v0, p1, :cond_d2

    return v2

    :cond_d2
    add-int/lit8 v0, v0, 0x1

    .line 22
    invoke-virtual {p0, v0, v1}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1
.end method

.method public getOffsetToRightOf(I)I
    .registers 14

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 2
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v1

    .line 3
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result v2

    .line 4
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;

    move-result-object v3

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-eq v0, v4, :cond_1a

    add-int/lit8 v2, v2, -0x1

    .line 6
    :cond_1a
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v4

    const/high16 v5, 0x4f000000

    .line 7
    iget-object v6, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v6, p1}, Ljoa/zipper/editor/text/TextUtils;->getOffsetBefore(Ljava/lang/CharSequence;I)I

    move-result v6

    if-lt v6, v1, :cond_38

    if-gt v6, v2, :cond_38

    .line 8
    invoke-virtual {p0, v6}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v7

    cmpl-float v8, v7, v4

    if-lez v8, :cond_38

    cmpg-float v8, v7, v5

    if-gez v8, :cond_38

    move v5, v7

    goto :goto_39

    :cond_38
    move v6, p1

    .line 9
    :goto_39
    iget-object v7, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v7, p1}, Ljoa/zipper/editor/text/TextUtils;->getOffsetAfter(Ljava/lang/CharSequence;I)I

    move-result v7

    if-lt v7, v1, :cond_51

    if-gt v7, v2, :cond_51

    .line 10
    invoke-virtual {p0, v7}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v8

    cmpl-float v9, v8, v4

    if-lez v9, :cond_51

    cmpg-float v9, v8, v5

    if-gez v9, :cond_51

    move v6, v7

    move v5, v8

    :cond_51
    const/4 v7, 0x0

    move v8, v1

    .line 11
    :goto_53
    invoke-static {v3}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v9

    array-length v9, v9

    if-ge v7, v9, :cond_a6

    .line 12
    invoke-static {v3}, Ljoa/zipper/editor/text/Layout$Directions;->a(Ljoa/zipper/editor/text/Layout$Directions;)[S

    move-result-object v9

    aget-short v9, v9, v7

    add-int/2addr v9, v8

    if-le v9, v2, :cond_64

    move v9, v2

    .line 13
    :cond_64
    invoke-virtual {p0, v8}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v10

    cmpl-float v11, v10, v4

    if-lez v11, :cond_72

    cmpg-float v11, v10, v5

    if-gez v11, :cond_72

    move v6, v8

    move v5, v10

    .line 14
    :cond_72
    iget-object v10, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v10, v8}, Ljoa/zipper/editor/text/TextUtils;->getOffsetAfter(Ljava/lang/CharSequence;I)I

    move-result v8

    if-lt v8, v1, :cond_8a

    if-gt v8, v2, :cond_8a

    .line 15
    invoke-virtual {p0, v8}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v10

    cmpl-float v11, v10, v4

    if-lez v11, :cond_8a

    cmpg-float v11, v10, v5

    if-gez v11, :cond_8a

    move v6, v8

    move v5, v10

    .line 16
    :cond_8a
    iget-object v8, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-static {v8, v9}, Ljoa/zipper/editor/text/TextUtils;->getOffsetBefore(Ljava/lang/CharSequence;I)I

    move-result v8

    if-lt v8, v1, :cond_a2

    if-gt v8, v2, :cond_a2

    .line 17
    invoke-virtual {p0, v8}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v10

    cmpl-float v11, v10, v4

    if-lez v11, :cond_a2

    cmpg-float v11, v10, v5

    if-gez v11, :cond_a2

    move v6, v8

    move v5, v10

    :cond_a2
    add-int/lit8 v7, v7, 0x1

    move v8, v9

    goto :goto_53

    .line 18
    :cond_a6
    invoke-virtual {p0, v2}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    cmpl-float v3, v1, v4

    if-lez v3, :cond_b3

    cmpg-float v1, v1, v5

    if-gez v1, :cond_b3

    goto :goto_b4

    :cond_b3
    move v2, v6

    :goto_b4
    if-eq v2, p1, :cond_b7

    return v2

    .line 19
    :cond_b7
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result p1

    const/high16 v1, -0x38800000    # -65536.0f

    if-lez p1, :cond_cf

    .line 20
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ne v0, p1, :cond_c8

    return v2

    :cond_c8
    add-int/lit8 v0, v0, 0x1

    .line 21
    invoke-virtual {p0, v0, v1}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1

    :cond_cf
    if-nez v0, :cond_d2

    return v2

    :cond_d2
    add-int/lit8 v0, v0, -0x1

    .line 22
    invoke-virtual {p0, v0, v1}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1
.end method

.method public final getPaint()Landroid/text/TextPaint;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->e:Landroid/text/TextPaint;

    return-object v0
.end method

.method public final getParagraphAlignment(I)Ljoa/zipper/editor/text/Layout$Alignment;
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->h:Ljoa/zipper/editor/text/Layout$Alignment;

    .line 2
    iget-boolean v1, p0, Ljoa/zipper/editor/text/Layout;->k:Z

    if-eqz v1, :cond_25

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Spanned;

    .line 4
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v2

    .line 5
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result p1

    const-class v3, Ljoa/zipper/editor/text/style/AlignmentSpan;

    .line 6
    invoke-interface {v1, v2, p1, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljoa/zipper/editor/text/style/AlignmentSpan;

    .line 7
    array-length v1, p1

    if-lez v1, :cond_25

    add-int/lit8 v1, v1, -0x1

    .line 8
    aget-object p1, p1, v1

    invoke-interface {p1}, Ljoa/zipper/editor/text/style/AlignmentSpan;->getAlignment()Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object v0

    :cond_25
    return-object v0
.end method

.method public abstract getParagraphDirection(I)I
.end method

.method public final getParagraphLeft(I)I
    .registers 10

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v0

    .line 2
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_e

    :goto_c
    const/4 v1, 0x1

    goto :goto_26

    :cond_e
    sub-int/2addr v1, v3

    if-ltz v1, :cond_62

    .line 3
    iget-object v4, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lt v1, v4, :cond_1a

    goto :goto_62

    .line 4
    :cond_1a
    iget-object v4, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    invoke-interface {v4, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v4, 0xa

    if-ne v1, v4, :cond_25

    goto :goto_c

    :cond_25
    const/4 v1, 0x0

    :goto_26
    if-ne v0, v3, :cond_62

    .line 5
    iget-boolean v0, p0, Ljoa/zipper/editor/text/Layout;->k:Z

    if-eqz v0, :cond_62

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spanned;

    .line 7
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v4

    .line 8
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result v5

    const-class v6, Ljoa/zipper/editor/text/style/LeadingMarginSpan;

    .line 9
    invoke-interface {v0, v4, v5, v6}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/style/LeadingMarginSpan;

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 10
    :goto_42
    array-length v6, v0

    if-ge v4, v6, :cond_61

    .line 11
    aget-object v6, v0, v4

    .line 12
    instance-of v7, v6, Ljoa/zipper/editor/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    if-eqz v7, :cond_58

    .line 13
    move-object v7, v6

    check-cast v7, Ljoa/zipper/editor/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    invoke-interface {v7}, Ljoa/zipper/editor/text/style/LeadingMarginSpan$LeadingMarginSpan2;->getLeadingMarginLineCount()I

    move-result v7

    if-lt v7, p1, :cond_56

    const/4 v7, 0x1

    goto :goto_59

    :cond_56
    const/4 v7, 0x0

    goto :goto_59

    :cond_58
    move v7, v1

    .line 14
    :goto_59
    invoke-interface {v6, v7}, Ljoa/zipper/editor/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v6

    add-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_42

    :cond_61
    move v2, v5

    :cond_62
    :goto_62
    return v2
.end method

.method public final getParagraphRight(I)I
    .registers 8

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v0

    .line 2
    iget v1, p0, Ljoa/zipper/editor/text/Layout;->g:I

    .line 3
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1b

    .line 4
    iget-object v5, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    sub-int/2addr v2, v4

    invoke-interface {v5, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v5, 0xa

    if-ne v2, v5, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v4, 0x0

    :cond_1b
    :goto_1b
    const/4 v2, -0x1

    if-ne v0, v2, :cond_43

    .line 5
    iget-boolean v0, p0, Ljoa/zipper/editor/text/Layout;->k:Z

    if-eqz v0, :cond_43

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spanned;

    .line 7
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v2

    .line 8
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result p1

    const-class v5, Ljoa/zipper/editor/text/style/LeadingMarginSpan;

    .line 9
    invoke-interface {v0, v2, p1, v5}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljoa/zipper/editor/text/style/LeadingMarginSpan;

    .line 10
    :goto_36
    array-length v0, p1

    if-ge v3, v0, :cond_43

    .line 11
    aget-object v0, p1, v3

    invoke-interface {v0, v4}, Ljoa/zipper/editor/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v0

    sub-int/2addr v1, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_36

    :cond_43
    return v1
.end method

.method public getPrimaryHorizontal(I)F
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1
    invoke-direct {p0, p1, v0, v1}, Ljoa/zipper/editor/text/Layout;->a(IZZ)F

    move-result p1

    return p1
.end method

.method public abstract getRealLine(I)I
.end method

.method public getSecondaryHorizontal(I)F
    .registers 3

    const/4 v0, 0x1

    .line 1
    invoke-direct {p0, p1, v0, v0}, Ljoa/zipper/editor/text/Layout;->a(IZZ)F

    move-result p1

    return p1
.end method

.method public getSelectionPath(IILandroid/graphics/Path;)V
    .registers 26

    move-object/from16 v7, p0

    move/from16 v0, p1

    move/from16 v1, p2

    .line 1
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Path;->reset()V

    if-ne v0, v1, :cond_c

    return-void

    :cond_c
    if-ge v1, v0, :cond_11

    move v8, v0

    move v2, v1

    goto :goto_13

    :cond_11
    move v2, v0

    move v8, v1

    .line 2
    :goto_13
    invoke-virtual {v7, v2}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v9

    .line 3
    invoke-virtual {v7, v8}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v10

    .line 4
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v11

    .line 5
    invoke-virtual {v7, v10}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v5

    if-ne v9, v10, :cond_31

    move-object/from16 v0, p0

    move v1, v9

    move v3, v8

    move v4, v11

    move-object/from16 v6, p3

    .line 6
    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/Layout;->a(IIIIILandroid/graphics/Path;)V

    goto/16 :goto_d0

    .line 7
    :cond_31
    iget v0, v7, Ljoa/zipper/editor/text/Layout;->g:I

    int-to-float v15, v0

    .line 8
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result v3

    .line 9
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v5

    move-object/from16 v0, p0

    move v1, v9

    move v4, v11

    move-object/from16 v6, p3

    .line 10
    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/Layout;->a(IIIIILandroid/graphics/Path;)V

    .line 11
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v0

    const/4 v6, -0x1

    if-ne v0, v6, :cond_65

    .line 12
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v17

    int-to-float v0, v11

    const/16 v19, 0x0

    .line 13
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v1

    int-to-float v1, v1

    sget-object v21, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v16, p3

    move/from16 v18, v0

    move/from16 v20, v1

    .line 14
    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    move v11, v15

    goto :goto_79

    .line 15
    :cond_65
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v13

    int-to-float v14, v11

    .line 16
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v0

    int-to-float v0, v0

    sget-object v17, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v12, p3

    move v11, v15

    move/from16 v16, v0

    .line 17
    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    :goto_79
    add-int/lit8 v9, v9, 0x1

    if-ge v9, v10, :cond_93

    .line 18
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    .line 19
    invoke-virtual {v7, v9}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v1

    const/4 v13, 0x0

    int-to-float v14, v0

    int-to-float v0, v1

    .line 20
    sget-object v17, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v12, p3

    move v15, v11

    move/from16 v16, v0

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    goto :goto_79

    .line 21
    :cond_93
    invoke-virtual {v7, v10}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v9

    .line 22
    invoke-virtual {v7, v10}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v12

    .line 23
    invoke-virtual {v7, v10}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v2

    move-object/from16 v0, p0

    move v1, v10

    move v3, v8

    move v4, v9

    move v5, v12

    const/4 v8, -0x1

    move-object/from16 v6, p3

    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/Layout;->a(IIIIILandroid/graphics/Path;)V

    .line 24
    invoke-virtual {v7, v10}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v0

    if-ne v0, v8, :cond_c2

    int-to-float v14, v9

    .line 25
    invoke-virtual {v7, v10}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v15

    int-to-float v0, v12

    sget-object v17, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v12, p3

    move v13, v11

    move/from16 v16, v0

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    goto :goto_d0

    :cond_c2
    const/4 v2, 0x0

    int-to-float v3, v9

    .line 26
    invoke-virtual {v7, v10}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v4

    int-to-float v5, v12

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object/from16 v1, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    :goto_d0
    return-void
.end method

.method public final getSpacingAdd()F
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/Layout;->j:F

    return v0
.end method

.method public final getSpacingMultiplier()F
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/Layout;->i:F

    return v0
.end method

.method public final getText()Ljava/lang/CharSequence;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public abstract getTopPadding()I
.end method

.method public final getWidth()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/Layout;->g:I

    return v0
.end method

.method public final increaseWidthTo(I)V
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/Layout;->g:I

    if-lt p1, v0, :cond_7

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/Layout;->g:I

    return-void

    .line 3
    :cond_7
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "attempted to reduce Layout width"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract isRealNewLine(I)Z
.end method

.method public abstract realLineToVirtualLine(I)I
.end method

.method public setShowTab(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/Layout;->l:Z

    return-void
.end method
