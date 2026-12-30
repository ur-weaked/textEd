.class public Ljoa/zipper/editor/text/StaticLayout;
.super Ljoa/zipper/editor/text/Layout;
.source "SourceFile"


# instance fields
.field private A:[C

.field private B:[F

.field private C:Landroid/graphics/Paint$FontMetricsInt;

.field private D:I

.field private E:I

.field private t:I

.field private u:I

.field private v:I

.field private w:I

.field private x:I

.field private y:[I

.field private z:[B


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZ)V
    .registers 22

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    .line 2
    invoke-direct/range {v0 .. v11}, Ljoa/zipper/editor/text/StaticLayout;-><init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;I)V
    .registers 28

    move-object/from16 v15, p0

    move-object/from16 v7, p1

    if-nez p10, :cond_8

    move-object v1, v7

    goto :goto_18

    .line 3
    :cond_8
    instance-of v0, v7, Landroid/text/Spanned;

    if-eqz v0, :cond_12

    new-instance v0, Ljoa/zipper/editor/text/Layout$SpannedEllipsizer;

    invoke-direct {v0, v7}, Ljoa/zipper/editor/text/Layout$SpannedEllipsizer;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_17

    :cond_12
    new-instance v0, Ljoa/zipper/editor/text/Layout$Ellipsizer;

    invoke-direct {v0, v7}, Ljoa/zipper/editor/text/Layout$Ellipsizer;-><init>(Ljava/lang/CharSequence;)V

    :goto_17
    move-object v1, v0

    :goto_18
    move-object/from16 v0, p0

    move-object/from16 v2, p4

    move/from16 v3, p5

    move-object/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/Layout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V

    .line 4
    new-instance v0, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    iput-object v0, v15, Ljoa/zipper/editor/text/StaticLayout;->C:Landroid/graphics/Paint$FontMetricsInt;

    const/4 v0, 0x2

    .line 5
    iput v0, v15, Ljoa/zipper/editor/text/StaticLayout;->w:I

    move/from16 v5, p5

    .line 6
    iput v5, v15, Ljoa/zipper/editor/text/StaticLayout;->x:I

    mul-int v0, v0, v0

    .line 7
    invoke-static {v0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, v15, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    if-eqz p10, :cond_46

    const/4 v0, 0x1

    move/from16 v0, p11

    const/4 v11, 0x1

    goto :goto_4a

    :cond_46
    const/4 v0, 0x0

    move/from16 v0, p11

    const/4 v11, 0x0

    :goto_4a
    int-to-float v12, v0

    const/4 v14, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p9

    move-object/from16 v13, p10

    .line 8
    invoke-virtual/range {v0 .. v14}, Ljoa/zipper/editor/text/StaticLayout;->a(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZZFLjoa/zipper/editor/text/TextUtils$TruncateAt;Z)V

    const/4 v0, 0x0

    .line 9
    iput-object v0, v15, Ljoa/zipper/editor/text/StaticLayout;->z:[B

    .line 10
    iput-object v0, v15, Ljoa/zipper/editor/text/StaticLayout;->A:[C

    .line 11
    iput-object v0, v15, Ljoa/zipper/editor/text/StaticLayout;->B:[F

    .line 12
    iput-object v0, v15, Ljoa/zipper/editor/text/StaticLayout;->C:Landroid/graphics/Paint$FontMetricsInt;

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZ)V
    .registers 18

    .line 1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v0 .. v9}, Ljoa/zipper/editor/text/StaticLayout;-><init>(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZ)V

    return-void
.end method

.method constructor <init>(Z)V
    .registers 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    .line 13
    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/Layout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V

    .line 14
    new-instance p1, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {p1}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/text/StaticLayout;->C:Landroid/graphics/Paint$FontMetricsInt;

    const/4 p1, 0x2

    .line 15
    iput p1, p0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int p1, p1, p1

    .line 16
    invoke-static {p1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    return-void
.end method

.method private a(Ljava/lang/CharSequence;IIIIIIIFF[Ljoa/zipper/editor/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZZI[BIZZZZ[FIILjoa/zipper/editor/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I
    .registers 47

    move-object/from16 v0, p0

    move-object/from16 v1, p11

    move-object/from16 v10, p13

    .line 64
    iget v11, v0, Ljoa/zipper/editor/text/StaticLayout;->t:I

    .line 65
    iget v2, v0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int v12, v11, v2

    add-int/2addr v2, v12

    add-int/lit8 v2, v2, 0x1

    .line 66
    iget-object v3, v0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    .line 67
    array-length v4, v3

    const/4 v13, 0x0

    if-lt v2, v4, :cond_25

    add-int/lit8 v2, v2, 0x1

    .line 68
    invoke-static {v2}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v2

    .line 69
    new-array v2, v2, [I

    .line 70
    array-length v4, v3

    invoke-static {v3, v13, v2, v13, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 71
    iput-object v2, v0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    move-object v14, v2

    goto :goto_26

    :cond_25
    move-object v14, v3

    :goto_26
    move/from16 v2, p4

    if-eqz v1, :cond_75

    .line 72
    iput v2, v10, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    move/from16 v3, p5

    .line 73
    iput v3, v10, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    move/from16 v4, p6

    .line 74
    iput v4, v10, Landroid/graphics/Paint$FontMetricsInt;->top:I

    move/from16 v5, p7

    .line 75
    iput v5, v10, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    const/4 v15, 0x0

    .line 76
    :goto_39
    array-length v2, v1

    if-ge v15, v2, :cond_6c

    .line 77
    aget-object v2, v1, v15

    instance-of v2, v2, Ljoa/zipper/editor/text/style/LineHeightSpan$WithDensity;

    if-eqz v2, :cond_58

    .line 78
    aget-object v2, v1, v15

    check-cast v2, Ljoa/zipper/editor/text/style/LineHeightSpan$WithDensity;

    aget v6, p12, v15

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v7, p8

    move-object/from16 v8, p13

    move-object/from16 v9, p29

    .line 79
    invoke-interface/range {v2 .. v9}, Ljoa/zipper/editor/text/style/LineHeightSpan$WithDensity;->chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;)V

    goto :goto_69

    .line 80
    :cond_58
    aget-object v2, v1, v15

    aget v6, p12, v15

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v7, p8

    move-object/from16 v8, p13

    invoke-interface/range {v2 .. v8}, Ljoa/zipper/editor/text/style/LineHeightSpan;->chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V

    :goto_69
    add-int/lit8 v15, v15, 0x1

    goto :goto_39

    .line 81
    :cond_6c
    iget v1, v10, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 82
    iget v2, v10, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 83
    iget v3, v10, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 84
    iget v4, v10, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    goto :goto_7f

    :cond_75
    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    :goto_7f
    if-nez v11, :cond_8a

    if-eqz p22, :cond_87

    sub-int v5, v3, v1

    .line 85
    iput v5, v0, Ljoa/zipper/editor/text/StaticLayout;->u:I

    :cond_87
    if-eqz p21, :cond_8a

    move v1, v3

    :cond_8a
    if-eqz p20, :cond_95

    if-eqz p22, :cond_92

    sub-int v3, v4, v2

    .line 86
    iput v3, v0, Ljoa/zipper/editor/text/StaticLayout;->v:I

    :cond_92
    if-eqz p21, :cond_95

    move v2, v4

    :cond_95
    if-eqz p15, :cond_b9

    sub-int v3, v2, v1

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v4, p9, v4

    mul-float v3, v3, v4

    add-float v3, v3, p10

    float-to-double v3, v3

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    cmpl-double v9, v3, v5

    if-ltz v9, :cond_b1

    .line 87
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v7

    double-to-int v3, v3

    goto :goto_b8

    .line 88
    :cond_b1
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    neg-double v3, v3

    add-double/2addr v3, v7

    double-to-int v3, v3

    neg-int v3, v3

    :goto_b8
    move v13, v3

    :cond_b9
    add-int/lit8 v3, v12, 0x0

    .line 89
    aput p2, v14, v3

    add-int/lit8 v12, v12, 0x1

    .line 90
    aput p30, v14, v12

    sub-int v1, v2, v1

    add-int/2addr v1, v13

    .line 91
    iput v1, v0, Ljoa/zipper/editor/text/StaticLayout;->D:I

    add-int/2addr v2, v13

    .line 92
    iput v2, v0, Ljoa/zipper/editor/text/StaticLayout;->E:I

    if-eqz p14, :cond_d2

    .line 93
    aget v1, v14, v3

    const/high16 v2, 0x20000000

    or-int/2addr v1, v2

    aput v1, v14, v3

    .line 94
    :cond_d2
    aget v1, v14, v3

    shl-int/lit8 v2, p18, 0x1e

    or-int/2addr v1, v2

    aput v1, v14, v3

    .line 95
    iget v1, v0, Ljoa/zipper/editor/text/StaticLayout;->t:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Ljoa/zipper/editor/text/StaticLayout;->t:I

    return p8
.end method

.method private static final a(CZ)Z
    .registers 6

    const/4 v0, 0x1

    const/16 v1, 0x2e80

    if-lt p0, v1, :cond_a

    const/16 v1, 0x2fff

    if-gt p0, v1, :cond_a

    return v0

    :cond_a
    const/16 v1, 0x3000

    if-ne p0, v1, :cond_f

    return v0

    :cond_f
    const/16 v1, 0x3001

    const/4 v2, 0x0

    if-lt p0, v1, :cond_23

    const/16 v3, 0x303f

    if-gt p0, v3, :cond_23

    if-nez p1, :cond_22

    if-eq p0, v1, :cond_21

    const/16 p1, 0x3002

    if-eq p0, p1, :cond_21

    goto :goto_22

    :cond_21
    return v2

    :cond_22
    :goto_22
    return v0

    :cond_23
    const/16 v1, 0x3040

    if-lt p0, v1, :cond_63

    const/16 v1, 0x309f

    if-gt p0, v1, :cond_63

    if-nez p1, :cond_62

    const/16 p1, 0x3041

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3043

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3045

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3047

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3049

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3063

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3083

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3085

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3087

    if-eq p0, p1, :cond_61

    const/16 p1, 0x308e

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3095

    if-eq p0, p1, :cond_61

    const/16 p1, 0x3096

    if-eq p0, p1, :cond_61

    packed-switch p0, :pswitch_data_f0

    goto :goto_62

    :cond_61
    :pswitch_61
    return v2

    :cond_62
    :goto_62
    return v0

    :cond_63
    const/16 v1, 0x30a0

    if-lt p0, v1, :cond_a5

    const/16 v3, 0x30ff

    if-gt p0, v3, :cond_a5

    if-nez p1, :cond_a4

    if-eq p0, v1, :cond_a3

    const/16 p1, 0x30a1

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30a3

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30a5

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30a7

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30a9

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30c3

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30e3

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30e5

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30e7

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30ee

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30f5

    if-eq p0, p1, :cond_a3

    const/16 p1, 0x30f6

    if-eq p0, p1, :cond_a3

    packed-switch p0, :pswitch_data_fc

    goto :goto_a4

    :cond_a3
    :pswitch_a3
    return v2

    :cond_a4
    :goto_a4
    return v0

    :cond_a5
    const/16 p1, 0x3400

    if-lt p0, p1, :cond_ae

    const/16 p1, 0x4db5

    if-gt p0, p1, :cond_ae

    return v0

    :cond_ae
    const/16 p1, 0x4e00

    if-lt p0, p1, :cond_b8

    const p1, 0x9fbb

    if-gt p0, p1, :cond_b8

    return v0

    :cond_b8
    const p1, 0xf900

    if-lt p0, p1, :cond_c3

    const p1, 0xfad9

    if-gt p0, p1, :cond_c3

    return v0

    :cond_c3
    const p1, 0xa000

    if-lt p0, p1, :cond_ce

    const p1, 0xa48f

    if-gt p0, p1, :cond_ce

    return v0

    :cond_ce
    const p1, 0xa490

    if-lt p0, p1, :cond_d9

    const p1, 0xa4cf

    if-gt p0, p1, :cond_d9

    return v0

    :cond_d9
    const p1, 0xfe62

    if-lt p0, p1, :cond_e4

    const p1, 0xfe66

    if-gt p0, p1, :cond_e4

    return v0

    :cond_e4
    const p1, 0xff10

    if-lt p0, p1, :cond_ef

    const p1, 0xff19

    if-gt p0, p1, :cond_ef

    return v0

    :cond_ef
    return v2

    :pswitch_data_f0
    .packed-switch 0x309b
        :pswitch_61
        :pswitch_61
        :pswitch_61
        :pswitch_61
    .end packed-switch

    :pswitch_data_fc
    .packed-switch 0x30fb
        :pswitch_a3
        :pswitch_a3
        :pswitch_a3
        :pswitch_a3
    .end packed-switch
.end method


# virtual methods
.method a(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZZFLjoa/zipper/editor/text/TextUtils$TruncateAt;Z)V
    .registers 91

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move/from16 v13, p2

    move/from16 v12, p3

    move-object/from16 v11, p4

    const/4 v10, 0x0

    .line 1
    iput v10, v15, Ljoa/zipper/editor/text/StaticLayout;->t:I

    const/16 v31, 0x0

    const/4 v9, 0x1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p7, v0

    if-nez v0, :cond_1e

    cmpl-float v0, p8, v31

    if-eqz v0, :cond_1b

    goto :goto_1e

    :cond_1b
    const/16 v32, 0x0

    goto :goto_20

    :cond_1e
    :goto_1e
    const/16 v32, 0x1

    .line 2
    :goto_20
    iget-object v7, v15, Ljoa/zipper/editor/text/StaticLayout;->C:Landroid/graphics/Paint$FontMetricsInt;

    const/16 v33, 0x0

    .line 3
    new-instance v0, Lg/a/a;

    invoke-direct {v0, v9}, Lg/a/a;-><init>(I)V

    .line 4
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/16 v6, 0xa

    if-lez v1, :cond_5a

    .line 5
    instance-of v0, v14, Ljoa/zipper/editor/text/SpannableStringBuilder;

    if-eqz v0, :cond_3d

    .line 6
    move-object v0, v14

    check-cast v0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    invoke-virtual {v0, v13, v12}, Ljoa/zipper/editor/text/SpannableStringBuilder;->findReturnCharList(II)Lg/a/a;

    move-result-object v0

    goto :goto_53

    .line 7
    :cond_3d
    new-instance v0, Lg/a/a;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Lg/a/a;-><init>(I)V

    move v1, v13

    :goto_45
    if-ge v1, v12, :cond_53

    .line 8
    invoke-interface {v14, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    if-ne v2, v6, :cond_50

    .line 9
    invoke-virtual {v0, v1}, Lg/a/a;->a(I)V

    :cond_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 10
    :cond_53
    :goto_53
    invoke-virtual {v0}, Lg/a/a;->a()I

    move-result v1

    move-object v5, v0

    move v4, v1

    goto :goto_5c

    :cond_5a
    move-object v5, v0

    const/4 v4, 0x0

    :goto_5c
    const/16 v34, -0x1

    if-lez v4, :cond_65

    .line 11
    invoke-virtual {v5, v10}, Lg/a/a;->c(I)I

    move-result v0

    goto :goto_66

    :cond_65
    const/4 v0, -0x1

    :goto_66
    if-ltz v0, :cond_6b

    sub-int v1, v0, v13

    goto :goto_6d

    :cond_6b
    sub-int v1, v12, v13

    .line 12
    :goto_6d
    iget-object v2, v15, Ljoa/zipper/editor/text/StaticLayout;->z:[B

    if-nez v2, :cond_8c

    add-int/2addr v1, v9

    .line 13
    invoke-static {v1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result v2

    new-array v2, v2, [B

    iput-object v2, v15, Ljoa/zipper/editor/text/StaticLayout;->z:[B

    .line 14
    invoke-static {v1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealCharArraySize(I)I

    move-result v2

    new-array v2, v2, [C

    iput-object v2, v15, Ljoa/zipper/editor/text/StaticLayout;->A:[C

    mul-int/lit8 v1, v1, 0x2

    .line 15
    invoke-static {v1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v1

    new-array v1, v1, [F

    iput-object v1, v15, Ljoa/zipper/editor/text/StaticLayout;->B:[F

    .line 16
    :cond_8c
    iget-object v1, v15, Ljoa/zipper/editor/text/StaticLayout;->z:[B

    .line 17
    iget-object v2, v15, Ljoa/zipper/editor/text/StaticLayout;->A:[C

    .line 18
    iget-object v3, v15, Ljoa/zipper/editor/text/StaticLayout;->B:[F

    const/16 v35, 0x1

    .line 19
    invoke-virtual {v11, v7}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 20
    iget v8, v7, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 21
    iget v9, v7, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 22
    iget v6, v7, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 23
    iget v10, v7, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    const/16 v18, 0x1

    const/16 v19, 0x0

    :goto_a3
    if-gt v13, v12, :cond_751

    move/from16 v20, v0

    .line 24
    iget-boolean v0, v15, Ljoa/zipper/editor/text/Layout;->a:Z

    if-nez v0, :cond_751

    if-eqz v18, :cond_b6

    move/from16 v37, v19

    move/from16 v0, v20

    const/16 v36, 0x0

    move/from16 v20, v4

    goto :goto_d5

    :cond_b6
    move/from16 v0, v19

    :goto_b8
    move/from16 v20, v4

    if-ge v0, v4, :cond_cb

    .line 25
    invoke-virtual {v5, v0}, Lg/a/a;->c(I)I

    move-result v4

    if-lt v4, v13, :cond_c6

    move/from16 v19, v0

    move v0, v4

    goto :goto_cc

    :cond_c6
    add-int/lit8 v0, v0, 0x1

    move/from16 v4, v20

    goto :goto_b8

    :cond_cb
    const/4 v0, -0x1

    .line 26
    :goto_cc
    iget-boolean v4, v15, Ljoa/zipper/editor/text/Layout;->a:Z

    if-eqz v4, :cond_d1

    return-void

    :cond_d1
    move/from16 v36, v18

    move/from16 v37, v19

    :goto_d5
    if-gez v0, :cond_d9

    move v4, v12

    goto :goto_dc

    :cond_d9
    add-int/lit8 v0, v0, 0x1

    move v4, v0

    :goto_dc
    const/16 v38, 0x0

    sub-int v0, v4, v13

    move-object/from16 v18, v5

    .line 27
    array-length v5, v1

    if-le v0, v5, :cond_ed

    .line 28
    invoke-static {v0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result v1

    new-array v1, v1, [B

    .line 29
    iput-object v1, v15, Ljoa/zipper/editor/text/StaticLayout;->z:[B

    :cond_ed
    move-object/from16 v39, v1

    .line 30
    array-length v1, v2

    if-le v0, v1, :cond_fc

    .line 31
    invoke-static {v0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealCharArraySize(I)I

    move-result v1

    new-array v1, v1, [C

    .line 32
    iput-object v1, v15, Ljoa/zipper/editor/text/StaticLayout;->A:[C

    move-object v5, v1

    goto :goto_fd

    :cond_fc
    move-object v5, v2

    :goto_fd
    mul-int/lit8 v1, v0, 0x2

    .line 33
    array-length v2, v3

    if-le v1, v2, :cond_10b

    .line 34
    invoke-static {v1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v1

    new-array v1, v1, [F

    .line 35
    iput-object v1, v15, Ljoa/zipper/editor/text/StaticLayout;->B:[F

    move-object v3, v1

    :cond_10b
    const/4 v1, 0x0

    .line 36
    invoke-static {v14, v13, v4, v5, v1}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    const/4 v1, 0x0

    :goto_110
    if-ge v1, v0, :cond_122

    .line 37
    aget-char v2, v5, v1

    move-object/from16 v19, v7

    const/16 v7, 0x590

    if-lt v2, v7, :cond_11d

    const/16 v40, 0x0

    goto :goto_126

    :cond_11d
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v7, v19

    goto :goto_110

    :cond_122
    move-object/from16 v19, v7

    const/16 v40, 0x1

    :goto_126
    if-ne v13, v13, :cond_12a

    const/4 v1, 0x1

    goto :goto_12b

    :cond_12a
    const/4 v1, 0x0

    .line 38
    :goto_12b
    iget-boolean v2, v15, Ljoa/zipper/editor/text/Layout;->a:Z

    if-eqz v2, :cond_130

    return-void

    :cond_130
    move/from16 v41, p5

    move/from16 v26, v1

    move v1, v13

    move v7, v1

    move/from16 v42, v7

    move/from16 v44, v42

    const/4 v2, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v43, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x1

    :goto_153
    if-ge v7, v4, :cond_6a4

    move/from16 v47, v2

    .line 39
    iget-boolean v2, v15, Ljoa/zipper/editor/text/Layout;->a:Z

    if-nez v2, :cond_6a1

    .line 40
    invoke-virtual {v11, v14, v7, v4, v3}, Landroid/text/TextPaint;->getTextWidths(Ljava/lang/CharSequence;II[F)I

    sub-int v2, v7, v13

    add-int/2addr v2, v0

    sub-int v11, v4, v7

    move/from16 v48, v7

    const/4 v7, 0x0

    .line 41
    invoke-static {v3, v7, v3, v2, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v49, v25

    move/from16 v12, v29

    move/from16 v2, v30

    move/from16 v7, v41

    move/from16 v50, v42

    move/from16 v51, v44

    move/from16 v11, v47

    move/from16 v42, v10

    move/from16 v25, v21

    move/from16 v21, v23

    move/from16 v23, v24

    move/from16 v41, v26

    move/from16 v24, v1

    move v10, v4

    move/from16 v26, v9

    move/from16 v1, v27

    move/from16 v9, v48

    :goto_18a
    if-ge v9, v10, :cond_635

    move/from16 v27, v11

    .line 42
    iget-boolean v11, v15, Ljoa/zipper/editor/text/Layout;->a:Z

    if-nez v11, :cond_61b

    sub-int v11, v9, v13

    .line 43
    aget-char v15, v5, v11

    move-object/from16 v44, v5

    const/16 v5, 0xa

    if-ne v15, v5, :cond_1a8

    if-nez v28, :cond_1a3

    move/from16 v52, p14

    move/from16 v47, v12

    goto :goto_1d5

    :cond_1a3
    :goto_1a3
    move/from16 v47, v12

    move/from16 v52, v28

    goto :goto_1d5

    :cond_1a8
    const/16 v5, 0x9

    if-ne v15, v5, :cond_1b6

    const/4 v5, 0x0

    .line 44
    invoke-static {v14, v13, v4, v12, v5}, Ljoa/zipper/editor/text/Layout;->a(Ljava/lang/CharSequence;IIF[Ljava/lang/Object;)F

    move-result v12

    move/from16 v47, v12

    const/16 v52, 0x1

    goto :goto_1d5

    :cond_1b6
    const v5, 0xd800

    if-lt v15, v5, :cond_1c8

    const v5, 0xdfff

    if-gt v15, v5, :cond_1c8

    add-int/lit8 v5, v9, 0x1

    if-ge v5, v10, :cond_1c8

    add-int/2addr v11, v0

    .line 45
    aget v5, v3, v11

    goto :goto_1d3

    :cond_1c8
    const/16 v5, 0x3000

    if-ne v15, v5, :cond_1d0

    if-nez v28, :cond_1d0

    move/from16 v28, p14

    :cond_1d0
    add-int/2addr v11, v0

    .line 46
    aget v5, v3, v11

    :goto_1d3
    add-float/2addr v12, v5

    goto :goto_1a3

    :goto_1d5
    int-to-float v5, v7

    cmpg-float v5, v47, v5

    if-gtz v5, :cond_30c

    add-int/lit8 v5, v9, 0x1

    if-ge v8, v2, :cond_1df

    move v2, v8

    :cond_1df
    if-ge v6, v1, :cond_1e2

    move v1, v6

    :cond_1e2
    move/from16 v12, v42

    move/from16 v42, v8

    move/from16 v8, v27

    if-le v12, v8, :cond_1eb

    move v8, v12

    :cond_1eb
    move/from16 v11, v26

    move/from16 v26, v7

    move/from16 v7, v25

    move/from16 v53, v0

    if-le v11, v7, :cond_1f6

    move v7, v11

    :cond_1f6
    const/16 v0, 0x20

    if-eq v15, v0, :cond_295

    const/16 v0, 0x9

    if-eq v15, v0, :cond_295

    const/16 v0, 0x2e

    if-eq v15, v0, :cond_214

    const/16 v0, 0x2c

    if-eq v15, v0, :cond_214

    const/16 v0, 0x3a

    if-eq v15, v0, :cond_214

    const/16 v0, 0x3b

    if-ne v15, v0, :cond_20f

    goto :goto_214

    :cond_20f
    move/from16 v27, v12

    move/from16 v12, v24

    goto :goto_231

    :cond_214
    :goto_214
    add-int/lit8 v0, v9, -0x1

    move/from16 v27, v12

    move/from16 v12, v24

    if-lt v0, v12, :cond_225

    sub-int/2addr v0, v13

    .line 47
    aget-char v0, v44, v0

    .line 48
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_231

    :cond_225
    if-ge v5, v10, :cond_291

    sub-int v0, v5, v13

    aget-char v0, v44, v0

    .line 49
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-eqz v0, :cond_291

    :cond_231
    :goto_231
    const/16 v0, 0x2f

    if-eq v15, v0, :cond_239

    const/16 v0, 0x2d

    if-ne v15, v0, :cond_245

    :cond_239
    if-ge v5, v10, :cond_291

    sub-int v0, v5, v13

    aget-char v0, v44, v0

    .line 50
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-eqz v0, :cond_291

    :cond_245
    const/16 v0, 0x2e80

    if-lt v15, v0, :cond_263

    const/4 v0, 0x1

    .line 51
    invoke-static {v15, v0}, Ljoa/zipper/editor/text/StaticLayout;->a(CZ)Z

    move-result v15

    if-eqz v15, :cond_260

    if-ge v5, v10, :cond_260

    sub-int v15, v5, v13

    aget-char v15, v44, v15

    move/from16 v24, v11

    const/4 v11, 0x0

    .line 52
    invoke-static {v15, v11}, Ljoa/zipper/editor/text/StaticLayout;->a(CZ)Z

    move-result v15

    if-eqz v15, :cond_267

    goto :goto_29d

    :cond_260
    move/from16 v24, v11

    goto :goto_266

    :cond_263
    move/from16 v24, v11

    const/4 v0, 0x1

    :goto_266
    const/4 v11, 0x0

    :cond_267
    move/from16 v71, v4

    move/from16 v55, v6

    move/from16 v25, v7

    move v11, v8

    move v15, v13

    move-object/from16 p6, v19

    move/from16 v57, v20

    move/from16 v51, v24

    move/from16 v7, v26

    move/from16 v54, v27

    move/from16 v56, v42

    move-object/from16 v58, v44

    move/from16 v45, v47

    move/from16 v13, v48

    move/from16 v42, v53

    const/16 v65, 0x1

    const/16 v67, 0x0

    move-object/from16 v53, v3

    move/from16 v24, v12

    move-object/from16 v44, v18

    move/from16 v12, v45

    goto/16 :goto_5f6

    :cond_291
    move/from16 v24, v11

    const/4 v0, 0x1

    goto :goto_29c

    :cond_295
    move/from16 v27, v12

    move/from16 v12, v24

    const/4 v0, 0x1

    move/from16 v24, v11

    :goto_29c
    const/4 v11, 0x0

    :goto_29d
    move/from16 v15, v23

    if-ge v2, v15, :cond_2a2

    move v15, v2

    :cond_2a2
    move/from16 v11, v22

    if-ge v1, v11, :cond_2a7

    move v11, v1

    :cond_2a7
    move/from16 v0, v21

    if-le v8, v0, :cond_2ac

    move v0, v8

    :cond_2ac
    move/from16 v21, v11

    move/from16 v11, v49

    move/from16 v71, v4

    move/from16 v50, v5

    move/from16 v55, v6

    move/from16 v25, v7

    if-le v7, v11, :cond_2de

    move/from16 v49, v25

    move v11, v8

    move/from16 v23, v15

    move-object/from16 p6, v19

    move/from16 v57, v20

    move/from16 v22, v21

    move/from16 v51, v24

    move/from16 v7, v26

    move/from16 v54, v27

    move/from16 v56, v42

    move-object/from16 v58, v44

    move/from16 v43, v47

    move/from16 v45, v43

    move/from16 v42, v53

    const/16 v65, 0x1

    const/16 v67, 0x0

    move/from16 v21, v0

    move-object/from16 v53, v3

    goto :goto_301

    :cond_2de
    move/from16 v49, v11

    move/from16 v23, v15

    move-object/from16 p6, v19

    move/from16 v57, v20

    move/from16 v22, v21

    move/from16 v51, v24

    move/from16 v7, v26

    move/from16 v54, v27

    move/from16 v56, v42

    move-object/from16 v58, v44

    move/from16 v43, v47

    move/from16 v45, v43

    move/from16 v42, v53

    const/16 v65, 0x1

    const/16 v67, 0x0

    move/from16 v21, v0

    move-object/from16 v53, v3

    move v11, v8

    :goto_301
    move/from16 v24, v12

    move v15, v13

    move-object/from16 v44, v18

    move/from16 v12, v45

    move/from16 v13, v48

    goto/16 :goto_5f6

    :cond_30c
    move/from16 v53, v0

    move/from16 v0, v21

    move/from16 v15, v23

    move/from16 v12, v24

    move/from16 v24, v26

    move/from16 v11, v49

    move/from16 v26, v7

    move/from16 v7, v25

    move/from16 v75, v42

    move/from16 v42, v8

    move/from16 v8, v27

    move/from16 v27, v75

    if-eqz p11, :cond_479

    move/from16 v5, v50

    if-eq v5, v12, :cond_3f7

    :goto_32a
    if-ge v5, v10, :cond_344

    sub-int v21, v5, v13

    move/from16 v23, v0

    .line 53
    aget-char v0, v44, v21

    move/from16 v21, v1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_33f

    add-int/lit8 v5, v5, 0x1

    move/from16 v1, v21

    move/from16 v0, v23

    goto :goto_32a

    :cond_33f
    move/from16 v1, p3

    move/from16 v49, v23

    goto :goto_34a

    :cond_344
    move/from16 v21, v1

    move/from16 v1, p3

    move/from16 v49, v0

    :goto_34a
    if-ne v5, v1, :cond_34f

    const/16 v23, 0x1

    goto :goto_351

    :cond_34f
    const/16 v23, 0x0

    :goto_351
    const/4 v0, 0x0

    move/from16 v25, v8

    move/from16 v54, v42

    move v8, v0

    move/from16 v42, v53

    const/16 v28, 0x1

    move-object/from16 v0, p0

    move/from16 v55, v21

    move/from16 v50, v22

    move-object/from16 v1, p1

    move/from16 v56, v2

    move v2, v12

    move-object/from16 v53, v3

    move v3, v5

    move v12, v4

    move/from16 v57, v20

    move/from16 v4, v50

    move/from16 v59, v5

    move-object/from16 v58, v44

    const/16 v16, 0xa

    move-object/from16 v44, v18

    move/from16 v5, v49

    move/from16 v60, v6

    move v6, v15

    move/from16 v62, v7

    move-object/from16 p6, v19

    move/from16 v61, v48

    move/from16 v48, v26

    move v7, v11

    move/from16 v63, v9

    move/from16 v64, v24

    const/16 v65, 0x1

    move/from16 v9, p7

    move/from16 v66, v10

    move/from16 v68, v27

    const/16 v67, 0x0

    move/from16 v10, p8

    move/from16 v70, v11

    move/from16 v69, v25

    move-object/from16 v11, v38

    move/from16 v71, v12

    move/from16 v72, v15

    move/from16 v15, p3

    move-object/from16 v12, v33

    move/from16 v73, v13

    move-object/from16 v13, p6

    move/from16 v14, v52

    move/from16 v15, v32

    move/from16 v16, v73

    move-object/from16 v17, v39

    move/from16 v18, v35

    move/from16 v19, v40

    move/from16 v20, v23

    move/from16 v21, p9

    move/from16 v22, p10

    move-object/from16 v23, v53

    move/from16 v24, v73

    move/from16 v25, v42

    move-object/from16 v26, p13

    move/from16 v27, p12

    move/from16 v28, v43

    move-object/from16 v29, p4

    move/from16 v30, v41

    .line 54
    invoke-direct/range {v0 .. v30}, Ljoa/zipper/editor/text/StaticLayout;->a(Ljava/lang/CharSequence;IIIIIIIFF[Ljoa/zipper/editor/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZZI[BIZZZZ[FIILjoa/zipper/editor/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I

    move/from16 v12, v47

    move/from16 v7, v48

    move/from16 v21, v49

    move/from16 v22, v50

    move/from16 v5, v51

    move/from16 v1, v55

    move/from16 v2, v56

    move/from16 v24, v59

    move/from16 v50, v24

    move/from16 v55, v60

    move/from16 v13, v61

    move/from16 v25, v62

    move/from16 v9, v63

    move/from16 v51, v64

    move/from16 v10, v66

    move/from16 v11, v69

    move/from16 v49, v70

    move/from16 v23, v72

    move/from16 v15, v73

    move/from16 v56, v54

    move/from16 v54, v68

    goto/16 :goto_5f6

    :cond_3f7
    move/from16 v49, v0

    move/from16 v55, v1

    move/from16 v56, v2

    move/from16 v71, v4

    move/from16 v60, v6

    move/from16 v62, v7

    move/from16 v69, v8

    move/from16 v63, v9

    move/from16 v66, v10

    move/from16 v70, v11

    move/from16 v73, v13

    move/from16 v72, v15

    move-object/from16 p6, v19

    move/from16 v57, v20

    move/from16 v50, v22

    move/from16 v64, v24

    move/from16 v68, v27

    move/from16 v54, v42

    move-object/from16 v58, v44

    move/from16 v61, v48

    move/from16 v42, v53

    const/16 v65, 0x1

    const/16 v67, 0x0

    move-object/from16 v53, v3

    move-object/from16 v44, v18

    move/from16 v48, v26

    add-int/lit8 v9, v63, 0x1

    move/from16 v15, v54

    move/from16 v6, v56

    if-ge v15, v6, :cond_435

    move v10, v15

    goto :goto_436

    :cond_435
    move v10, v6

    :goto_436
    move/from16 v4, v55

    move/from16 v14, v60

    if-ge v14, v4, :cond_43d

    move v4, v14

    :cond_43d
    move/from16 v13, v68

    move/from16 v7, v69

    if-le v13, v7, :cond_444

    move v7, v13

    :cond_444
    move/from16 v2, v62

    move/from16 v3, v64

    if-le v3, v2, :cond_44f

    move/from16 v25, v3

    move/from16 v51, v25

    goto :goto_453

    :cond_44f
    move/from16 v25, v2

    move/from16 v51, v3

    :goto_453
    move v1, v4

    move v11, v7

    move v2, v10

    move/from16 v24, v12

    move/from16 v54, v13

    move/from16 v55, v14

    move/from16 v56, v15

    move/from16 v12, v47

    move/from16 v45, v12

    move/from16 v7, v48

    move/from16 v21, v49

    move/from16 v22, v50

    move/from16 v13, v61

    move/from16 v10, v66

    move/from16 v49, v70

    move/from16 v23, v72

    move/from16 v15, v73

    move/from16 v50, v5

    move v5, v9

    move/from16 v9, v63

    goto/16 :goto_5f6

    :cond_479
    move/from16 v49, v0

    move/from16 v71, v4

    move v14, v6

    move/from16 v66, v10

    move/from16 v70, v11

    move/from16 v73, v13

    move/from16 v72, v15

    move-object/from16 p6, v19

    move/from16 v57, v20

    move/from16 v13, v27

    move/from16 v15, v42

    move-object/from16 v58, v44

    move/from16 v61, v48

    move/from16 v5, v50

    move/from16 v42, v53

    const/16 v65, 0x1

    const/16 v67, 0x0

    move v4, v1

    move v6, v2

    move-object/from16 v53, v3

    move v2, v7

    move v7, v8

    move-object/from16 v44, v18

    move/from16 v50, v22

    move/from16 v3, v24

    move/from16 v48, v26

    if-eq v5, v12, :cond_517

    move v10, v5

    move/from16 v9, v66

    :goto_4ad
    move/from16 v7, v73

    if-ge v10, v9, :cond_4be

    sub-int v0, v10, v7

    .line 55
    aget-char v0, v58, v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_4be

    add-int/lit8 v10, v10, 0x1

    move/from16 v73, v7

    goto :goto_4ad

    :cond_4be
    move/from16 v6, p3

    if-ne v10, v6, :cond_4c5

    const/16 v20, 0x1

    goto :goto_4c7

    :cond_4c5
    const/16 v20, 0x0

    :goto_4c7
    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v0, 0x0

    move v5, v12

    move-object v12, v0

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v5

    move/from16 v51, v3

    move v3, v10

    move/from16 v4, v50

    move/from16 v5, v49

    move/from16 v6, v72

    move/from16 v73, v7

    move/from16 v7, v70

    move/from16 v47, v9

    move/from16 v9, p7

    move/from16 v49, v10

    move/from16 v10, p8

    move/from16 v54, v13

    move-object/from16 v13, p6

    move/from16 v55, v14

    move/from16 v14, v52

    move/from16 v56, v15

    move/from16 v15, v32

    move/from16 v16, v73

    move-object/from16 v17, v39

    move/from16 v19, v40

    move/from16 v21, p9

    move/from16 v22, p10

    move-object/from16 v23, v53

    move/from16 v24, v73

    move/from16 v25, v42

    move-object/from16 v26, p13

    move/from16 v27, p12

    move/from16 v28, v43

    move-object/from16 v29, p4

    move/from16 v30, v41

    .line 56
    invoke-direct/range {v0 .. v30}, Ljoa/zipper/editor/text/StaticLayout;->a(Ljava/lang/CharSequence;IIIIIIIFF[Ljoa/zipper/editor/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZZI[BIZZZZ[FIILjoa/zipper/editor/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I

    :goto_511
    move/from16 v2, v49

    :goto_513
    move/from16 v13, v61

    goto/16 :goto_5c0

    :cond_517
    move v5, v12

    move/from16 v54, v13

    move/from16 v55, v14

    move/from16 v56, v15

    move/from16 v15, v51

    move/from16 v47, v66

    move/from16 v51, v3

    if-eq v15, v5, :cond_56b

    move/from16 v14, p3

    if-ne v15, v14, :cond_52d

    const/16 v20, 0x1

    goto :goto_52f

    :cond_52d
    const/16 v20, 0x0

    :goto_52f
    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v21, v2

    move v2, v5

    move v3, v15

    move v5, v7

    move/from16 v7, v21

    move/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v13, p6

    move/from16 v14, v52

    move/from16 v59, v15

    move/from16 v15, v32

    move/from16 v16, v73

    move-object/from16 v17, v39

    move/from16 v19, v40

    move/from16 v21, p9

    move/from16 v22, p10

    move-object/from16 v23, v53

    move/from16 v24, v73

    move/from16 v25, v42

    move-object/from16 v26, p13

    move/from16 v27, p12

    move/from16 v28, v45

    move-object/from16 v29, p4

    move/from16 v30, v41

    .line 57
    invoke-direct/range {v0 .. v30}, Ljoa/zipper/editor/text/StaticLayout;->a(Ljava/lang/CharSequence;IIIIIIIFF[Ljoa/zipper/editor/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZZI[BIZZZZ[FIILjoa/zipper/editor/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I

    move/from16 v2, v59

    goto :goto_513

    :cond_56b
    add-int/lit8 v15, v5, 0x1

    move-object/from16 v14, p6

    .line 58
    iget v4, v14, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iget v6, v14, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget v7, v14, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iget v9, v14, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    move/from16 v13, p3

    move/from16 v10, v73

    if-ne v15, v13, :cond_580

    const/16 v20, 0x1

    goto :goto_582

    :cond_580
    const/16 v20, 0x0

    :goto_582
    sub-int v24, v5, v10

    aget v28, v53, v24

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v5

    move v3, v15

    move v5, v6

    move v6, v7

    move v7, v9

    move/from16 v9, p7

    move/from16 v73, v10

    move/from16 v10, p8

    move-object v13, v14

    move-object/from16 p6, v14

    move/from16 v14, v52

    move/from16 v49, v15

    move/from16 v15, v32

    move/from16 v16, v73

    move-object/from16 v17, v39

    move/from16 v19, v40

    move/from16 v21, p9

    move/from16 v22, p10

    move-object/from16 v23, v53

    move/from16 v24, v73

    move/from16 v25, v42

    move-object/from16 v26, p13

    move/from16 v27, p12

    move-object/from16 v29, p4

    move/from16 v30, v41

    invoke-direct/range {v0 .. v30}, Ljoa/zipper/editor/text/StaticLayout;->a(Ljava/lang/CharSequence;IIIIIIIFF[Ljoa/zipper/editor/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZZI[BIZZZZ[FIILjoa/zipper/editor/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I

    goto/16 :goto_511

    :goto_5c0
    if-ge v2, v13, :cond_5c5

    move v9, v2

    move v10, v9

    goto :goto_5ca

    :cond_5c5
    add-int/lit8 v0, v2, -0x1

    move v9, v0

    move/from16 v10, v47

    :goto_5ca
    move/from16 v15, v73

    if-ne v2, v15, :cond_5d0

    const/4 v0, 0x1

    goto :goto_5d1

    :cond_5d0
    const/4 v0, 0x0

    :goto_5d1
    add-int/lit8 v46, v46, -0x1

    if-gtz v46, :cond_5df

    move/from16 v7, p5

    move/from16 v41, v0

    move v5, v2

    move/from16 v24, v5

    move/from16 v50, v24

    goto :goto_5e8

    :cond_5df
    move/from16 v41, v0

    move v5, v2

    move/from16 v24, v5

    move/from16 v50, v24

    move/from16 v7, v48

    :goto_5e8
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v49, 0x0

    :goto_5f6
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v14, p1

    move-object/from16 v19, p6

    move/from16 v48, v13

    move v13, v15

    move/from16 v0, v42

    move-object/from16 v18, v44

    move/from16 v26, v51

    move/from16 v28, v52

    move-object/from16 v3, v53

    move/from16 v42, v54

    move/from16 v6, v55

    move/from16 v8, v56

    move/from16 v20, v57

    move/from16 v4, v71

    move-object/from16 v15, p0

    move/from16 v51, v5

    move-object/from16 v5, v58

    goto/16 :goto_18a

    :cond_61b
    move-object/from16 v53, v3

    move/from16 v71, v4

    move-object/from16 v58, v5

    move/from16 v55, v6

    move/from16 v48, v7

    move/from16 v56, v8

    move/from16 v47, v10

    move v15, v13

    move-object/from16 v44, v18

    move-object/from16 p6, v19

    move/from16 v57, v20

    move/from16 v72, v23

    move/from16 v7, v27

    goto :goto_64d

    :cond_635
    move-object/from16 v53, v3

    move/from16 v71, v4

    move-object/from16 v58, v5

    move/from16 v55, v6

    move/from16 v48, v7

    move/from16 v56, v8

    move/from16 v47, v10

    move v7, v11

    move v15, v13

    move-object/from16 v44, v18

    move-object/from16 p6, v19

    move/from16 v57, v20

    move/from16 v72, v23

    :goto_64d
    move/from16 v54, v42

    move/from16 v70, v49

    move/from16 v5, v50

    move/from16 v59, v51

    const/16 v65, 0x1

    const/16 v67, 0x0

    move/from16 v42, v0

    move v4, v1

    move v6, v2

    move/from16 v49, v21

    move/from16 v50, v22

    move/from16 v1, v24

    move/from16 v21, v25

    move/from16 v51, v26

    move-object/from16 v14, p1

    move-object/from16 v11, p4

    move-object/from16 v19, p6

    move/from16 v27, v4

    move/from16 v30, v6

    move v2, v7

    move/from16 v29, v12

    move v13, v15

    move/from16 v26, v41

    move/from16 v0, v42

    move-object/from16 v18, v44

    move/from16 v7, v47

    move/from16 v41, v48

    move/from16 v23, v49

    move/from16 v22, v50

    move/from16 v9, v51

    move-object/from16 v3, v53

    move/from16 v10, v54

    move/from16 v6, v55

    move/from16 v8, v56

    move/from16 v20, v57

    move/from16 v44, v59

    move/from16 v25, v70

    move/from16 v4, v71

    move/from16 v24, v72

    move-object/from16 v15, p0

    move/from16 v12, p3

    move/from16 v42, v5

    move-object/from16 v5, v58

    goto/16 :goto_153

    :cond_6a1
    move/from16 v42, v0

    goto :goto_6a8

    :cond_6a4
    move/from16 v42, v0

    move/from16 v47, v2

    :goto_6a8
    move-object/from16 v53, v3

    move-object/from16 v58, v5

    move/from16 v55, v6

    move/from16 v56, v8

    move/from16 v51, v9

    move/from16 v54, v10

    move v15, v13

    move-object/from16 v44, v18

    move-object/from16 p6, v19

    move/from16 v57, v20

    const/16 v65, 0x1

    const/16 v67, 0x0

    move v14, v4

    if-eq v14, v1, :cond_722

    or-int v0, v30, v21

    or-int v0, v0, v47

    or-int v0, v0, v27

    if-nez v0, :cond_6d3

    move/from16 v7, v51

    move/from16 v5, v54

    move/from16 v4, v55

    move/from16 v6, v56

    goto :goto_6db

    :cond_6d3
    move/from16 v7, v21

    move/from16 v4, v27

    move/from16 v6, v30

    move/from16 v5, v47

    :goto_6db
    move/from16 v13, p3

    if-ne v1, v15, :cond_6e2

    const/16 v30, 0x1

    goto :goto_6e4

    :cond_6e2
    const/16 v30, 0x0

    :goto_6e4
    if-ne v14, v13, :cond_6e9

    const/16 v20, 0x1

    goto :goto_6eb

    :cond_6e9
    const/16 v20, 0x0

    :goto_6eb
    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move v2, v1

    move-object/from16 v1, p1

    move v3, v14

    move/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v13, p6

    move/from16 v74, v14

    move/from16 v14, v28

    move/from16 v24, v15

    move/from16 v15, v32

    move/from16 v16, v24

    move-object/from16 v17, v39

    move/from16 v19, v40

    move/from16 v21, p9

    move/from16 v22, p10

    move-object/from16 v23, v53

    move/from16 v25, v42

    move-object/from16 v26, p13

    move/from16 v27, p12

    move/from16 v28, v29

    move-object/from16 v29, p4

    .line 59
    invoke-direct/range {v0 .. v30}, Ljoa/zipper/editor/text/StaticLayout;->a(Ljava/lang/CharSequence;IIIIIIIFF[Ljoa/zipper/editor/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZZI[BIZZZZ[FIILjoa/zipper/editor/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I

    move/from16 v15, p3

    move/from16 v12, v74

    goto :goto_725

    :cond_722
    move/from16 v15, p3

    move v12, v14

    :goto_725
    if-ne v12, v15, :cond_72e

    move-object/from16 v13, p0

    move-object/from16 v17, v39

    move-object/from16 v23, v53

    goto :goto_75a

    :cond_72e
    move-object/from16 v14, p1

    move-object/from16 v11, p4

    move-object/from16 v7, p6

    move v0, v12

    move v13, v0

    move v12, v15

    move/from16 v18, v36

    move/from16 v19, v37

    move-object/from16 v1, v39

    move-object/from16 v5, v44

    move/from16 v9, v51

    move-object/from16 v3, v53

    move/from16 v10, v54

    move/from16 v6, v55

    move/from16 v8, v56

    move/from16 v4, v57

    move-object/from16 v2, v58

    move-object/from16 v15, p0

    goto/16 :goto_a3

    :cond_751
    move-object/from16 p6, v7

    move v15, v12

    move-object/from16 v13, p0

    move-object/from16 v17, v1

    move-object/from16 v23, v3

    .line 60
    :goto_75a
    iget-boolean v0, v13, Ljoa/zipper/editor/text/Layout;->a:Z

    if-eqz v0, :cond_75f

    return-void

    :cond_75f
    move/from16 v10, p2

    if-eq v15, v10, :cond_770

    add-int/lit8 v0, v15, -0x1

    move-object/from16 v1, p1

    .line 61
    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v2, 0xa

    if-ne v0, v2, :cond_7b4

    goto :goto_772

    :cond_770
    move-object/from16 v1, p1

    :goto_772
    move-object/from16 v9, p4

    move-object/from16 v3, p6

    .line 62
    invoke-virtual {v9, v3}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 63
    iget v4, v3, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iget v5, v3, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget v6, v3, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iget v7, v3, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x1

    const/16 v25, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x1

    const/4 v8, 0x0

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move-object/from16 v16, v3

    move/from16 v3, p3

    move/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v13, v16

    move/from16 v15, v32

    move/from16 v16, p3

    move/from16 v21, p9

    move/from16 v22, p10

    move/from16 v24, p2

    move-object/from16 v26, p13

    move/from16 v27, p12

    move-object/from16 v29, p4

    invoke-direct/range {v0 .. v30}, Ljoa/zipper/editor/text/StaticLayout;->a(Ljava/lang/CharSequence;IIIIIIIFF[Ljoa/zipper/editor/text/style/LineHeightSpan;[ILandroid/graphics/Paint$FontMetricsInt;ZZI[BIZZZZ[FIILjoa/zipper/editor/text/TextUtils$TruncateAt;FFLandroid/text/TextPaint;Z)I

    :cond_7b4
    return-void
.end method

.method public getBottomPadding()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/StaticLayout;->v:I

    return v0
.end method

.method public getEllipsisCount(I)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public getEllipsisStart(I)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public getEllipsizedWidth()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/StaticLayout;->x:I

    return v0
.end method

.method public getLineContainsTab(I)Z
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    iget v1, p0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int v1, v1, p1

    const/4 p1, 0x0

    add-int/2addr v1, p1

    aget v0, v0, v1

    const/high16 v1, 0x20000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_10

    const/4 p1, 0x1

    :cond_10
    return p1
.end method

.method public getLineCount()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/StaticLayout;->t:I

    return v0
.end method

.method public getLineDescent(I)I
    .registers 2

    .line 1
    iget p1, p0, Ljoa/zipper/editor/text/StaticLayout;->E:I

    return p1
.end method

.method public final getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;
    .registers 2

    .line 1
    sget-object p1, Ljoa/zipper/editor/text/Layout;->s:Ljoa/zipper/editor/text/Layout$Directions;

    return-object p1
.end method

.method public getLineForVertical(I)I
    .registers 6

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/StaticLayout;->t:I

    const/4 v1, -0x1

    :goto_3
    sub-int v2, v0, v1

    const/4 v3, 0x1

    if-le v2, v3, :cond_15

    add-int v2, v0, v1

    shr-int/2addr v2, v3

    .line 2
    iget v3, p0, Ljoa/zipper/editor/text/StaticLayout;->D:I

    mul-int v3, v3, v2

    if-le v3, p1, :cond_13

    move v0, v2

    goto :goto_3

    :cond_13
    move v1, v2

    goto :goto_3

    :cond_15
    if-gez v1, :cond_19

    const/4 p1, 0x0

    return p1

    :cond_19
    return v1
.end method

.method public getLineStart(I)I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    iget v1, p0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int v1, v1, p1

    add-int/lit8 v1, v1, 0x0

    aget p1, v0, v1

    const v0, 0x1fffffff

    and-int/2addr p1, v0

    return p1
.end method

.method public getLineTop(I)I
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/StaticLayout;->D:I

    mul-int v0, v0, p1

    return v0
.end method

.method public getParagraphDirection(I)I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    iget v1, p0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int v1, v1, p1

    add-int/lit8 v1, v1, 0x0

    aget p1, v0, v1

    shr-int/lit8 p1, p1, 0x1e

    return p1
.end method

.method public getRealLine(I)I
    .registers 7

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    iget v1, p0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int v1, v1, p1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    aget v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    :cond_e
    const/4 v0, 0x0

    :goto_f
    if-gt v1, p1, :cond_21

    .line 2
    iget-object v3, p0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    iget v4, p0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int v4, v4, v1

    add-int/2addr v4, v2

    aget v3, v3, v4

    if-ne v3, v2, :cond_1e

    add-int/lit8 v0, v0, 0x1

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_21
    return v0
.end method

.method public getTopPadding()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/StaticLayout;->u:I

    return v0
.end method

.method public isRealNewLine(I)Z
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    iget v1, p0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int v1, v1, p1

    const/4 p1, 0x1

    add-int/2addr v1, p1

    aget v0, v0, v1

    if-ne v0, p1, :cond_d

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1
.end method

.method public realLineToVirtualLine(I)I
    .registers 9

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/StaticLayout;->getLineCount()I

    move-result v0

    const/4 v1, -0x1

    if-le p1, v0, :cond_8

    return v1

    :cond_8
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    if-ge v2, v0, :cond_20

    .line 2
    iget-object v4, p0, Ljoa/zipper/editor/text/StaticLayout;->y:[I

    iget v5, p0, Ljoa/zipper/editor/text/StaticLayout;->w:I

    mul-int v5, v5, v2

    const/4 v6, 0x1

    add-int/2addr v5, v6

    aget v4, v4, v5

    if-ne v4, v6, :cond_1a

    add-int/lit8 v3, v3, 0x1

    :cond_1a
    if-ne v3, p1, :cond_1d

    return v2

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_20
    return v1
.end method
