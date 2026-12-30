.class Ljoa/zipper/editor/text/PackedIntVector;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:[I

.field private f:[I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    .line 4
    iput v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    .line 5
    iput v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    mul-int/lit8 p1, p1, 0x2

    .line 7
    new-array p1, p1, [I

    iput-object p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    return-void
.end method

.method private final a()V
    .registers 11

    .line 7
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    .line 8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    mul-int v1, v1, v0

    .line 9
    invoke-static {v1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v1

    div-int/2addr v1, v0

    mul-int v2, v1, v0

    .line 10
    new-array v2, v2, [I

    .line 11
    iget-object v3, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 12
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    .line 13
    iget v5, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    iget v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr v6, v4

    sub-int/2addr v5, v6

    .line 14
    iget-object v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    const/4 v7, 0x0

    if-eqz v6, :cond_37

    mul-int v8, v0, v4

    .line 15
    invoke-static {v6, v7, v2, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 16
    iget-object v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    iget v8, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    sub-int/2addr v8, v5

    mul-int v8, v8, v0

    sub-int v9, v1, v5

    mul-int v9, v9, v0

    mul-int v5, v5, v0

    invoke-static {v6, v8, v2, v9, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_37
    :goto_37
    if-ge v7, v0, :cond_4f

    .line 17
    aget v5, v3, v7

    if-lt v5, v4, :cond_4c

    .line 18
    aget v5, v3, v7

    iget v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    sub-int v6, v1, v6

    add-int/2addr v5, v6

    aput v5, v3, v7

    .line 19
    aget v5, v3, v7

    if-ge v5, v4, :cond_4c

    .line 20
    aput v4, v3, v7

    :cond_4c
    add-int/lit8 v7, v7, 0x1

    goto :goto_37

    .line 21
    :cond_4f
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    iget v3, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    sub-int v3, v1, v3

    add-int/2addr v0, v3

    iput v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    .line 22
    iput v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    .line 23
    iput-object v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    return-void
.end method

.method private final a(I)V
    .registers 11

    .line 24
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    .line 25
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v1

    add-int/2addr v1, p1

    mul-int v1, v1, v0

    .line 26
    invoke-static {v1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result p1

    div-int/2addr p1, v0

    mul-int v1, p1, v0

    .line 27
    new-array v1, v1, [I

    .line 28
    iget-object v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 29
    iget v3, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    .line 30
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    iget v5, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr v5, v3

    sub-int/2addr v4, v5

    .line 31
    iget-object v5, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    const/4 v6, 0x0

    if-eqz v5, :cond_36

    mul-int v7, v0, v3

    .line 32
    invoke-static {v5, v6, v1, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 33
    iget-object v5, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    iget v7, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    sub-int/2addr v7, v4

    mul-int v7, v7, v0

    sub-int v8, p1, v4

    mul-int v8, v8, v0

    mul-int v4, v4, v0

    invoke-static {v5, v7, v1, v8, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_36
    :goto_36
    if-ge v6, v0, :cond_4e

    .line 34
    aget v4, v2, v6

    if-lt v4, v3, :cond_4b

    .line 35
    aget v4, v2, v6

    iget v5, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    sub-int v5, p1, v5

    add-int/2addr v4, v5

    aput v4, v2, v6

    .line 36
    aget v4, v2, v6

    if-ge v4, v3, :cond_4b

    .line 37
    aput v3, v2, v6

    :cond_4b
    add-int/lit8 v6, v6, 0x1

    goto :goto_36

    .line 38
    :cond_4e
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    iget v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    sub-int v2, p1, v2

    add-int/2addr v0, v2

    iput v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    .line 39
    iput p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    .line 40
    iput-object v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    return-void
.end method

.method private final a(II)V
    .registers 10

    .line 41
    iget-object v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 42
    iget-object v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    .line 43
    iget v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    .line 44
    aget v3, v0, p1

    if-ne p2, v3, :cond_b

    return-void

    .line 45
    :cond_b
    aget v3, v0, p1

    if-le p2, v3, :cond_22

    .line 46
    aget v3, v0, p1

    :goto_11
    if-ge v3, p2, :cond_36

    mul-int v4, v3, v2

    add-int/2addr v4, p1

    .line 47
    aget v5, v1, v4

    add-int v6, p1, v2

    aget v6, v0, v6

    add-int/2addr v5, v6

    aput v5, v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_22
    move v3, p2

    .line 48
    :goto_23
    aget v4, v0, p1

    if-ge v3, v4, :cond_36

    mul-int v4, v3, v2

    add-int/2addr v4, p1

    .line 49
    aget v5, v1, v4

    add-int v6, p1, v2

    aget v6, v0, v6

    sub-int/2addr v5, v6

    aput v5, v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 50
    :cond_36
    aput p2, v0, p1

    return-void
.end method

.method private a(III)V
    .registers 6

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-lt p1, v0, :cond_7

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr p1, v0

    .line 3
    :cond_7
    iget-object v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 4
    aget v1, v0, p2

    if-lt p1, v1, :cond_13

    .line 5
    iget v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/2addr v1, p2

    aget v0, v0, v1

    sub-int/2addr p3, v0

    .line 6
    :cond_13
    iget-object v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    iget v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    mul-int p1, p1, v1

    add-int/2addr p1, p2

    aput p3, v0, p1

    return-void
.end method

.method private final b(I)V
    .registers 13

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x0

    if-le p1, v0, :cond_45

    .line 2
    iget v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int v3, p1, v2

    add-int v4, v0, v2

    sub-int/2addr v3, v4

    .line 3
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    .line 4
    iget-object v5, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 5
    iget-object v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    add-int/2addr v0, v2

    move v2, v0

    :goto_17
    add-int v7, v0, v3

    if-ge v2, v7, :cond_7f

    sub-int v7, v2, v0

    .line 6
    iget v8, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    add-int/2addr v7, v8

    const/4 v8, 0x0

    :goto_21
    if-ge v8, v4, :cond_42

    mul-int v9, v2, v4

    add-int/2addr v9, v8

    .line 7
    aget v9, v6, v9

    .line 8
    aget v10, v5, v8

    if-lt v2, v10, :cond_31

    add-int v10, v8, v4

    .line 9
    aget v10, v5, v10

    add-int/2addr v9, v10

    .line 10
    :cond_31
    aget v10, v5, v8

    if-lt v7, v10, :cond_3a

    add-int v10, v8, v4

    .line 11
    aget v10, v5, v10

    sub-int/2addr v9, v10

    :cond_3a
    mul-int v10, v7, v4

    add-int/2addr v10, v8

    .line 12
    aput v9, v6, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_21

    :cond_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_45
    sub-int v2, v0, p1

    .line 13
    iget v3, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    .line 14
    iget-object v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 15
    iget-object v5, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    .line 16
    iget v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr v0, v6

    add-int v6, p1, v2

    add-int/lit8 v6, v6, -0x1

    :goto_54
    if-lt v6, p1, :cond_7f

    sub-int v7, v6, p1

    add-int/2addr v7, v0

    sub-int/2addr v7, v2

    const/4 v8, 0x0

    :goto_5b
    if-ge v8, v3, :cond_7c

    mul-int v9, v6, v3

    add-int/2addr v9, v8

    .line 17
    aget v9, v5, v9

    .line 18
    aget v10, v4, v8

    if-lt v6, v10, :cond_6b

    add-int v10, v8, v3

    .line 19
    aget v10, v4, v10

    add-int/2addr v9, v10

    .line 20
    :cond_6b
    aget v10, v4, v8

    if-lt v7, v10, :cond_74

    add-int v10, v8, v3

    .line 21
    aget v10, v4, v10

    sub-int/2addr v9, v10

    :cond_74
    mul-int v10, v7, v3

    add-int/2addr v10, v8

    .line 22
    aput v9, v5, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_5b

    :cond_7c
    add-int/lit8 v6, v6, -0x1

    goto :goto_54

    .line 23
    :cond_7f
    iput p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    return-void
.end method


# virtual methods
.method public adjustValuesBelow(III)V
    .registers 5

    or-int v0, p1, p2

    if-ltz v0, :cond_25

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v0

    if-gt p1, v0, :cond_25

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->width()I

    move-result v0

    if-ge p2, v0, :cond_25

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-lt p1, v0, :cond_17

    .line 4
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr p1, v0

    .line 5
    :cond_17
    invoke-direct {p0, p2, p1}, Ljoa/zipper/editor/text/PackedIntVector;->a(II)V

    .line 6
    iget-object p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/2addr p2, v0

    aget v0, p1, p2

    add-int/2addr v0, p3

    aput v0, p1, p2

    return-void

    .line 7
    :cond_25
    new-instance p3, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public deleteAt(II)V
    .registers 5

    or-int v0, p1, p2

    if-ltz v0, :cond_1a

    add-int v0, p1, p2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v1

    if-gt v0, v1, :cond_1a

    .line 2
    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/PackedIntVector;->b(I)V

    .line 3
    iget p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    sub-int/2addr p1, p2

    iput p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    .line 4
    iget p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr p1, p2

    iput p1, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    return-void

    .line 5
    :cond_1a
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public findRowWhenPredicateValue(IIIII)I
    .registers 12

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    or-int v1, p1, p3

    if-ltz v1, :cond_37

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v1

    if-ge p2, v1, :cond_37

    if-ge p3, v0, :cond_37

    const/4 v1, 0x0

    :goto_f
    if-gt p1, p2, :cond_36

    .line 3
    iget v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-lt p1, v2, :cond_19

    .line 4
    iget v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr v2, p1

    goto :goto_1a

    :cond_19
    move v2, p1

    .line 5
    :goto_1a
    iget-object v3, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    mul-int v4, v2, v0

    add-int/2addr v4, p3

    aget v3, v3, v4

    .line 6
    iget-object v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 7
    aget v5, v4, p3

    if-lt v2, v5, :cond_2c

    add-int v2, p3, v0

    .line 8
    aget v2, v4, v2

    add-int/2addr v3, v2

    :cond_2c
    if-ne v3, p4, :cond_33

    add-int/lit8 v1, v1, 0x1

    if-ne p5, v1, :cond_33

    return p1

    :cond_33
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    :cond_36
    return v1

    .line 9
    :cond_37
    new-instance p4, Ljava/lang/IndexOutOfBoundsException;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ~ "

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    goto :goto_5a

    :goto_59
    throw p4

    :goto_5a
    goto :goto_59
.end method

.method public getCountWhenPredicateValue(IIII)I
    .registers 11

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    or-int v1, p1, p3

    if-ltz v1, :cond_34

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v1

    if-ge p2, v1, :cond_34

    if-ge p3, v0, :cond_34

    const/4 v1, 0x0

    :goto_f
    if-gt p1, p2, :cond_33

    .line 3
    iget v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-lt p1, v2, :cond_19

    .line 4
    iget v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr v2, p1

    goto :goto_1a

    :cond_19
    move v2, p1

    .line 5
    :goto_1a
    iget-object v3, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    mul-int v4, v2, v0

    add-int/2addr v4, p3

    aget v3, v3, v4

    .line 6
    iget-object v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 7
    aget v5, v4, p3

    if-lt v2, v5, :cond_2c

    add-int v2, p3, v0

    .line 8
    aget v2, v4, v2

    add-int/2addr v3, v2

    :cond_2c
    if-ne v3, p4, :cond_30

    add-int/lit8 v1, v1, 0x1

    :cond_30
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    :cond_33
    return v1

    .line 9
    :cond_34
    new-instance p4, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ~ "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    goto :goto_57

    :goto_56
    throw p4

    :goto_57
    goto :goto_56
.end method

.method public getValue(II)I
    .registers 7

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    or-int v1, p1, p2

    if-ltz v1, :cond_27

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v1

    if-ge p1, v1, :cond_27

    if-ge p2, v0, :cond_27

    .line 3
    iget v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-lt p1, v1, :cond_15

    .line 4
    iget v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr p1, v1

    .line 5
    :cond_15
    iget-object v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    mul-int v2, p1, v0

    add-int/2addr v2, p2

    aget v1, v1, v2

    .line 6
    iget-object v2, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 7
    aget v3, v2, p2

    if-lt p1, v3, :cond_26

    add-int/2addr p2, v0

    .line 8
    aget p1, v2, p2

    add-int/2addr v1, p1

    :cond_26
    return v1

    .line 9
    :cond_27
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insertAllAt(ILjava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "[I>;)V"
        }
    .end annotation

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_12

    .line 2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    sub-int/2addr v0, v1

    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/PackedIntVector;->a(I)V

    :cond_12
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 3
    :goto_14
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_b0

    add-int v2, p1, v1

    if-ltz v2, :cond_99

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v3

    if-gt v2, v3, :cond_99

    .line 5
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 6
    invoke-direct {p0, v2}, Ljoa/zipper/editor/text/PackedIntVector;->b(I)V

    .line 7
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    if-nez v4, :cond_34

    .line 8
    invoke-direct {p0}, Ljoa/zipper/editor/text/PackedIntVector;->a()V

    .line 9
    :cond_34
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    .line 10
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    if-nez v3, :cond_6c

    .line 11
    iget v3, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/lit8 v3, v3, -0x1

    :goto_46
    if-ltz v3, :cond_95

    .line 12
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-lt v2, v4, :cond_50

    .line 13
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr v4, v2

    goto :goto_51

    :cond_50
    move v4, v2

    .line 14
    :goto_51
    iget-object v5, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 15
    aget v6, v5, v3

    if-lt v4, v6, :cond_5f

    .line 16
    iget v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/2addr v6, v3

    aget v5, v5, v6

    rsub-int/lit8 v5, v5, 0x0

    goto :goto_60

    :cond_5f
    const/4 v5, 0x0

    .line 17
    :goto_60
    iget-object v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    iget v7, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    mul-int v4, v4, v7

    add-int/2addr v4, v3

    aput v5, v6, v4

    add-int/lit8 v3, v3, -0x1

    goto :goto_46

    .line 18
    :cond_6c
    iget v4, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/lit8 v4, v4, -0x1

    :goto_70
    if-ltz v4, :cond_95

    .line 19
    aget v5, v3, v4

    .line 20
    iget v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-lt v2, v6, :cond_7c

    .line 21
    iget v6, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr v6, v2

    goto :goto_7d

    :cond_7c
    move v6, v2

    .line 22
    :goto_7d
    iget-object v7, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 23
    aget v8, v7, v4

    if-lt v6, v8, :cond_89

    .line 24
    iget v8, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/2addr v8, v4

    aget v7, v7, v8

    sub-int/2addr v5, v7

    .line 25
    :cond_89
    iget-object v7, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    iget v8, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    mul-int v6, v6, v8

    add-int/2addr v6, v4

    aput v5, v7, v6

    add-int/lit8 v4, v4, -0x1

    goto :goto_70

    :cond_95
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_14

    .line 26
    :cond_99
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "row "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b0
    return-void
.end method

.method public insertAt(I[I)V
    .registers 5

    if-ltz p1, :cond_5e

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v0

    if-gt p1, v0, :cond_5e

    if-eqz p2, :cond_2a

    .line 2
    array-length v0, p2

    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->width()I

    move-result v1

    if-lt v0, v1, :cond_12

    goto :goto_2a

    .line 3
    :cond_12
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "value count "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p2, p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 4
    :cond_2a
    :goto_2a
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/PackedIntVector;->b(I)V

    .line 5
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    if-nez v0, :cond_34

    .line 6
    invoke-direct {p0}, Ljoa/zipper/editor/text/PackedIntVector;->a()V

    .line 7
    :cond_34
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    .line 8
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    if-nez p2, :cond_4f

    .line 9
    iget p2, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/lit8 p2, p2, -0x1

    :goto_46
    if-ltz p2, :cond_5d

    const/4 v0, 0x0

    .line 10
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/PackedIntVector;->a(III)V

    add-int/lit8 p2, p2, -0x1

    goto :goto_46

    .line 11
    :cond_4f
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/lit8 v0, v0, -0x1

    :goto_53
    if-ltz v0, :cond_5d

    .line 12
    aget v1, p2, v0

    invoke-direct {p0, p1, v0, v1}, Ljoa/zipper/editor/text/PackedIntVector;->a(III)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_53

    :cond_5d
    return-void

    .line 13
    :cond_5e
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "row "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    goto :goto_76

    :goto_75
    throw p2

    :goto_76
    goto :goto_75
.end method

.method public setValue(III)V
    .registers 6

    or-int v0, p1, p2

    if-ltz v0, :cond_2b

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v0

    if-ge p1, v0, :cond_2b

    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    if-ge p2, v0, :cond_2b

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->c:I

    if-lt p1, v0, :cond_15

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    add-int/2addr p1, v0

    .line 4
    :cond_15
    iget-object v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->f:[I

    .line 5
    aget v1, v0, p2

    if-lt p1, v1, :cond_21

    .line 6
    iget v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    add-int/2addr v1, p2

    aget v0, v0, v1

    sub-int/2addr p3, v0

    .line 7
    :cond_21
    iget-object v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->e:[I

    iget v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    mul-int p1, p1, v1

    add-int/2addr p1, p2

    aput p3, v0, p1

    return-void

    .line 8
    :cond_2b
    new-instance p3, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public size()I
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->b:I

    iget v1, p0, Ljoa/zipper/editor/text/PackedIntVector;->d:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public width()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedIntVector;->a:I

    return v0
.end method
