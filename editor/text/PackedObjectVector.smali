.class Ljoa/zipper/editor/text/PackedObjectVector;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:[Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    const/4 p1, 0x0

    .line 3
    invoke-static {p1}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v0

    iget v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    div-int/2addr v0, v1

    iput v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->b:I

    .line 4
    iput p1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    .line 5
    iput v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    mul-int v0, v0, v1

    .line 6
    new-array p1, v0, [Ljava/lang/Object;

    iput-object p1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->e:[Ljava/lang/Object;

    return-void
.end method

.method private a()V
    .registers 8

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedObjectVector;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 2
    iget v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    mul-int v0, v0, v1

    invoke-static {v0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealIntArraySize(I)I

    move-result v0

    iget v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    div-int/2addr v0, v1

    mul-int v2, v0, v1

    .line 3
    new-array v2, v2, [Ljava/lang/Object;

    .line 4
    iget v3, p0, Ljoa/zipper/editor/text/PackedObjectVector;->b:I

    iget v4, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    iget v5, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    add-int/2addr v5, v4

    sub-int/2addr v3, v5

    .line 5
    iget-object v5, p0, Ljoa/zipper/editor/text/PackedObjectVector;->e:[Ljava/lang/Object;

    mul-int v1, v1, v4

    const/4 v4, 0x0

    invoke-static {v5, v4, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->e:[Ljava/lang/Object;

    iget v4, p0, Ljoa/zipper/editor/text/PackedObjectVector;->b:I

    sub-int/2addr v4, v3

    iget v5, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    mul-int v4, v4, v5

    sub-int v6, v0, v3

    mul-int v6, v6, v5

    mul-int v3, v3, v5

    invoke-static {v1, v4, v2, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 7
    iget v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    iget v3, p0, Ljoa/zipper/editor/text/PackedObjectVector;->b:I

    sub-int v3, v0, v3

    add-int/2addr v1, v3

    iput v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    .line 8
    iput v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->b:I

    .line 9
    iput-object v2, p0, Ljoa/zipper/editor/text/PackedObjectVector;->e:[Ljava/lang/Object;

    return-void
.end method

.method private a(I)V
    .registers 10

    .line 10
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x0

    if-le p1, v0, :cond_34

    .line 11
    iget v2, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    add-int v3, p1, v2

    add-int v4, v0, v2

    sub-int/2addr v3, v4

    add-int/2addr v0, v2

    .line 12
    :goto_10
    iget v2, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    iget v4, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    add-int v5, v2, v4

    add-int/2addr v5, v3

    if-ge v0, v5, :cond_5b

    add-int/2addr v4, v2

    sub-int v4, v0, v4

    add-int/2addr v4, v2

    const/4 v2, 0x0

    .line 13
    :goto_1e
    iget v5, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    if-ge v2, v5, :cond_31

    .line 14
    iget-object v6, p0, Ljoa/zipper/editor/text/PackedObjectVector;->e:[Ljava/lang/Object;

    mul-int v7, v0, v5

    add-int/2addr v7, v2

    aget-object v7, v6, v7

    mul-int v5, v5, v4

    add-int/2addr v5, v2

    .line 15
    aput-object v7, v6, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_34
    sub-int/2addr v0, p1

    add-int v2, p1, v0

    add-int/lit8 v2, v2, -0x1

    :goto_39
    if-lt v2, p1, :cond_5b

    sub-int v3, v2, p1

    .line 16
    iget v4, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    add-int/2addr v3, v4

    iget v4, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    add-int/2addr v3, v4

    sub-int/2addr v3, v0

    const/4 v4, 0x0

    .line 17
    :goto_45
    iget v5, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    if-ge v4, v5, :cond_58

    .line 18
    iget-object v6, p0, Ljoa/zipper/editor/text/PackedObjectVector;->e:[Ljava/lang/Object;

    mul-int v7, v2, v5

    add-int/2addr v7, v4

    aget-object v7, v6, v7

    mul-int v5, v5, v3

    add-int/2addr v5, v4

    .line 19
    aput-object v7, v6, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_45

    :cond_58
    add-int/lit8 v2, v2, -0x1

    goto :goto_39

    .line 20
    :cond_5b
    iput p1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    return-void
.end method


# virtual methods
.method public deleteAt(II)V
    .registers 3

    add-int/2addr p1, p2

    .line 1
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/PackedObjectVector;->a(I)V

    .line 2
    iget p1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    sub-int/2addr p1, p2

    iput p1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    .line 3
    iget p1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    add-int/2addr p1, p2

    iput p1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/PackedObjectVector;->size()I

    return-void
.end method

.method public getValue(II)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TE;"
        }
    .end annotation

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    if-lt p1, v0, :cond_7

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    add-int/2addr p1, v0

    .line 3
    :cond_7
    iget-object v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->e:[Ljava/lang/Object;

    iget v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    mul-int p1, p1, v1

    add-int/2addr p1, p2

    aget-object p1, v0, p1

    return-object p1
.end method

.method public insertAt(I[Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[TE;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/PackedObjectVector;->a(I)V

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    if-nez v0, :cond_a

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/PackedObjectVector;->a()V

    .line 4
    :cond_a
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    .line 5
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    const/4 v0, 0x0

    if-nez p2, :cond_24

    .line 6
    :goto_19
    iget p2, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    if-ge v0, p2, :cond_30

    const/4 p2, 0x0

    .line 7
    invoke-virtual {p0, p1, v0, p2}, Ljoa/zipper/editor/text/PackedObjectVector;->setValue(IILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 8
    :cond_24
    :goto_24
    iget v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    if-ge v0, v1, :cond_30

    .line 9
    aget-object v1, p2, v0

    invoke-virtual {p0, p1, v0, v1}, Ljoa/zipper/editor/text/PackedObjectVector;->setValue(IILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    :cond_30
    return-void
.end method

.method public setValue(IILjava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IITE;)V"
        }
    .end annotation

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->c:I

    if-lt p1, v0, :cond_7

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    add-int/2addr p1, v0

    .line 3
    :cond_7
    iget-object v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->e:[Ljava/lang/Object;

    iget v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    mul-int p1, p1, v1

    add-int/2addr p1, p2

    aput-object p3, v0, p1

    return-void
.end method

.method public size()I
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->b:I

    iget v1, p0, Ljoa/zipper/editor/text/PackedObjectVector;->d:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public width()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/PackedObjectVector;->a:I

    return v0
.end method
