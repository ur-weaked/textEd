.class public Ljoa/zipper/editor/text/Styled;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field static a:[F

.field static b:[C

.field static c:[F

.field static d:[C

.field static e:[F


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/high16 v0, 0x10000

    new-array v0, v0, [F

    .line 1
    sput-object v0, Ljoa/zipper/editor/text/Styled;->a:[F

    const/16 v0, 0x14

    new-array v1, v0, [C

    .line 2
    sput-object v1, Ljoa/zipper/editor/text/Styled;->b:[C

    new-array v0, v0, [F

    .line 3
    sput-object v0, Ljoa/zipper/editor/text/Styled;->c:[F

    const/16 v0, 0x64

    new-array v1, v0, [C

    .line 4
    sput-object v1, Ljoa/zipper/editor/text/Styled;->d:[C

    new-array v0, v0, [F

    .line 5
    sput-object v0, Ljoa/zipper/editor/text/Styled;->e:[F

    const/4 v0, 0x0

    .line 6
    :goto_1b
    sget-object v1, Ljoa/zipper/editor/text/Styled;->a:[F

    array-length v2, v1

    if-ge v0, v2, :cond_27

    const/high16 v2, -0x40800000    # -1.0f

    .line 7
    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_27
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/graphics/Canvas;Landroid/text/Spanned;IIIZFIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;Landroid/text/TextPaint;Z)F
    .registers 29

    move-object/from16 v6, p1

    move/from16 v7, p2

    move/from16 v8, p3

    move-object/from16 v5, p10

    move-object/from16 v0, p11

    move-object/from16 v9, p12

    .line 1
    const-class v1, Landroid/text/style/CharacterStyle;

    invoke-interface {v6, v7, v8, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/CharacterStyle;

    const/4 v2, 0x0

    .line 2
    iput v2, v0, Landroid/text/TextPaint;->bgColor:I

    .line 3
    iput v2, v0, Landroid/text/TextPaint;->baselineShift:I

    .line 4
    invoke-virtual {v9, v0}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 5
    array-length v0, v1

    const/4 v3, 0x0

    if-lez v0, :cond_34

    const/4 v0, 0x0

    .line 6
    :goto_21
    array-length v4, v1

    if-ge v0, v4, :cond_34

    .line 7
    aget-object v4, v1, v0

    .line 8
    instance-of v10, v4, Ljoa/zipper/editor/text/style/ReplacementSpan;

    if-eqz v10, :cond_2e

    .line 9
    check-cast v4, Ljoa/zipper/editor/text/style/ReplacementSpan;

    move-object v3, v4

    goto :goto_31

    .line 10
    :cond_2e
    invoke-virtual {v4, v9}, Landroid/text/style/CharacterStyle;->updateDrawState(Landroid/text/TextPaint;)V

    :goto_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    :cond_34
    move-object v10, v3

    if-nez v10, :cond_a0

    if-eqz v5, :cond_3c

    .line 11
    invoke-virtual {v9, v5}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    :cond_3c
    const/4 v0, 0x0

    if-eqz p0, :cond_99

    .line 12
    iget v1, v9, Landroid/text/TextPaint;->bgColor:I

    if-eqz v1, :cond_71

    .line 13
    invoke-virtual/range {p12 .. p12}, Landroid/text/TextPaint;->getColor()I

    move-result v10

    .line 14
    invoke-virtual/range {p12 .. p12}, Landroid/text/TextPaint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v11

    .line 15
    iget v0, v9, Landroid/text/TextPaint;->bgColor:I

    invoke-virtual {v9, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 16
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v0}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 17
    invoke-static {v9, v6, v7, v8}, Ljoa/zipper/editor/text/Styled;->manualMeasureText(Landroid/text/TextPaint;Ljava/lang/CharSequence;II)F

    move-result v12

    move/from16 v13, p7

    int-to-float v2, v13

    add-float v3, p6, v12

    move/from16 v14, p9

    int-to-float v4, v14

    move-object v0, p0

    move/from16 v1, p6

    move-object/from16 v5, p12

    .line 18
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 19
    invoke-virtual {v9, v11}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 20
    invoke-virtual {v9, v10}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v2, 0x1

    move v0, v12

    :cond_71
    if-eqz p13, :cond_79

    if-nez v2, :cond_79

    .line 21
    invoke-static {v9, v6, v7, v8}, Ljoa/zipper/editor/text/Styled;->manualMeasureText(Landroid/text/TextPaint;Ljava/lang/CharSequence;II)F

    move-result v0

    :cond_79
    move v10, v0

    if-ltz v7, :cond_97

    .line 22
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt v8, v0, :cond_97

    if-gt v7, v8, :cond_97

    .line 23
    iget v0, v9, Landroid/text/TextPaint;->baselineShift:I

    add-int v0, p8, v0

    int-to-float v5, v0

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p6

    move-object/from16 v6, p12

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    :cond_97
    move v0, v10

    goto :goto_cc

    :cond_99
    if-eqz p13, :cond_cc

    .line 24
    invoke-static {v9, v6, v7, v8}, Ljoa/zipper/editor/text/Styled;->manualMeasureText(Landroid/text/TextPaint;Ljava/lang/CharSequence;II)F

    move-result v0

    goto :goto_cc

    :cond_a0
    move/from16 v13, p7

    move/from16 v14, p9

    move-object v0, v10

    move-object/from16 v1, p12

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p10

    .line 25
    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/style/ReplacementSpan;->getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I

    move-result v0

    int-to-float v11, v0

    if-eqz p0, :cond_cb

    move-object v0, v10

    move-object v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move-object/from16 v9, p12

    .line 26
    invoke-virtual/range {v0 .. v9}, Ljoa/zipper/editor/text/style/ReplacementSpan;->draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V

    :cond_cb
    move v0, v11

    :cond_cc
    :goto_cc
    return v0
.end method

.method private static a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;Landroid/text/TextPaint;Z)F
    .registers 38

    move-object/from16 v1, p1

    move/from16 v14, p2

    move/from16 v15, p3

    move-object/from16 v13, p10

    move-object/from16 v12, p11

    .line 27
    instance-of v0, v1, Landroid/text/Spanned;

    if-nez v0, :cond_37

    const/4 v0, 0x0

    if-eqz p13, :cond_17

    .line 28
    invoke-virtual {v12, v1, v14, v15}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v0

    move v7, v0

    goto :goto_18

    :cond_17
    const/4 v7, 0x0

    :goto_18
    if-eqz p0, :cond_2c

    move/from16 v11, p8

    int-to-float v5, v11

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p6

    move-object/from16 v6, p11

    .line 29
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    :cond_2c
    if-eqz v13, :cond_31

    .line 30
    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    :cond_31
    move/from16 v10, p4

    int-to-float v0, v10

    mul-float v7, v7, v0

    return v7

    :cond_37
    move/from16 v10, p4

    move/from16 v11, p8

    .line 31
    move-object v9, v1

    check-cast v9, Landroid/text/Spanned;

    if-nez p0, :cond_43

    .line 32
    const-class v0, Ljoa/zipper/editor/text/style/MetricAffectingSpan;

    goto :goto_45

    .line 33
    :cond_43
    const-class v0, Landroid/text/style/CharacterStyle;

    :goto_45
    move-object v8, v0

    const/16 v16, 0x0

    move/from16 v17, p6

    move v2, v14

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_4f
    if-ge v2, v15, :cond_cb

    .line 34
    invoke-interface {v9, v2, v15, v8}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v3

    if-nez p13, :cond_5d

    if-eq v3, v15, :cond_5a

    goto :goto_5d

    :cond_5a
    const/16 v18, 0x0

    goto :goto_60

    :cond_5d
    :goto_5d
    const/4 v0, 0x1

    const/16 v18, 0x1

    :goto_60
    move-object/from16 v0, p0

    move-object v1, v9

    move/from16 v19, v3

    move v14, v4

    move/from16 v4, p4

    move v15, v5

    move/from16 v5, p5

    move/from16 p1, v14

    move v14, v6

    move/from16 v6, v17

    move/from16 v20, v15

    move v15, v7

    move/from16 v7, p7

    move-object/from16 v21, v8

    move/from16 v8, p8

    move-object/from16 v22, v9

    move/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move/from16 v23, v14

    move-object v14, v13

    move/from16 v13, v18

    .line 35
    invoke-static/range {v0 .. v13}, Ljoa/zipper/editor/text/Styled;->a(Landroid/graphics/Canvas;Landroid/text/Spanned;IIIZFIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;Landroid/text/TextPaint;Z)F

    move-result v0

    add-float v17, v17, v0

    if-eqz v14, :cond_af

    .line 36
    iget v7, v14, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    if-ge v7, v15, :cond_95

    goto :goto_96

    :cond_95
    move v7, v15

    .line 37
    :goto_96
    iget v6, v14, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    move/from16 v0, v23

    if-le v6, v0, :cond_9d

    goto :goto_9e

    :cond_9d
    move v6, v0

    .line 38
    :goto_9e
    iget v5, v14, Landroid/graphics/Paint$FontMetricsInt;->top:I

    move/from16 v1, v20

    if-ge v5, v1, :cond_a5

    goto :goto_a6

    :cond_a5
    move v5, v1

    .line 39
    :goto_a6
    iget v4, v14, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    move/from16 v2, p1

    if-le v4, v2, :cond_ad

    goto :goto_b9

    :cond_ad
    move v4, v2

    goto :goto_b9

    :cond_af
    move/from16 v2, p1

    move/from16 v1, v20

    move/from16 v0, v23

    move v6, v0

    move v5, v1

    move v4, v2

    move v7, v15

    :goto_b9
    move/from16 v15, p3

    move/from16 v10, p4

    move/from16 v11, p8

    move-object/from16 v12, p11

    move-object v13, v14

    move/from16 v2, v19

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move/from16 v14, p2

    goto :goto_4f

    :cond_cb
    move v2, v4

    move v1, v5

    move v0, v6

    move v15, v7

    move-object v14, v13

    if-eqz v14, :cond_e8

    move v5, v1

    move v4, v2

    move/from16 v1, p2

    move/from16 v2, p3

    if-ne v1, v2, :cond_e0

    move-object/from16 v1, p11

    .line 40
    invoke-virtual {v1, v14}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    goto :goto_e8

    .line 41
    :cond_e0
    iput v15, v14, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 42
    iput v0, v14, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 43
    iput v5, v14, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 44
    iput v4, v14, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    :cond_e8
    :goto_e8
    sub-float v17, v17, p6

    return v17
.end method

.method static a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z)F
    .registers 27

    move/from16 v2, p2

    move/from16 v3, p3

    if-ltz v2, :cond_2c

    .line 45
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt v3, v0, :cond_2c

    if-gt v2, v3, :cond_2c

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move/from16 v13, p12

    .line 46
    invoke-static/range {v0 .. v13}, Ljoa/zipper/editor/text/Styled;->a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;Landroid/text/TextPaint;Z)F

    move-result v0

    return v0

    :cond_2c
    const/4 v0, 0x0

    return v0
.end method

.method public static clearCharWidthArray()V
    .registers 3

    const/4 v0, 0x0

    .line 1
    :goto_1
    sget-object v1, Ljoa/zipper/editor/text/Styled;->a:[F

    array-length v2, v1

    if-ge v0, v2, :cond_d

    const/high16 v2, -0x40800000    # -1.0f

    .line 2
    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_d
    return-void
.end method

.method public static drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIFIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z)F
    .registers 26

    if-ltz p4, :cond_5

    const/4 v0, 0x1

    const/4 v5, 0x1

    goto :goto_7

    :cond_5
    const/4 v0, -0x1

    const/4 v5, -0x1

    :goto_7
    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    move/from16 v13, p11

    .line 1
    invoke-static/range {v1 .. v13}, Ljoa/zipper/editor/text/Styled;->a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/text/TextPaint;Landroid/text/TextPaint;Z)F

    move-result v0

    return v0
.end method

.method public static getTextWidths(Landroid/graphics/Paint;[CII[F)I
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move-object/from16 v3, p4

    if-eqz v1, :cond_b8

    or-int v4, p2, v2

    if-ltz v4, :cond_b2

    add-int v4, p2, v2

    .line 4
    array-length v5, v1

    if-gt v4, v5, :cond_b2

    array-length v4, v3

    if-gt v2, v4, :cond_b2

    .line 5
    array-length v4, v1

    const/4 v5, 0x0

    if-eqz v4, :cond_b1

    if-nez v2, :cond_1e

    goto/16 :goto_b1

    .line 6
    :cond_1e
    sget-object v4, Ljoa/zipper/editor/text/Styled;->d:[C

    .line 7
    sget-object v6, Ljoa/zipper/editor/text/Styled;->e:[F

    move/from16 v9, p2

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_26
    const/4 v10, 0x1

    if-ge v7, v2, :cond_8d

    .line 8
    aget-char v11, v1, v9

    .line 9
    sget-object v12, Ljoa/zipper/editor/text/Styled;->a:[F

    aget v12, v12, v11

    const/high16 v13, -0x40800000    # -1.0f

    cmpl-float v12, v12, v13

    if-nez v12, :cond_8a

    add-int/lit8 v12, v9, 0x1

    if-ge v12, v2, :cond_63

    .line 10
    invoke-static {v11}, Ljoa/zipper/editor/text/Styled;->isHighSurrogate(C)Z

    move-result v14

    if-eqz v14, :cond_63

    .line 11
    aget-char v14, v1, v12

    .line 12
    invoke-static {v14}, Ljoa/zipper/editor/text/Styled;->isLowSurrogate(C)Z

    move-result v15

    if-eqz v15, :cond_6f

    const/4 v9, 0x2

    new-array v15, v9, [C

    aput-char v11, v15, v5

    aput-char v14, v15, v10

    new-array v13, v9, [F

    .line 13
    invoke-virtual {v0, v15, v5, v9, v13}, Landroid/graphics/Paint;->getTextWidths([CII[F)I

    .line 14
    aget v9, v13, v5

    aget v13, v13, v10

    add-float/2addr v9, v13

    .line 15
    sget-object v13, Ljoa/zipper/editor/text/Styled;->a:[F

    aput v9, v13, v11

    const/4 v15, 0x0

    .line 16
    aput v15, v13, v14

    add-int/lit8 v7, v7, 0x1

    move v9, v12

    goto :goto_8a

    :cond_63
    const/4 v15, 0x0

    .line 17
    invoke-static {v11}, Ljoa/zipper/editor/text/Styled;->isLowSurrogate(C)Z

    move-result v12

    if-eqz v12, :cond_6f

    .line 18
    sget-object v12, Ljoa/zipper/editor/text/Styled;->a:[F

    aput v15, v12, v11

    goto :goto_8a

    :cond_6f
    add-int/lit8 v12, v8, 0x1

    .line 19
    aput-char v11, v4, v8

    .line 20
    array-length v8, v4

    if-ne v12, v8, :cond_89

    .line 21
    invoke-virtual {v0, v4, v5, v12, v6}, Landroid/graphics/Paint;->getTextWidths([CII[F)I

    const/4 v8, 0x0

    :goto_7a
    if-ge v8, v12, :cond_87

    .line 22
    sget-object v11, Ljoa/zipper/editor/text/Styled;->a:[F

    aget-char v13, v4, v8

    aget v14, v6, v8

    aput v14, v11, v13

    add-int/lit8 v8, v8, 0x1

    goto :goto_7a

    :cond_87
    const/4 v8, 0x0

    goto :goto_8a

    :cond_89
    move v8, v12

    :cond_8a
    :goto_8a
    add-int/2addr v9, v10

    add-int/2addr v7, v10

    goto :goto_26

    :cond_8d
    if-lez v8, :cond_a0

    .line 23
    invoke-virtual {v0, v4, v5, v8, v6}, Landroid/graphics/Paint;->getTextWidths([CII[F)I

    const/4 v0, 0x0

    :goto_93
    if-ge v0, v8, :cond_a0

    .line 24
    sget-object v7, Ljoa/zipper/editor/text/Styled;->a:[F

    aget-char v9, v4, v0

    aget v11, v6, v0

    aput v11, v7, v9

    add-int/lit8 v0, v0, 0x1

    goto :goto_93

    :cond_a0
    move/from16 v0, p2

    :goto_a2
    if-ge v5, v2, :cond_b0

    .line 25
    aget-char v4, v1, v0

    .line 26
    sget-object v6, Ljoa/zipper/editor/text/Styled;->a:[F

    aget v4, v6, v4

    aput v4, v3, v5

    add-int/2addr v0, v10

    add-int/lit8 v5, v5, 0x1

    goto :goto_a2

    :cond_b0
    return v2

    :cond_b1
    :goto_b1
    return v5

    .line 27
    :cond_b2
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw v0

    .line 28
    :cond_b8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "text cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_c1

    :goto_c0
    throw v0

    :goto_c1
    goto :goto_c0
.end method

.method public static getTextWidths(Landroid/text/TextPaint;Landroid/text/TextPaint;Landroid/text/Spanned;II[FLandroid/graphics/Paint$FontMetricsInt;)I
    .registers 7

    .line 1
    invoke-virtual {p1, p0}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 2
    invoke-virtual {p1, p6}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 3
    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/text/TextPaint;->getTextWidths(Ljava/lang/CharSequence;II[F)I

    sub-int/2addr p4, p3

    return p4
.end method

.method public static isHighSurrogate(C)Z
    .registers 2

    const/16 v0, 0xff

    if-le p0, v0, :cond_c

    .line 1
    invoke-static {p0}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static isLowSurrogate(C)Z
    .registers 2

    const/16 v0, 0xff

    if-le p0, v0, :cond_c

    .line 1
    invoke-static {p0}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static manualMeasureText(Landroid/text/TextPaint;Ljava/lang/CharSequence;II)F
    .registers 16

    if-eqz p1, :cond_8d

    or-int v0, p2, p3

    sub-int v1, p3, p2

    or-int/2addr v0, v1

    .line 1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    sub-int/2addr v1, p3

    or-int/2addr v0, v1

    if-ltz v0, :cond_87

    .line 2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_86

    if-ne p2, p3, :cond_1a

    goto/16 :goto_86

    .line 3
    :cond_1a
    sget-object v0, Ljoa/zipper/editor/text/Styled;->b:[C

    .line 4
    sget-object v9, Ljoa/zipper/editor/text/Styled;->c:[F

    .line 5
    instance-of v2, p1, Ljoa/zipper/editor/text/SpannableStringBuilder;

    const/4 v10, 0x0

    if-eqz v2, :cond_37

    const/4 v2, 0x1

    new-array v11, v2, [I

    .line 6
    move-object v2, p1

    check-cast v2, Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-object v3, p0

    move v4, p2

    move v5, p3

    move-object v6, v0

    move-object v7, v9

    move-object v8, v11

    .line 7
    invoke-virtual/range {v2 .. v8}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getTextWidth(Landroid/text/TextPaint;II[C[F[I)F

    move-result p1

    add-float/2addr p1, v1

    .line 8
    aget p2, v11, v10

    goto :goto_70

    :cond_37
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_39
    if-ge p2, p3, :cond_6e

    .line 9
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 10
    sget-object v4, Ljoa/zipper/editor/text/Styled;->a:[F

    aget v5, v4, v3

    const/high16 v6, -0x40800000    # -1.0f

    cmpl-float v5, v5, v6

    if-eqz v5, :cond_4d

    .line 11
    aget v3, v4, v3

    add-float/2addr v2, v3

    goto :goto_6b

    :cond_4d
    add-int/lit8 v4, v1, 0x1

    .line 12
    aput-char v3, v0, v1

    .line 13
    array-length v1, v0

    if-ne v4, v1, :cond_6a

    .line 14
    invoke-virtual {p0, v0, v10, v4, v9}, Landroid/text/TextPaint;->getTextWidths([CII[F)I

    const/4 v1, 0x0

    :goto_58
    if-ge v1, v4, :cond_68

    .line 15
    sget-object v3, Ljoa/zipper/editor/text/Styled;->a:[F

    aget-char v5, v0, v1

    aget v6, v9, v1

    aput v6, v3, v5

    .line 16
    aget v3, v9, v1

    add-float/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    :cond_68
    const/4 v1, 0x0

    goto :goto_6b

    :cond_6a
    move v1, v4

    :goto_6b
    add-int/lit8 p2, p2, 0x1

    goto :goto_39

    :cond_6e
    move p2, v1

    move p1, v2

    :goto_70
    if-lez p2, :cond_85

    .line 17
    invoke-virtual {p0, v0, v10, p2, v9}, Landroid/text/TextPaint;->getTextWidths([CII[F)I

    :goto_75
    if-ge v10, p2, :cond_85

    .line 18
    sget-object p0, Ljoa/zipper/editor/text/Styled;->a:[F

    aget-char p3, v0, v10

    aget v1, v9, v10

    aput v1, p0, p3

    .line 19
    aget p0, v9, v10

    add-float/2addr p1, p0

    add-int/lit8 v10, v10, 0x1

    goto :goto_75

    :cond_85
    return p1

    :cond_86
    :goto_86
    return v1

    .line 20
    :cond_87
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    .line 21
    :cond_8d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "text cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_96

    :goto_95
    throw p0

    :goto_96
    goto :goto_95
.end method

.method public static measureText(Landroid/text/TextPaint;Landroid/text/TextPaint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)F
    .registers 20

    move/from16 v2, p3

    move/from16 v3, p4

    if-ltz v2, :cond_25

    .line 1
    invoke-interface/range {p2 .. p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt v3, v0, :cond_25

    if-gt v2, v3, :cond_25

    const/4 v0, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v13, 0x1

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v10, p5

    move-object v11, p0

    move-object v12, p1

    .line 2
    invoke-static/range {v0 .. v13}, Ljoa/zipper/editor/text/Styled;->a(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIIZFIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;Landroid/text/TextPaint;Z)F

    move-result v0

    return v0

    :cond_25
    const/4 v0, 0x0

    return v0
.end method
