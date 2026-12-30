.class public Ljoa/zipper/editor/text/util/ArrayUtilsCustom;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static a:[Ljava/lang/Object;

.field private static b:[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    .line 1
    sput-object v0, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->a:[Ljava/lang/Object;

    const/16 v0, 0x49

    new-array v0, v0, [Ljava/lang/Object;

    .line 2
    sput-object v0, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->b:[Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static contains([Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;TT;)Z"
        }
    .end annotation

    .line 1
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_19

    aget-object v3, p0, v2

    const/4 v4, 0x1

    if-nez v3, :cond_d

    if-nez p1, :cond_16

    return v4

    :cond_d
    if-eqz p1, :cond_16

    .line 2
    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    return v4

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_19
    return v1
.end method

.method public static emptyArray(Ljava/lang/Class;)[Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 1
    const-class v0, Ljava/lang/Object;

    if-ne p0, v0, :cond_7

    .line 2
    sget-object p0, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->a:[Ljava/lang/Object;

    return-object p0

    .line 3
    :cond_7
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    div-int/lit8 v0, v0, 0x8

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    rem-int/lit8 v0, v0, 0x49

    .line 4
    sget-object v1, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->b:[Ljava/lang/Object;

    aget-object v1, v1, v0

    if-eqz v1, :cond_23

    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v2

    if-eq v2, p0, :cond_2c

    :cond_23
    const/4 v1, 0x0

    .line 6
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    .line 7
    sget-object p0, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->b:[Ljava/lang/Object;

    aput-object v1, p0, v0

    .line 8
    :cond_2c
    check-cast v1, [Ljava/lang/Object;

    return-object v1
.end method

.method public static equals([B[BI)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p0, :cond_1e

    if-eqz p1, :cond_1e

    .line 1
    array-length v2, p0

    if-lt v2, p2, :cond_1e

    array-length v2, p1

    if-ge v2, p2, :cond_10

    goto :goto_1e

    :cond_10
    const/4 v2, 0x0

    :goto_11
    if-ge v2, p2, :cond_1d

    .line 2
    aget-byte v3, p0, v2

    aget-byte v4, p1, v2

    if-eq v3, v4, :cond_1a

    return v1

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_1d
    return v0

    :cond_1e
    :goto_1e
    return v1
.end method

.method public static idealBooleanArraySize(I)I
    .registers 1

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result p0

    return p0
.end method

.method public static idealByteArraySize(I)I
    .registers 3

    const/4 v0, 0x4

    :goto_1
    const/16 v1, 0x20

    if-ge v0, v1, :cond_f

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    add-int/lit8 v1, v1, -0xc

    if-gt p0, v1, :cond_c

    return v1

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return p0
.end method

.method public static idealCharArraySize(I)I
    .registers 1

    mul-int/lit8 p0, p0, 0x2

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public static idealFloatArraySize(I)I
    .registers 1

    mul-int/lit8 p0, p0, 0x4

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public static idealIntArraySize(I)I
    .registers 1

    mul-int/lit8 p0, p0, 0x4

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public static idealLongArraySize(I)I
    .registers 1

    mul-int/lit8 p0, p0, 0x8

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x8

    return p0
.end method

.method public static idealObjectArraySize(I)I
    .registers 1

    mul-int/lit8 p0, p0, 0x4

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public static idealShortArraySize(I)I
    .registers 1

    mul-int/lit8 p0, p0, 0x2

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealByteArraySize(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    return p0
.end method
