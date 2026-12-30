.class public Ljoa/zipper/editor/text/SpannableStringBuilder;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/CharSequence;
.implements Landroid/text/GetChars;
.implements Landroid/text/Spannable;
.implements Landroid/text/Editable;
.implements Ljava/lang/Appendable;
.implements Landroid/text/GraphicsOperations;


# static fields
.field private static final j:[Landroid/text/InputFilter;


# instance fields
.field private a:[Landroid/text/InputFilter;

.field private b:[C

.field private c:I

.field private d:I

.field private e:[Ljava/lang/Object;

.field private f:[I

.field private g:[I

.field private h:[I

.field private i:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Landroid/text/InputFilter;

    .line 1
    sput-object v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->j:[Landroid/text/InputFilter;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const-string v0, ""

    .line 1
    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;)V
    .registers 4

    .line 2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;II)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;II)V
    .registers 11

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    sget-object v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->j:[Landroid/text/InputFilter;

    iput-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->a:[Landroid/text/InputFilter;

    sub-int v0, p3, p2

    add-int/lit8 v1, v0, 0x1

    .line 5
    invoke-static {v1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealCharArraySize(I)I

    move-result v1

    .line 6
    new-array v2, v1, [C

    iput-object v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    .line 7
    iput v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    sub-int/2addr v1, v0

    .line 8
    iput v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    const/4 v1, 0x0

    .line 9
    invoke-static {p1, p2, p3, v2, v1}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    .line 10
    iput v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 11
    invoke-static {v1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v2

    .line 12
    new-array v3, v2, [Ljava/lang/Object;

    iput-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    .line 13
    new-array v3, v2, [I

    iput-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    .line 14
    new-array v3, v2, [I

    iput-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    .line 15
    new-array v2, v2, [I

    iput-object v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    .line 16
    instance-of v2, p1, Landroid/text/Spanned;

    if-eqz v2, :cond_73

    .line 17
    check-cast p1, Landroid/text/Spanned;

    .line 18
    const-class v2, Ljava/lang/Object;

    invoke-interface {p1, p2, p3, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p3

    const/4 v2, 0x0

    .line 19
    :goto_3f
    array-length v3, p3

    if-ge v2, v3, :cond_73

    .line 20
    aget-object v3, p3, v2

    instance-of v3, v3, Landroid/text/NoCopySpan;

    if-eqz v3, :cond_49

    goto :goto_70

    .line 21
    :cond_49
    aget-object v3, p3, v2

    invoke-interface {p1, v3}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v3

    sub-int/2addr v3, p2

    .line 22
    aget-object v4, p3, v2

    invoke-interface {p1, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    sub-int/2addr v4, p2

    .line 23
    aget-object v5, p3, v2

    invoke-interface {p1, v5}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    if-gez v3, :cond_60

    const/4 v3, 0x0

    :cond_60
    if-le v3, v0, :cond_63

    move v3, v0

    :cond_63
    if-gez v4, :cond_66

    const/4 v4, 0x0

    :cond_66
    if-le v4, v0, :cond_69

    move v4, v0

    :cond_69
    if-gt v3, v4, :cond_70

    .line 24
    aget-object v6, p3, v2

    invoke-virtual {p0, v6, v3, v4, v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_70
    :goto_70
    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    :cond_73
    return-void
.end method

.method private a(IILjava/lang/CharSequence;II)I
    .registers 13

    const/4 v1, 0x1

    move-object v0, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 22
    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(ZIILjava/lang/CharSequence;II)I

    move-result p1

    return p1
.end method

.method private a(ZIILjava/lang/CharSequence;II)I
    .registers 25

    move-object/from16 v6, p0

    move/from16 v7, p2

    move/from16 v0, p3

    move-object/from16 v1, p4

    move/from16 v8, p5

    move/from16 v9, p6

    const-string v2, "replace"

    .line 23
    invoke-direct {v6, v2, v7, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/String;II)V

    sub-int v10, v9, v8

    if-eqz p1, :cond_1c

    sub-int v2, v0, v7

    .line 24
    invoke-direct {v6, v7, v2, v10}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(III)[Landroid/text/TextWatcher;

    move-result-object v2

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    move-object v11, v2

    .line 25
    iget v2, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    const/4 v12, 0x1

    sub-int/2addr v2, v12

    :goto_22
    if-ltz v2, :cond_89

    .line 26
    iget-object v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aget v3, v3, v2

    const/16 v4, 0x33

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_85

    .line 27
    iget-object v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v3, v3, v2

    .line 28
    iget v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v3, v4, :cond_38

    .line 29
    iget v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v3, v4

    .line 30
    :cond_38
    iget-object v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v4, v4, v2

    .line 31
    iget v5, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v4, v5, :cond_43

    .line 32
    iget v5, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v4, v5

    .line 33
    :cond_43
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v5

    const/16 v13, 0xa

    if-le v3, v7, :cond_5e

    if-gt v3, v0, :cond_5e

    move v14, v0

    :goto_4e
    if-ge v14, v5, :cond_5f

    if-le v14, v0, :cond_5b

    add-int/lit8 v15, v14, -0x1

    .line 34
    invoke-virtual {v6, v15}, Ljoa/zipper/editor/text/SpannableStringBuilder;->charAt(I)C

    move-result v15

    if-ne v15, v13, :cond_5b

    goto :goto_5f

    :cond_5b
    add-int/lit8 v14, v14, 0x1

    goto :goto_4e

    :cond_5e
    move v14, v3

    :cond_5f
    :goto_5f
    if-le v4, v7, :cond_75

    if-gt v4, v0, :cond_75

    move v15, v0

    :goto_64
    if-ge v15, v5, :cond_76

    if-le v15, v0, :cond_71

    add-int/lit8 v12, v15, -0x1

    .line 35
    invoke-virtual {v6, v12}, Ljoa/zipper/editor/text/SpannableStringBuilder;->charAt(I)C

    move-result v12

    if-ne v12, v13, :cond_71

    goto :goto_76

    :cond_71
    add-int/lit8 v15, v15, 0x1

    const/4 v12, 0x1

    goto :goto_64

    :cond_75
    move v15, v4

    :cond_76
    :goto_76
    if-ne v14, v3, :cond_7a

    if-eq v15, v4, :cond_85

    .line 36
    :cond_7a
    iget-object v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    aget-object v3, v3, v2

    iget-object v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aget v4, v4, v2

    invoke-virtual {v6, v3, v14, v15, v4}, Ljoa/zipper/editor/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_85
    add-int/lit8 v2, v2, -0x1

    const/4 v12, 0x1

    goto :goto_22

    .line 37
    :cond_89
    invoke-direct {v6, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(I)V

    .line 38
    iget v2, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int v12, v0, v7

    add-int v0, v2, v12

    if-lt v10, v0, :cond_9e

    .line 39
    iget-object v0, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    array-length v0, v0

    sub-int/2addr v0, v2

    add-int/2addr v0, v9

    sub-int/2addr v0, v8

    sub-int/2addr v0, v12

    invoke-direct {v6, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->b(I)V

    .line 40
    :cond_9e
    iget v0, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    sub-int v2, v10, v12

    add-int/2addr v0, v2

    iput v0, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    .line 41
    iget v0, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v0, v2

    iput v0, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    const/4 v2, 0x1

    if-ge v0, v2, :cond_b7

    .line 42
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "mGapLength < 1"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 43
    :cond_b7
    iget-object v0, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    invoke-static {v1, v8, v9, v0, v7}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    .line 44
    instance-of v0, v1, Landroid/text/Spanned;

    const/4 v13, 0x0

    if-eqz v0, :cond_10b

    .line 45
    move-object v14, v1

    check-cast v14, Landroid/text/Spanned;

    .line 46
    const-class v0, Ljava/lang/Object;

    invoke-interface {v14, v8, v9, v0}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v15

    const/4 v5, 0x0

    .line 47
    :goto_cb
    array-length v0, v15

    if-ge v5, v0, :cond_10b

    .line 48
    aget-object v0, v15, v5

    invoke-interface {v14, v0}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v0

    .line 49
    aget-object v1, v15, v5

    invoke-interface {v14, v1}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v1

    if-ge v0, v8, :cond_dd

    move v0, v8

    :cond_dd
    if-le v1, v9, :cond_e0

    move v1, v9

    .line 50
    :cond_e0
    aget-object v2, v15, v5

    invoke-virtual {v6, v2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_106

    const/4 v2, 0x0

    .line 51
    aget-object v3, v15, v5

    sub-int/2addr v0, v8

    add-int v4, v0, v7

    sub-int/2addr v1, v8

    add-int v16, v1, v7

    aget-object v0, v15, v5

    .line 52
    invoke-interface {v14, v0}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v17

    move-object/from16 v0, p0

    move v1, v2

    move-object v2, v3

    move v3, v4

    move/from16 v4, v16

    move/from16 v16, v5

    move/from16 v5, v17

    .line 53
    invoke-direct/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(ZLjava/lang/Object;III)V

    goto :goto_108

    :cond_106
    move/from16 v16, v5

    :goto_108
    add-int/lit8 v5, v16, 0x1

    goto :goto_cb

    :cond_10b
    if-le v9, v8, :cond_118

    if-nez v12, :cond_118

    if-eqz p1, :cond_117

    .line 54
    invoke-direct {v6, v11, v7, v12, v10}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a([Landroid/text/TextWatcher;III)V

    .line 55
    invoke-direct {v6, v11}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a([Landroid/text/TextWatcher;)V

    :cond_117
    return v10

    .line 56
    :cond_118
    iget v0, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    iget v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v0, v1

    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    array-length v1, v1

    if-ne v0, v1, :cond_124

    const/4 v2, 0x1

    goto :goto_125

    :cond_124
    const/4 v2, 0x0

    .line 57
    :goto_125
    iget v0, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_129
    if-ltz v0, :cond_1bb

    .line 58
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v3, v1, v0

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-lt v3, v7, :cond_159

    aget v1, v1, v0

    iget v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    iget v8, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v3, v8

    if-ge v1, v3, :cond_159

    .line 59
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aget v1, v1, v0

    and-int/lit16 v1, v1, 0xf0

    shr-int/lit8 v1, v1, 0x4

    if-eq v1, v5, :cond_150

    if-ne v1, v4, :cond_14b

    if-eqz v2, :cond_14b

    goto :goto_150

    .line 60
    :cond_14b
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aput v7, v1, v0

    goto :goto_159

    .line 61
    :cond_150
    :goto_150
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    iget v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    iget v8, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v3, v8

    aput v3, v1, v0

    .line 62
    :cond_159
    :goto_159
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v3, v1, v0

    if-lt v3, v7, :cond_183

    aget v1, v1, v0

    iget v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    iget v8, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v3, v8

    if-ge v1, v3, :cond_183

    .line 63
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aget v1, v1, v0

    and-int/lit8 v1, v1, 0xf

    if-eq v1, v5, :cond_17a

    if-ne v1, v4, :cond_175

    if-eqz v2, :cond_175

    goto :goto_17a

    .line 64
    :cond_175
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aput v7, v1, v0

    goto :goto_183

    .line 65
    :cond_17a
    :goto_17a
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    iget v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    iget v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v3, v4

    aput v3, v1, v0

    .line 66
    :cond_183
    :goto_183
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v1, v1, v0

    iget-object v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v3, v3, v0

    if-ge v1, v3, :cond_1b6

    .line 67
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    add-int/lit8 v3, v0, 0x1

    iget v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    sub-int/2addr v4, v3

    invoke-static {v1, v3, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 68
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    iget v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    sub-int/2addr v4, v3

    invoke-static {v1, v3, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 69
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    iget v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    sub-int/2addr v4, v3

    invoke-static {v1, v3, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 70
    iget-object v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    iget v4, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    sub-int/2addr v4, v3

    invoke-static {v1, v3, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 71
    iget v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    iput v1, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    goto :goto_1b7

    :cond_1b6
    const/4 v3, 0x1

    :goto_1b7
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_129

    :cond_1bb
    if-eqz p1, :cond_1c3

    .line 72
    invoke-direct {v6, v11, v7, v12, v10}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a([Landroid/text/TextWatcher;III)V

    .line 73
    invoke-direct {v6, v11}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a([Landroid/text/TextWatcher;)V

    :cond_1c3
    return v10
.end method

.method private static a(II)Ljava/lang/String;
    .registers 4

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " ... "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(I)V
    .registers 9

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-ne p1, v0, :cond_5

    return-void

    .line 2
    :cond_5
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 3
    :goto_f
    iget v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-ge p1, v2, :cond_1f

    sub-int v3, v2, p1

    .line 4
    iget-object v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v5, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v2, v5

    sub-int/2addr v2, v3

    invoke-static {v4, p1, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_2a

    :cond_1f
    sub-int v3, p1, v2

    .line 5
    iget-object v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v5, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v5, p1

    sub-int/2addr v5, v3

    invoke-static {v4, v5, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 6
    :goto_2a
    iget v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    if-ge v1, v2, :cond_81

    .line 7
    iget-object v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v2, v2, v1

    .line 8
    iget-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v3, v3, v1

    .line 9
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v2, v4, :cond_3d

    .line 10
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v2, v4

    :cond_3d
    const/4 v4, 0x3

    const/4 v5, 0x2

    if-le v2, p1, :cond_45

    .line 11
    iget v6, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    :goto_43
    add-int/2addr v2, v6

    goto :goto_58

    :cond_45
    if-ne v2, p1, :cond_58

    .line 12
    iget-object v6, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aget v6, v6, v1

    and-int/lit16 v6, v6, 0xf0

    shr-int/lit8 v6, v6, 0x4

    if-eq v6, v5, :cond_55

    if-eqz v0, :cond_58

    if-ne v6, v4, :cond_58

    .line 13
    :cond_55
    iget v6, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    goto :goto_43

    .line 14
    :cond_58
    :goto_58
    iget v6, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v3, v6, :cond_5f

    .line 15
    iget v6, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v3, v6

    :cond_5f
    if-le v3, p1, :cond_65

    .line 16
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    :goto_63
    add-int/2addr v3, v4

    goto :goto_76

    :cond_65
    if-ne v3, p1, :cond_76

    .line 17
    iget-object v6, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aget v6, v6, v1

    and-int/lit8 v6, v6, 0xf

    if-eq v6, v5, :cond_73

    if-eqz v0, :cond_76

    if-ne v6, v4, :cond_76

    .line 18
    :cond_73
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    goto :goto_63

    .line 19
    :cond_76
    :goto_76
    iget-object v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aput v2, v4, v1

    .line 20
    iget-object v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    .line 21
    :cond_81
    iput p1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    return-void
.end method

.method private a(Ljava/lang/Object;II)V
    .registers 8

    .line 129
    const-class v0, Landroid/text/SpanWatcher;

    invoke-virtual {p0, p2, p3, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/SpanWatcher;

    .line 130
    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_14

    .line 131
    aget-object v3, v0, v2

    invoke-interface {v3, p0, p1, p2, p3}, Landroid/text/SpanWatcher;->onSpanAdded(Landroid/text/Spannable;Ljava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_14
    return-void
.end method

.method private a(Ljava/lang/Object;IIII)V
    .registers 16

    .line 132
    invoke-static {p2, p4}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p3, p5}, Ljava/lang/Math;->max(II)I

    move-result v1

    const-class v2, Landroid/text/SpanWatcher;

    invoke-virtual {p0, v0, v1, v2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/SpanWatcher;

    .line 133
    array-length v1, v0

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_22

    .line 134
    aget-object v3, v0, v2

    move-object v4, p0

    move-object v5, p1

    move v6, p2

    move v7, p3

    move v8, p4

    move v9, p5

    invoke-interface/range {v3 .. v9}, Landroid/text/SpanWatcher;->onSpanChanged(Landroid/text/Spannable;Ljava/lang/Object;IIII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_22
    return-void
.end method

.method private a(Ljava/lang/String;II)V
    .registers 8

    const-string v0, " "

    if-lt p3, p2, :cond_56

    .line 136
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v1

    if-gt p2, v1, :cond_32

    if-gt p3, v1, :cond_32

    if-ltz p2, :cond_11

    if-ltz p3, :cond_11

    return-void

    .line 137
    :cond_11
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    invoke-static {p2, p3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " starts before 0"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 139
    :cond_32
    new-instance v2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    invoke-static {p2, p3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ends beyond length "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 141
    :cond_56
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    invoke-static {p2, p3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " has end before start"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private a(ZLjava/lang/Object;III)V
    .registers 20

    move-object v6, p0

    move-object/from16 v1, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v0, p5

    const-string v2, "setSpan"

    .line 74
    invoke-direct {p0, v2, v4, v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/String;II)V

    and-int/lit16 v2, v0, 0xf0

    const/16 v3, 0xa

    const/16 v7, 0x30

    if-ne v2, v7, :cond_2f

    if-eqz v4, :cond_2f

    .line 75
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v7

    if-eq v4, v7, :cond_2f

    add-int/lit8 v7, v4, -0x1

    .line 76
    invoke-virtual {p0, v7}, Ljoa/zipper/editor/text/SpannableStringBuilder;->charAt(I)C

    move-result v7

    if-ne v7, v3, :cond_27

    goto :goto_2f

    .line 77
    :cond_27
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "PARAGRAPH span must start at paragraph boundary"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2f
    :goto_2f
    and-int/lit8 v7, v0, 0xf

    const/4 v8, 0x3

    if-ne v7, v8, :cond_4d

    if-eqz v5, :cond_4d

    .line 78
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v9

    if-eq v5, v9, :cond_4d

    add-int/lit8 v9, v5, -0x1

    .line 79
    invoke-virtual {p0, v9}, Ljoa/zipper/editor/text/SpannableStringBuilder;->charAt(I)C

    move-result v9

    if-ne v9, v3, :cond_45

    goto :goto_4d

    .line 80
    :cond_45
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "PARAGRAPH span must end at paragraph boundary"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_4d
    :goto_4d
    iget v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    const/4 v9, 0x2

    if-le v4, v3, :cond_56

    .line 82
    iget v2, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    :goto_54
    add-int/2addr v2, v4

    goto :goto_68

    :cond_56
    if-ne v4, v3, :cond_67

    shr-int/lit8 v2, v2, 0x4

    if-eq v2, v9, :cond_64

    if-ne v2, v8, :cond_67

    .line 83
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v2

    if-ne v4, v2, :cond_67

    .line 84
    :cond_64
    iget v2, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    goto :goto_54

    :cond_67
    move v2, v4

    .line 85
    :goto_68
    iget v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v5, v3, :cond_70

    .line 86
    iget v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    :goto_6e
    add-int/2addr v3, v5

    goto :goto_80

    :cond_70
    if-ne v5, v3, :cond_7f

    if-eq v7, v9, :cond_7c

    if-ne v7, v8, :cond_7f

    .line 87
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v3

    if-ne v5, v3, :cond_7f

    .line 88
    :cond_7c
    iget v3, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    goto :goto_6e

    :cond_7f
    move v3, v5

    .line 89
    :goto_80
    iget v7, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 90
    iget-object v8, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_86
    if-ge v10, v7, :cond_c0

    .line 91
    aget-object v11, v8, v10

    if-ne v11, v1, :cond_bd

    .line 92
    iget-object v7, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v7, v7, v10

    .line 93
    iget-object v8, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v8, v8, v10

    .line 94
    iget v9, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v7, v9, :cond_9b

    .line 95
    iget v9, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v7, v9

    .line 96
    :cond_9b
    iget v9, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v8, v9, :cond_a2

    .line 97
    iget v9, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v8, v9

    .line 98
    :cond_a2
    iget-object v9, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aput v2, v9, v10

    .line 99
    iget-object v2, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aput v3, v2, v10

    .line 100
    iget-object v2, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aput v0, v2, v10

    if-eqz p1, :cond_bc

    move-object v0, p0

    move-object/from16 v1, p2

    move v2, v7

    move v3, v8

    move/from16 v4, p3

    move/from16 v5, p4

    .line 101
    invoke-direct/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/Object;IIII)V

    :cond_bc
    return-void

    :cond_bd
    add-int/lit8 v10, v10, 0x1

    goto :goto_86

    .line 102
    :cond_c0
    iget v7, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    add-int/lit8 v8, v7, 0x1

    iget-object v10, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    array-length v10, v10

    if-lt v8, v10, :cond_fb

    add-int/lit8 v7, v7, 0x1

    .line 103
    invoke-static {v7}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v7

    .line 104
    new-array v8, v7, [Ljava/lang/Object;

    .line 105
    new-array v10, v7, [I

    .line 106
    new-array v11, v7, [I

    .line 107
    new-array v7, v7, [I

    .line 108
    iget-object v12, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    iget v13, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    invoke-static {v12, v9, v8, v9, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 109
    iget-object v12, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    iget v13, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    invoke-static {v12, v9, v10, v9, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 110
    iget-object v12, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    iget v13, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    invoke-static {v12, v9, v11, v9, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 111
    iget-object v12, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    iget v13, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    invoke-static {v12, v9, v7, v9, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 112
    iput-object v8, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    .line 113
    iput-object v10, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    .line 114
    iput-object v11, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    .line 115
    iput-object v7, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    .line 116
    :cond_fb
    iget-object v7, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    iget v8, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    aput-object v1, v7, v8

    .line 117
    iget-object v7, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aput v2, v7, v8

    .line 118
    iget-object v2, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aput v3, v2, v8

    .line 119
    iget-object v2, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aput v0, v2, v8

    add-int/lit8 v8, v8, 0x1

    .line 120
    iput v8, v6, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    if-eqz p1, :cond_116

    .line 121
    invoke-direct {p0, v1, v4, v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/Object;II)V

    :cond_116
    return-void
.end method

.method private a([Landroid/text/TextWatcher;)V
    .registers 5

    .line 127
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_c

    .line 128
    aget-object v2, p1, v1

    invoke-interface {v2, p0}, Landroid/text/TextWatcher;->afterTextChanged(Landroid/text/Editable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_c
    return-void
.end method

.method private a([Landroid/text/TextWatcher;III)V
    .registers 8

    .line 125
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_c

    .line 126
    aget-object v2, p1, v1

    invoke-interface {v2, p0, p2, p3, p4}, Landroid/text/TextWatcher;->onTextChanged(Ljava/lang/CharSequence;III)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_c
    return-void
.end method

.method private a(III)[Landroid/text/TextWatcher;
    .registers 8

    add-int v0, p1, p2

    .line 122
    const-class v1, Landroid/text/TextWatcher;

    invoke-virtual {p0, p1, v0, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/TextWatcher;

    .line 123
    array-length v1, v0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_16

    .line 124
    aget-object v3, v0, v2

    invoke-interface {v3, p0, p1, p2, p3}, Landroid/text/TextWatcher;->beforeTextChanged(Ljava/lang/CharSequence;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_16
    return-object v0
.end method

.method private b(I)V
    .registers 8

    add-int/lit8 v0, p1, 0x1

    .line 1
    invoke-static {v0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealCharArraySize(I)I

    move-result v0

    const/high16 v1, 0x80000

    if-le p1, v1, :cond_d

    const/high16 v0, 0x20000

    add-int/2addr v0, p1

    .line 2
    :cond_d
    new-array p1, v0, [C

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    array-length v2, v1

    iget v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v4, v3

    sub-int/2addr v2, v4

    const/4 v4, 0x0

    .line 4
    invoke-static {v1, v4, p1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    array-length v3, v1

    sub-int/2addr v3, v2

    sub-int v5, v0, v2

    invoke-static {v1, v3, p1, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 6
    :goto_25
    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    if-ge v4, v1, :cond_50

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v2, v1, v4

    iget v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v2, v3, :cond_3b

    .line 8
    aget v2, v1, v4

    iget-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    array-length v3, v3

    sub-int v3, v0, v3

    add-int/2addr v2, v3

    aput v2, v1, v4

    .line 9
    :cond_3b
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v2, v1, v4

    iget v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v2, v3, :cond_4d

    .line 10
    aget v2, v1, v4

    iget-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    array-length v3, v3

    sub-int v3, v0, v3

    add-int/2addr v2, v3

    aput v2, v1, v4

    :cond_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    .line 11
    :cond_50
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    array-length v0, v0

    .line 12
    iput-object p1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    .line 13
    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    array-length p1, p1

    sub-int/2addr p1, v0

    add-int/2addr v1, p1

    iput v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    const/4 p1, 0x1

    if-ge v1, p1, :cond_69

    .line 14
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "mGapLength < 1"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_69
    return-void
.end method

.method private b(Ljava/lang/Object;II)V
    .registers 8

    .line 15
    const-class v0, Landroid/text/SpanWatcher;

    invoke-virtual {p0, p2, p3, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/SpanWatcher;

    .line 16
    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_14

    .line 17
    aget-object v3, v0, v2

    invoke-interface {v3, p0, p1, p2, p3}, Landroid/text/SpanWatcher;->onSpanRemoved(Landroid/text/Spannable;Ljava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_14
    return-void
.end method

.method public static valueOf(Ljava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 2

    .line 1
    instance-of v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    if-eqz v0, :cond_7

    .line 2
    check-cast p0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    return-object p0

    .line 3
    :cond_7
    new-instance v0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic append(C)Landroid/text/Editable;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->append(C)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Landroid/text/Editable;
    .registers 2

    .line 2
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Landroid/text/Editable;
    .registers 4

    .line 3
    invoke-virtual {p0, p1, p2, p3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .registers 2

    .line 4
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->append(C)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .registers 2

    .line 5
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .registers 4

    .line 6
    invoke-virtual {p0, p1, p2, p3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(C)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 2

    .line 11
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 8

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v2

    .line 8
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v4, 0x0

    move-object v0, p0

    move v1, v2

    move-object v3, p1

    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 10

    .line 9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v2

    move-object v0, p0

    move v1, v2

    move-object v3, p1

    move v4, p2

    move v5, p3

    .line 10
    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public charAt(I)C
    .registers 6

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v0

    const-string v1, "charAt: "

    if-ltz p1, :cond_38

    if-ge p1, v0, :cond_1b

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-lt p1, v0, :cond_16

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr p1, v1

    aget-char p1, v0, p1

    return p1

    .line 4
    :cond_16
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    aget-char p1, v0, p1

    return p1

    .line 5
    :cond_1b
    new-instance v2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " >= length "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 6
    :cond_38
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " < 0"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public clear()V
    .registers 7

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v2

    const/4 v1, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    return-void
.end method

.method public clearSpans()V
    .registers 7

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    add-int/lit8 v0, v0, -0x1

    :goto_4
    if-ltz v0, :cond_2d

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    aget-object v1, v1, v0

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v2, v2, v0

    .line 4
    iget-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v3, v3, v0

    .line 5
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v2, v4, :cond_19

    .line 6
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v2, v4

    .line 7
    :cond_19
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v3, v4, :cond_20

    .line 8
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v3, v4

    .line 9
    :cond_20
    iput v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 10
    iget-object v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v5, v4, v0

    .line 11
    invoke-direct {p0, v1, v2, v3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->b(Ljava/lang/Object;II)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    :cond_2d
    return-void
.end method

.method public countChar(CII)I
    .registers 9

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    .line 2
    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    .line 3
    iget v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    const/4 v3, 0x0

    :goto_7
    if-ge p2, v1, :cond_14

    if-ge p2, p3, :cond_14

    .line 4
    aget-char v4, v0, p2

    if-ne v4, p1, :cond_11

    add-int/lit8 v3, v3, 0x1

    :cond_11
    add-int/lit8 p2, p2, 0x1

    goto :goto_7

    :cond_14
    add-int/2addr v1, v2

    :goto_15
    add-int p2, p3, v2

    if-ge v1, p2, :cond_22

    .line 5
    aget-char p2, v0, v1

    if-ne p2, p1, :cond_1f

    add-int/lit8 v3, v3, 0x1

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    :cond_22
    return v3
.end method

.method public bridge synthetic delete(II)Landroid/text/Editable;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->delete(II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public delete(II)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 9

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    .line 2
    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    .line 3
    iget p2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    if-le p2, v0, :cond_1c

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result p2

    invoke-direct {p0, p2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->b(I)V

    :cond_1c
    return-object p1
.end method

.method public drawText(Landroid/graphics/BaseCanvas;IIFFLandroid/graphics/Paint;)V
    .registers 15

    .line 1
    instance-of v0, p1, Landroid/graphics/Canvas;

    if-eqz v0, :cond_10

    .line 2
    move-object v2, p1

    check-cast v2, Landroid/graphics/Canvas;

    move-object v1, p0

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-virtual/range {v1 .. v7}, Ljoa/zipper/editor/text/SpannableStringBuilder;->drawText(Landroid/graphics/Canvas;IIFFLandroid/graphics/Paint;)V

    :cond_10
    return-void
.end method

.method public drawText(Landroid/graphics/Canvas;IIFFLandroid/graphics/Paint;)V
    .registers 15

    const-string v0, "drawText"

    .line 3
    invoke-direct {p0, v0, p2, p3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/String;II)V

    sub-int v4, p3, p2

    .line 4
    invoke-static {v4}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v0

    const/4 v1, 0x0

    .line 5
    invoke-virtual {p0, p2, p3, v0, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getChars(II[CI)V

    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, v0

    move v5, p4

    move v6, p5

    move-object v7, p6

    .line 6
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    .line 7
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    return-void
.end method

.method public drawTextRun(Landroid/graphics/BaseCanvas;IIIIFFZLandroid/graphics/Paint;)V
    .registers 22

    move-object v0, p1

    .line 1
    instance-of v1, v0, Landroid/graphics/Canvas;

    if-eqz v1, :cond_1a

    .line 2
    move-object v3, v0

    check-cast v3, Landroid/graphics/Canvas;

    move-object v2, p0

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v11, p9

    invoke-virtual/range {v2 .. v11}, Ljoa/zipper/editor/text/SpannableStringBuilder;->drawTextRun(Landroid/graphics/Canvas;IIIIFFZLandroid/graphics/Paint;)V

    :cond_1a
    return-void
.end method

.method public drawTextRun(Landroid/graphics/Canvas;IIIIFFZLandroid/graphics/Paint;)V
    .registers 10

    return-void
.end method

.method public findBlockEnd(I)I
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    .line 2
    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    .line 3
    iget v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v3

    if-gt v3, p1, :cond_d

    return p1

    :cond_d
    :goto_d
    if-ge p1, v3, :cond_20

    if-lt p1, v1, :cond_16

    add-int v4, p1, v2

    .line 5
    aget-char v4, v0, v4

    goto :goto_18

    :cond_16
    aget-char v4, v0, p1

    :goto_18
    const/16 v5, 0xa

    if-ne v4, v5, :cond_1d

    goto :goto_20

    :cond_1d
    add-int/lit8 p1, p1, 0x1

    goto :goto_d

    :cond_20
    :goto_20
    return p1
.end method

.method public findBlockStart(I)I
    .registers 7

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    .line 2
    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    .line 3
    iget v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v3

    if-gt v3, p1, :cond_d

    return p1

    :cond_d
    :goto_d
    if-lez p1, :cond_21

    add-int/lit8 v3, p1, -0x1

    if-lt v3, v1, :cond_17

    add-int/2addr v3, v2

    .line 5
    aget-char v3, v0, v3

    goto :goto_19

    :cond_17
    aget-char v3, v0, v3

    :goto_19
    const/16 v4, 0xa

    if-ne v3, v4, :cond_1e

    goto :goto_21

    :cond_1e
    add-int/lit8 p1, p1, -0x1

    goto :goto_d

    :cond_21
    :goto_21
    return p1
.end method

.method public findReturnCharList(II)Lg/a/a;
    .registers 7

    .line 1
    new-instance v0, Lg/a/a;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Lg/a/a;-><init>(I)V

    add-int/lit8 v1, p2, -0x1

    .line 2
    iget v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    const/16 v3, 0xa

    if-ge v1, v2, :cond_1d

    :goto_f
    if-ge p1, p2, :cond_3c

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    aget-char v1, v1, p1

    if-ne v1, v3, :cond_1a

    .line 4
    invoke-virtual {v0, p1}, Lg/a/a;->a(I)V

    :cond_1a
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    :cond_1d
    :goto_1d
    if-ge p1, p2, :cond_3c

    .line 5
    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-lt p1, v1, :cond_30

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v2, p1

    aget-char v1, v1, v2

    if-ne v1, v3, :cond_39

    .line 7
    invoke-virtual {v0, p1}, Lg/a/a;->a(I)V

    goto :goto_39

    .line 8
    :cond_30
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    aget-char v1, v1, p1

    if-ne v1, v3, :cond_39

    .line 9
    invoke-virtual {v0, p1}, Lg/a/a;->a(I)V

    :cond_39
    :goto_39
    add-int/lit8 p1, p1, 0x1

    goto :goto_1d

    :cond_3c
    return-object v0
.end method

.method public getChars(II[CI)V
    .registers 8

    const-string v0, "getChars"

    .line 1
    invoke-direct {p0, v0, p1, p2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/String;II)V

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-gt p2, v0, :cond_10

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    sub-int/2addr p2, p1

    invoke-static {v0, p1, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_30

    :cond_10
    if-lt p1, v0, :cond_1c

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v1, p1

    sub-int/2addr p2, p1

    invoke-static {v0, v1, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_30

    .line 5
    :cond_1c
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    sub-int/2addr v0, p1

    invoke-static {v1, p1, p3, p4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    iget v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v2, v1

    sub-int p1, v1, p1

    add-int/2addr p4, p1

    sub-int/2addr p2, v1

    invoke-static {v0, v2, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_30
    return-void
.end method

.method public getFilters()[Landroid/text/InputFilter;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->a:[Landroid/text/InputFilter;

    return-object v0
.end method

.method public getSpanEnd(Ljava/lang/Object;)I
    .registers 5

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_1b

    .line 3
    aget-object v2, v1, v0

    if-ne v2, p1, :cond_18

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget p1, p1, v0

    .line 5
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le p1, v0, :cond_17

    .line 6
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr p1, v0

    :cond_17
    return p1

    :cond_18
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_1b
    const/4 p1, -0x1

    return p1
.end method

.method public getSpanFlags(Ljava/lang/Object;)I
    .registers 5

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_14

    .line 3
    aget-object v2, v1, v0

    if-ne v2, p1, :cond_11

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    aget p1, p1, v0

    return p1

    :cond_11
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method public getSpanStart(Ljava/lang/Object;)I
    .registers 5

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_1b

    .line 3
    aget-object v2, v1, v0

    if-ne v2, p1, :cond_18

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget p1, p1, v0

    .line 5
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le p1, v0, :cond_17

    .line 6
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr p1, v0

    :cond_17
    return p1

    :cond_18
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_1b
    const/4 p1, -0x1

    return p1
.end method

.method public getSpans(IILjava/lang/Class;)[Ljava/lang/Object;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(II",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    .line 1
    iget v4, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 2
    iget-object v5, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    .line 3
    iget-object v6, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    .line 4
    iget-object v7, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    .line 5
    iget-object v8, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    .line 6
    iget v9, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    .line 7
    iget v10, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    const/4 v11, 0x0

    move-object v13, v11

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1a
    if-ge v14, v4, :cond_94

    .line 8
    aget v12, v6, v14

    move-object/from16 v17, v6

    .line 9
    aget v6, v7, v14

    if-le v12, v9, :cond_25

    sub-int/2addr v12, v10

    :cond_25
    if-le v6, v9, :cond_28

    sub-int/2addr v6, v10

    :cond_28
    if-le v12, v2, :cond_2c

    goto/16 :goto_8d

    :cond_2c
    if-ge v6, v1, :cond_2f

    goto :goto_8d

    :cond_2f
    if-eq v12, v6, :cond_39

    if-eq v1, v2, :cond_39

    if-ne v12, v2, :cond_36

    goto :goto_8d

    :cond_36
    if-ne v6, v1, :cond_39

    goto :goto_8d

    :cond_39
    if-eqz v3, :cond_44

    .line 10
    aget-object v6, v5, v14

    invoke-virtual {v3, v6}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_44

    goto :goto_8d

    :cond_44
    if-nez v15, :cond_4c

    .line 11
    aget-object v6, v5, v14

    add-int/lit8 v15, v15, 0x1

    move-object v13, v6

    goto :goto_8d

    :cond_4c
    const/4 v6, 0x1

    if-ne v15, v6, :cond_5c

    sub-int v11, v4, v14

    add-int/2addr v11, v6

    .line 12
    invoke-static {v3, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, [Ljava/lang/Object;

    const/4 v6, 0x0

    .line 13
    aput-object v13, v11, v6

    .line 14
    :cond_5c
    aget v6, v8, v14

    const/high16 v12, 0xff0000

    and-int/2addr v6, v12

    if-eqz v6, :cond_86

    const/4 v12, 0x0

    :goto_64
    if-ge v12, v15, :cond_78

    .line 15
    aget-object v1, v11, v12

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getSpanFlags(Ljava/lang/Object;)I

    move-result v1

    const/high16 v16, 0xff0000

    and-int v1, v1, v16

    if-le v6, v1, :cond_73

    goto :goto_78

    :cond_73
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, p1

    goto :goto_64

    :cond_78
    :goto_78
    add-int/lit8 v1, v12, 0x1

    sub-int v6, v15, v12

    .line 16
    invoke-static {v11, v12, v11, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 17
    aget-object v1, v5, v14

    aput-object v1, v11, v12

    add-int/lit8 v15, v15, 0x1

    goto :goto_8d

    :cond_86
    add-int/lit8 v1, v15, 0x1

    .line 18
    aget-object v6, v5, v14

    aput-object v6, v11, v15

    move v15, v1

    :goto_8d
    add-int/lit8 v14, v14, 0x1

    move/from16 v1, p1

    move-object/from16 v6, v17

    goto :goto_1a

    :cond_94
    if-nez v15, :cond_9b

    .line 19
    invoke-static/range {p3 .. p3}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->emptyArray(Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_9b
    const/4 v1, 0x1

    if-ne v15, v1, :cond_a8

    .line 20
    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 21
    aput-object v13, v1, v2

    return-object v1

    :cond_a8
    const/4 v2, 0x0

    .line 22
    array-length v1, v11

    if-ne v15, v1, :cond_ad

    return-object v11

    .line 23
    :cond_ad
    invoke-static {v3, v15}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    .line 24
    invoke-static {v11, v2, v1, v2, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public getTextRunAdvances(IIIIZ[FILandroid/graphics/Paint;)F
    .registers 9

    const/4 p1, 0x0

    return p1
.end method

.method public getTextRunCursor(IIIIILandroid/graphics/Paint;)I
    .registers 7

    const/4 p1, 0x0

    return p1
.end method

.method public getTextWidth(Landroid/text/TextPaint;II[C[F[I)F
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    add-int/lit8 v5, v2, -0x1

    .line 1
    iget v6, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    const/high16 v7, -0x40800000    # -1.0f

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-ge v5, v6, :cond_85

    move/from16 v5, p2

    const/4 v6, 0x0

    const/4 v12, 0x0

    :goto_1a
    if-ge v5, v2, :cond_10d

    .line 2
    iget-object v13, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    aget-char v13, v13, v5

    .line 3
    sget-object v14, Ljoa/zipper/editor/text/Styled;->a:[F

    aget v15, v14, v13

    cmpl-float v15, v15, v7

    if-eqz v15, :cond_2c

    .line 4
    aget v13, v14, v13

    add-float/2addr v6, v13

    goto :goto_81

    :cond_2c
    add-int/lit8 v14, v5, 0x1

    if-ge v14, v2, :cond_58

    .line 5
    invoke-static {v13}, Ljoa/zipper/editor/text/Styled;->isHighSurrogate(C)Z

    move-result v15

    if-eqz v15, :cond_58

    .line 6
    iget-object v15, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    aget-char v15, v15, v14

    .line 7
    invoke-static {v15}, Ljoa/zipper/editor/text/Styled;->isLowSurrogate(C)Z

    move-result v16

    if-eqz v16, :cond_63

    new-array v5, v9, [C

    aput-char v13, v5, v11

    aput-char v15, v5, v10

    new-array v7, v9, [F

    .line 8
    invoke-virtual {v1, v5, v11, v9, v7}, Landroid/text/TextPaint;->getTextWidths([CII[F)I

    .line 9
    aget v5, v7, v11

    aget v7, v7, v10

    add-float/2addr v5, v7

    .line 10
    sget-object v7, Ljoa/zipper/editor/text/Styled;->a:[F

    aput v5, v7, v13

    .line 11
    aput v8, v7, v15

    move v5, v14

    goto :goto_81

    .line 12
    :cond_58
    invoke-static {v13}, Ljoa/zipper/editor/text/Styled;->isLowSurrogate(C)Z

    move-result v7

    if-eqz v7, :cond_63

    .line 13
    sget-object v7, Ljoa/zipper/editor/text/Styled;->a:[F

    aput v8, v7, v13

    goto :goto_81

    :cond_63
    add-int/lit8 v7, v12, 0x1

    .line 14
    aput-char v13, v3, v12

    .line 15
    array-length v12, v3

    if-ne v7, v12, :cond_80

    .line 16
    invoke-virtual {v1, v3, v11, v7, v4}, Landroid/text/TextPaint;->getTextWidths([CII[F)I

    const/4 v12, 0x0

    :goto_6e
    if-ge v12, v7, :cond_7e

    .line 17
    sget-object v13, Ljoa/zipper/editor/text/Styled;->a:[F

    aget-char v14, v3, v12

    aget v15, v4, v12

    aput v15, v13, v14

    .line 18
    aget v13, v4, v12

    add-float/2addr v6, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_6e

    :cond_7e
    const/4 v12, 0x0

    goto :goto_81

    :cond_80
    move v12, v7

    :goto_81
    add-int/2addr v5, v10

    const/high16 v7, -0x40800000    # -1.0f

    goto :goto_1a

    :cond_85
    move/from16 v5, p2

    const/4 v6, 0x0

    const/4 v12, 0x0

    :goto_89
    if-ge v5, v2, :cond_10d

    .line 19
    iget v7, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-lt v5, v7, :cond_97

    .line 20
    iget-object v7, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v13, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v13, v5

    aget-char v7, v7, v13

    goto :goto_9b

    .line 21
    :cond_97
    iget-object v7, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    aget-char v7, v7, v5

    .line 22
    :goto_9b
    sget-object v13, Ljoa/zipper/editor/text/Styled;->a:[F

    aget v14, v13, v7

    const/high16 v15, -0x40800000    # -1.0f

    cmpl-float v14, v14, v15

    if-eqz v14, :cond_a9

    .line 23
    aget v7, v13, v7

    add-float/2addr v6, v7

    goto :goto_10a

    :cond_a9
    add-int/lit8 v13, v5, 0x1

    if-ge v13, v2, :cond_e1

    .line 24
    invoke-static {v7}, Ljoa/zipper/editor/text/Styled;->isHighSurrogate(C)Z

    move-result v14

    if-eqz v14, :cond_e1

    .line 25
    iget v14, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-lt v13, v14, :cond_bf

    .line 26
    iget-object v14, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v15, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v15, v13

    aget-char v14, v14, v15

    goto :goto_c3

    .line 27
    :cond_bf
    iget-object v14, v0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    aget-char v14, v14, v13

    .line 28
    :goto_c3
    invoke-static {v14}, Ljoa/zipper/editor/text/Styled;->isLowSurrogate(C)Z

    move-result v15

    if-eqz v15, :cond_ec

    new-array v5, v9, [C

    aput-char v7, v5, v11

    aput-char v14, v5, v10

    new-array v15, v9, [F

    .line 29
    invoke-virtual {v1, v5, v11, v9, v15}, Landroid/text/TextPaint;->getTextWidths([CII[F)I

    .line 30
    aget v5, v15, v11

    aget v15, v15, v10

    add-float/2addr v5, v15

    .line 31
    sget-object v15, Ljoa/zipper/editor/text/Styled;->a:[F

    aput v5, v15, v7

    .line 32
    aput v8, v15, v14

    move v5, v13

    goto :goto_10a

    .line 33
    :cond_e1
    invoke-static {v7}, Ljoa/zipper/editor/text/Styled;->isLowSurrogate(C)Z

    move-result v13

    if-eqz v13, :cond_ec

    .line 34
    sget-object v13, Ljoa/zipper/editor/text/Styled;->a:[F

    aput v8, v13, v7

    goto :goto_10a

    :cond_ec
    add-int/lit8 v13, v12, 0x1

    .line 35
    aput-char v7, v3, v12

    .line 36
    array-length v7, v3

    if-ne v13, v7, :cond_109

    .line 37
    invoke-virtual {v1, v3, v11, v13, v4}, Landroid/text/TextPaint;->getTextWidths([CII[F)I

    const/4 v7, 0x0

    :goto_f7
    if-ge v7, v13, :cond_107

    .line 38
    sget-object v12, Ljoa/zipper/editor/text/Styled;->a:[F

    aget-char v14, v3, v7

    aget v15, v4, v7

    aput v15, v12, v14

    .line 39
    aget v12, v4, v7

    add-float/2addr v6, v12

    add-int/lit8 v7, v7, 0x1

    goto :goto_f7

    :cond_107
    const/4 v12, 0x0

    goto :goto_10a

    :cond_109
    move v12, v13

    :goto_10a
    add-int/2addr v5, v10

    goto/16 :goto_89

    .line 40
    :cond_10d
    aput v12, p6, v11

    return v6
.end method

.method public getTextWidths(II[FLandroid/graphics/Paint;)I
    .registers 8

    const-string v0, "getTextWidths"

    .line 1
    invoke-direct {p0, v0, p1, p2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/String;II)V

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0xe

    if-ge v0, v2, :cond_36

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-gt p2, v0, :cond_18

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    sub-int/2addr p2, p1

    invoke-virtual {p4, v0, p1, p2, p3}, Landroid/graphics/Paint;->getTextWidths([CII[F)I

    move-result p1

    goto :goto_46

    :cond_18
    if-lt p1, v0, :cond_25

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v1, p1

    sub-int/2addr p2, p1

    invoke-virtual {p4, v0, v1, p2, p3}, Landroid/graphics/Paint;->getTextWidths([CII[F)I

    move-result p1

    goto :goto_46

    :cond_25
    sub-int v0, p2, p1

    .line 6
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v2

    .line 7
    invoke-virtual {p0, p1, p2, v2, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getChars(II[CI)V

    .line 8
    invoke-virtual {p4, v2, v1, v0, p3}, Landroid/graphics/Paint;->getTextWidths([CII[F)I

    move-result p1

    .line 9
    invoke-static {v2}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    goto :goto_46

    :cond_36
    sub-int v0, p2, p1

    .line 10
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v2

    .line 11
    invoke-virtual {p0, p1, p2, v2, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getChars(II[CI)V

    .line 12
    invoke-static {p4, v2, v1, v0, p3}, Ljoa/zipper/editor/text/Styled;->getTextWidths(Landroid/graphics/Paint;[CII[F)I

    move-result p1

    .line 13
    invoke-static {v2}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    :goto_46
    return p1
.end method

.method public bridge synthetic insert(ILjava/lang/CharSequence;)Landroid/text/Editable;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->insert(ILjava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic insert(ILjava/lang/CharSequence;II)Landroid/text/Editable;
    .registers 5

    .line 2
    invoke-virtual {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/SpannableStringBuilder;->insert(ILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public insert(ILjava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 9

    .line 4
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public insert(ILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 11

    move-object v0, p0

    move v1, p1

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .line 3
    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public length()I
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    array-length v0, v0

    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public measureText(IILandroid/graphics/Paint;)F
    .registers 7

    const-string v0, "measureText"

    .line 1
    invoke-direct {p0, v0, p1, p2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/String;II)V

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0xe

    if-ge v0, v2, :cond_36

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-gt p2, v0, :cond_18

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    sub-int/2addr p2, p1

    invoke-virtual {p3, v0, p1, p2}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    goto :goto_46

    :cond_18
    if-lt p1, v0, :cond_25

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    add-int/2addr v1, p1

    sub-int/2addr p2, p1

    invoke-virtual {p3, v0, v1, p2}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    goto :goto_46

    :cond_25
    sub-int v0, p2, p1

    .line 6
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v2

    .line 7
    invoke-virtual {p0, p1, p2, v2, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getChars(II[CI)V

    .line 8
    invoke-virtual {p3, v2, v1, v0}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    .line 9
    invoke-static {v2}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    goto :goto_46

    :cond_36
    sub-int v0, p2, p1

    .line 10
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v2

    .line 11
    invoke-virtual {p0, p1, p2, v2, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getChars(II[CI)V

    .line 12
    invoke-virtual {p3, v2, v1, v0}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    .line 13
    invoke-static {v2}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    :goto_46
    return p1
.end method

.method public nextSpanTransition(IILjava/lang/Class;)I
    .registers 14

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    .line 4
    iget-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    .line 5
    iget v4, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    .line 6
    iget v5, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    if-nez p3, :cond_10

    .line 7
    const-class p3, Ljava/lang/Object;

    :cond_10
    const/4 v6, 0x0

    :goto_11
    if-ge v6, v0, :cond_3a

    .line 8
    aget v7, v2, v6

    .line 9
    aget v8, v3, v6

    if-le v7, v4, :cond_1a

    sub-int/2addr v7, v5

    :cond_1a
    if-le v8, v4, :cond_1d

    sub-int/2addr v8, v5

    :cond_1d
    if-le v7, p1, :cond_2a

    if-ge v7, p2, :cond_2a

    .line 10
    aget-object v9, v1, v6

    invoke-virtual {p3, v9}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2a

    move p2, v7

    :cond_2a
    if-le v8, p1, :cond_37

    if-ge v8, p2, :cond_37

    .line 11
    aget-object v7, v1, v6

    invoke-virtual {p3, v7}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_37

    move p2, v8

    :cond_37
    add-int/lit8 v6, v6, 0x1

    goto :goto_11

    :cond_3a
    return p2
.end method

.method public removeSpan(Ljava/lang/Object;)V
    .registers 8

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    add-int/lit8 v0, v0, -0x1

    :goto_4
    if-ltz v0, :cond_4d

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    aget-object v1, v1, v0

    if-ne v1, p1, :cond_4a

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v1, v1, v0

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v2, v2, v0

    .line 5
    iget v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v1, v3, :cond_1b

    .line 6
    iget v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v1, v3

    .line 7
    :cond_1b
    iget v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-le v2, v3, :cond_22

    .line 8
    iget v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v2, v3

    .line 9
    :cond_22
    iget v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    add-int/lit8 v4, v0, 0x1

    sub-int/2addr v3, v4

    .line 10
    iget-object v5, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    invoke-static {v5, v4, v5, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 11
    iget-object v5, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    invoke-static {v5, v4, v5, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 12
    iget-object v5, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    invoke-static {v5, v4, v5, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 13
    iget-object v5, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->h:[I

    invoke-static {v5, v4, v5, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 14
    iget v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    .line 15
    iget-object v3, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->e:[Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v4, v3, v0

    .line 16
    invoke-direct {p0, p1, v1, v2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->b(Ljava/lang/Object;II)V

    return-void

    :cond_4a
    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    :cond_4d
    return-void
.end method

.method public bridge synthetic replace(IILjava/lang/CharSequence;)Landroid/text/Editable;
    .registers 4

    .line 1
    invoke-virtual {p0, p1, p2, p3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;
    .registers 6

    .line 2
    invoke-virtual/range {p0 .. p5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public replace(IILjava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 10

    .line 3
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public replace(IILjava/lang/CharSequence;II)Ljoa/zipper/editor/text/SpannableStringBuilder;
    .registers 24

    move-object/from16 v7, p0

    move/from16 v8, p1

    move/from16 v9, p2

    .line 4
    iget-object v0, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->a:[Landroid/text/InputFilter;

    array-length v10, v0

    const/4 v11, 0x0

    move-object/from16 v12, p3

    move/from16 v13, p4

    move/from16 v14, p5

    const/4 v15, 0x0

    :goto_11
    if-ge v15, v10, :cond_30

    .line 5
    iget-object v0, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->a:[Landroid/text/InputFilter;

    aget-object v0, v0, v15

    move-object v1, v12

    move v2, v13

    move v3, v14

    move-object/from16 v4, p0

    move/from16 v5, p1

    move/from16 v6, p2

    invoke-interface/range {v0 .. v6}, Landroid/text/InputFilter;->filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 6
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    move-object v12, v0

    move v14, v1

    const/4 v13, 0x0

    :cond_2d
    add-int/lit8 v15, v15, 0x1

    goto :goto_11

    :cond_30
    if-ne v9, v8, :cond_35

    if-ne v13, v14, :cond_35

    return-object v7

    :cond_35
    if-eq v9, v8, :cond_102

    if-ne v13, v14, :cond_3b

    goto/16 :goto_102

    .line 7
    :cond_3b
    invoke-static/range {p0 .. p0}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v10

    .line 8
    invoke-static/range {p0 .. p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v11

    const-string v0, "replace"

    .line 9
    invoke-direct {v7, v0, v8, v9}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(Ljava/lang/String;II)V

    .line 10
    invoke-direct {v7, v9}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(I)V

    sub-int v15, v9, v8

    sub-int v0, v14, v13

    .line 11
    invoke-direct {v7, v8, v15, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(III)[Landroid/text/TextWatcher;

    move-result-object v6

    .line 12
    iget v0, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    const/4 v1, 0x2

    const/4 v5, 0x1

    if-ge v0, v1, :cond_61

    .line 13
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v0

    add-int/2addr v0, v5

    invoke-direct {v7, v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->b(I)V

    .line 14
    :cond_61
    iget v0, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->i:I

    sub-int/2addr v0, v5

    :goto_64
    if-ltz v0, :cond_83

    .line 15
    iget-object v1, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->f:[I

    aget v2, v1, v0

    iget v3, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-ne v2, v3, :cond_73

    .line 16
    aget v2, v1, v0

    add-int/2addr v2, v5

    aput v2, v1, v0

    .line 17
    :cond_73
    iget-object v1, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->g:[I

    aget v2, v1, v0

    iget v3, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    if-ne v2, v3, :cond_80

    .line 18
    aget v2, v1, v0

    add-int/2addr v2, v5

    aput v2, v1, v0

    :cond_80
    add-int/lit8 v0, v0, -0x1

    goto :goto_64

    .line 19
    :cond_83
    iget-object v0, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->b:[C

    iget v1, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    const/16 v2, 0x20

    aput-char v2, v0, v1

    add-int/2addr v1, v5

    .line 20
    iput v1, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->c:I

    .line 21
    iget v0, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    sub-int/2addr v0, v5

    iput v0, v7, Ljoa/zipper/editor/text/SpannableStringBuilder;->d:I

    if-ge v0, v5, :cond_9f

    .line 22
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "mGapLength < 1"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_9f
    add-int/lit8 v0, v9, 0x1

    sub-int v16, v0, v8

    const/4 v1, 0x0

    add-int/lit8 v17, v8, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v17

    move/from16 v3, v17

    move-object v4, v12

    const/4 v12, 0x1

    move v5, v13

    move-object v13, v6

    move v6, v14

    .line 23
    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(ZIILjava/lang/CharSequence;II)I

    move-result v14

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, ""

    move/from16 v2, p1

    .line 24
    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(ZIILjava/lang/CharSequence;II)I

    add-int v2, v8, v14

    add-int v16, v2, v16

    add-int/lit8 v3, v16, -0x1

    const-string v4, ""

    .line 25
    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(ZIILjava/lang/CharSequence;II)I

    if-le v10, v8, :cond_e2

    if-ge v10, v9, :cond_e2

    sub-int/2addr v10, v8

    int-to-long v0, v10

    int-to-long v2, v14

    mul-long v0, v0, v2

    int-to-long v2, v15

    .line 26
    div-long/2addr v0, v2

    long-to-int v1, v0

    add-int v4, v1, v8

    const/4 v1, 0x0

    .line 27
    sget-object v2, Ljoa/zipper/editor/text/Selection;->a:Ljava/lang/Object;

    const/16 v5, 0x22

    move-object/from16 v0, p0

    move v3, v4

    invoke-direct/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(ZLjava/lang/Object;III)V

    :cond_e2
    if-le v11, v8, :cond_fb

    if-ge v11, v9, :cond_fb

    sub-int/2addr v11, v8

    int-to-long v0, v11

    int-to-long v2, v14

    mul-long v0, v0, v2

    int-to-long v2, v15

    .line 28
    div-long/2addr v0, v2

    long-to-int v1, v0

    add-int v4, v1, v8

    const/4 v1, 0x0

    .line 29
    sget-object v2, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    const/16 v5, 0x22

    move-object/from16 v0, p0

    move v3, v4

    invoke-direct/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(ZLjava/lang/Object;III)V

    .line 30
    :cond_fb
    invoke-direct {v7, v13, v8, v15, v14}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a([Landroid/text/TextWatcher;III)V

    .line 31
    invoke-direct {v7, v13}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a([Landroid/text/TextWatcher;)V

    goto :goto_10e

    :cond_102
    :goto_102
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object v3, v12

    move v4, v13

    move v5, v14

    .line 32
    invoke-direct/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(IILjava/lang/CharSequence;II)I

    :goto_10e
    return-object v7
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .registers 2

    if-eqz p1, :cond_5

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;->a:[Landroid/text/InputFilter;

    return-void

    .line 2
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public setSpan(Ljava/lang/Object;III)V
    .registers 11

    const/4 v1, 0x1

    move-object v0, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .line 1
    invoke-direct/range {v0 .. v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->a(ZLjava/lang/Object;III)V

    return-void
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 4

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    invoke-direct {v0, p0, p1, p2}, Ljoa/zipper/editor/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;II)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v0

    .line 2
    new-array v1, v0, [C

    const/4 v2, 0x0

    .line 3
    invoke-virtual {p0, v2, v0, v1, v2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getChars(II[CI)V

    .line 4
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method
