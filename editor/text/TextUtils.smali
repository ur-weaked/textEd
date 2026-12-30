.class public Ljoa/zipper/editor/text/TextUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/TextUtils$EllipsizeCallback;,
        Ljoa/zipper/editor/text/TextUtils$TruncateAt;,
        Ljoa/zipper/editor/text/TextUtils$Reverser;,
        Ljoa/zipper/editor/text/TextUtils$SimpleStringSplitter;,
        Ljoa/zipper/editor/text/TextUtils$StringSplitter;
    }
.end annotation


# static fields
.field private static a:[Ljava/lang/String;

.field public static final b:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private static c:Ljava/lang/Object;

.field private static d:[C


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 1
    sput-object v0, Ljoa/zipper/editor/text/TextUtils;->a:[Ljava/lang/String;

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/TextUtils$1;

    invoke-direct {v0}, Ljoa/zipper/editor/text/TextUtils$1;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/TextUtils;->b:Landroid/os/Parcelable$Creator;

    .line 3
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/TextUtils;->c:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 4
    sput-object v0, Ljoa/zipper/editor/text/TextUtils;->d:[C

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Ljoa/zipper/editor/text/TextUtils;->b(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    return-void
.end method

.method private static a(Landroid/os/Parcel;Landroid/text/Spanned;Ljava/lang/Object;)V
    .registers 4

    .line 2
    invoke-interface {p1, p2}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3
    invoke-interface {p1, p2}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4
    invoke-interface {p1, p2}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method static a([C)V
    .registers 3

    .line 12
    array-length v0, p0

    const/16 v1, 0x3e8

    if-le v0, v1, :cond_6

    return-void

    .line 13
    :cond_6
    sget-object v0, Ljoa/zipper/editor/text/TextUtils;->c:Ljava/lang/Object;

    monitor-enter v0

    .line 14
    :try_start_9
    sput-object p0, Ljoa/zipper/editor/text/TextUtils;->d:[C

    .line 15
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_d

    throw p0
.end method

.method static a(I)[C
    .registers 4

    .line 5
    sget-object v0, Ljoa/zipper/editor/text/TextUtils;->c:Ljava/lang/Object;

    monitor-enter v0

    .line 6
    :try_start_3
    sget-object v1, Ljoa/zipper/editor/text/TextUtils;->d:[C

    const/4 v2, 0x0

    .line 7
    sput-object v2, Ljoa/zipper/editor/text/TextUtils;->d:[C

    .line 8
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_15

    if-eqz v1, :cond_e

    .line 9
    array-length v0, v1

    if-ge v0, p0, :cond_14

    .line 10
    :cond_e
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ArrayUtilsCustom;->idealCharArraySize(I)I

    move-result p0

    new-array v1, p0, [C

    :cond_14
    return-object v1

    :catchall_15
    move-exception p0

    .line 11
    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw p0
.end method

.method private static b(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V
    .registers 5

    .line 1
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    invoke-interface {p1, p2, v0, v1, p0}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method public static varargs concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 11

    .line 1
    array-length v0, p0

    if-nez v0, :cond_6

    const-string p0, ""

    return-object p0

    .line 2
    :cond_6
    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_e

    .line 3
    aget-object p0, p0, v2

    return-object p0

    :cond_e
    const/4 v0, 0x0

    .line 4
    :goto_f
    array-length v3, p0

    if-ge v0, v3, :cond_1c

    .line 5
    aget-object v3, p0, v0

    instance-of v3, v3, Landroid/text/Spanned;

    if-eqz v3, :cond_19

    goto :goto_1d

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_1c
    const/4 v1, 0x0

    .line 6
    :goto_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    .line 7
    :goto_23
    array-length v4, p0

    if-ge v3, v4, :cond_2e

    .line 8
    aget-object v4, p0, v3

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    :cond_2e
    if-nez v1, :cond_35

    .line 9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 10
    :cond_35
    new-instance v6, Landroid/text/SpannableString;

    invoke-direct {v6, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 11
    :goto_3c
    array-length v0, p0

    if-ge v7, v0, :cond_5c

    .line 12
    aget-object v0, p0, v7

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v9

    .line 13
    aget-object v0, p0, v7

    instance-of v0, v0, Landroid/text/Spanned;

    if-eqz v0, :cond_58

    .line 14
    aget-object v0, p0, v7

    check-cast v0, Landroid/text/Spanned;

    const/4 v1, 0x0

    const-class v3, Ljava/lang/Object;

    move v2, v9

    move-object v4, v6

    move v5, v8

    invoke-static/range {v0 .. v5}, Ljoa/zipper/editor/text/TextUtils;->copySpansFrom(Landroid/text/Spanned;IILjava/lang/Class;Landroid/text/Spannable;I)V

    :cond_58
    add-int/2addr v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_3c

    .line 15
    :cond_5c
    new-instance p0, Landroid/text/SpannedString;

    invoke-direct {p0, v6}, Landroid/text/SpannedString;-><init>(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public static copySpansFrom(Landroid/text/Spanned;IILjava/lang/Class;Landroid/text/Spannable;I)V
    .registers 11

    if-nez p3, :cond_4

    .line 1
    const-class p3, Ljava/lang/Object;

    .line 2
    :cond_4
    invoke-interface {p0, p1, p2, p3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p3

    const/4 v0, 0x0

    .line 3
    :goto_9
    array-length v1, p3

    if-ge v0, v1, :cond_30

    .line 4
    aget-object v1, p3, v0

    invoke-interface {p0, v1}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v1

    .line 5
    aget-object v2, p3, v0

    invoke-interface {p0, v2}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v2

    .line 6
    aget-object v3, p3, v0

    invoke-interface {p0, v3}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v3

    if-ge v1, p1, :cond_21

    move v1, p1

    :cond_21
    if-le v2, p2, :cond_24

    move v2, p2

    .line 7
    :cond_24
    aget-object v4, p3, v0

    sub-int/2addr v1, p1

    add-int/2addr v1, p5

    sub-int/2addr v2, p1

    add-int/2addr v2, p5

    invoke-interface {p4, v4, v1, v2, v3}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_30
    return-void
.end method

.method public static dumpSpans(Ljava/lang/CharSequence;Landroid/util/Printer;Ljava/lang/String;)V
    .registers 10

    .line 1
    instance-of v0, p0, Landroid/text/Spanned;

    if-eqz v0, :cond_7c

    .line 2
    move-object v0, p0

    check-cast v0, Landroid/text/Spanned;

    .line 3
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-class v2, Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-interface {v0, v3, v1, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    .line 4
    :goto_12
    array-length v2, v1

    if-ge v3, v2, :cond_93

    .line 5
    aget-object v2, v1, v3

    .line 6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v2}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    .line 7
    invoke-interface {v0, v2}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v6

    .line 8
    invoke-interface {p0, v5, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 10
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    invoke-interface {v0, v2}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v2}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") fl=#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    invoke-interface {v0, v2}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 13
    invoke-interface {p1, v2}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 14
    :cond_7c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ": (no spans)"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    :cond_93
    return-void
.end method

.method public static equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p0, :cond_32

    if-eqz p1, :cond_32

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ne v2, v3, :cond_32

    .line 2
    instance-of v3, p0, Ljava/lang/String;

    if-eqz v3, :cond_20

    instance-of v3, p1, Ljava/lang/String;

    if-eqz v3, :cond_20

    .line 3
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_20
    const/4 v3, 0x0

    :goto_21
    if-ge v3, v2, :cond_31

    .line 4
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_2e

    return v1

    :cond_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    :cond_31
    return v0

    :cond_32
    return v1
.end method

.method public static varargs expandTemplate(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 6

    .line 1
    array-length v0, p1

    const/16 v1, 0x9

    if-gt v0, v1, :cond_8a

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    .line 3
    :goto_b
    :try_start_b
    invoke-virtual {v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->length()I

    move-result v1

    if-ge p0, v1, :cond_89

    .line 4
    invoke-virtual {v0, p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->charAt(I)C

    move-result v1

    const/16 v2, 0x5e

    if-ne v1, v2, :cond_86

    add-int/lit8 v1, p0, 0x1

    .line 5
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->charAt(I)C

    move-result v3

    if-ne v3, v2, :cond_28

    add-int/lit8 p0, p0, 0x2

    .line 6
    invoke-virtual {v0, v1, p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->delete(II)Ljoa/zipper/editor/text/SpannableStringBuilder;

    move p0, v1

    goto :goto_b

    .line 7
    :cond_28
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_86

    .line 8
    invoke-static {v3}, Ljava/lang/Character;->getNumericValue(C)I

    move-result v1
    :try_end_32
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_b .. :try_end_32} :catch_89

    add-int/lit8 v1, v1, -0x1

    const-string v2, "template requests value ^"

    if-ltz v1, :cond_6f

    .line 9
    :try_start_38
    array-length v3, p1

    if-ge v1, v3, :cond_4a

    add-int/lit8 v2, p0, 0x2

    .line 10
    aget-object v3, p1, v1

    invoke-virtual {v0, p0, v2, v3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;

    .line 11
    aget-object v1, p1, v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    add-int/2addr p0, v1

    goto :goto_b

    .line 12
    :cond_4a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "; only "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " provided"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 13
    :cond_6f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_86
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_38 .. :try_end_86} :catch_89

    :cond_86
    add-int/lit8 p0, p0, 0x1

    goto :goto_b

    :catch_89
    :cond_89
    return-object v0

    .line 14
    :cond_8a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "max of 9 values are supported"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_93

    :goto_92
    throw p0

    :goto_93
    goto :goto_92
.end method

.method public static getCapsMode(Ljava/lang/CharSequence;II)I
    .registers 9

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    and-int/lit16 v1, p2, 0x1000

    if-eqz v1, :cond_a

    const/16 v0, 0x1000

    :cond_a
    and-int/lit16 v1, p2, 0x6000

    if-nez v1, :cond_f

    return v0

    :cond_f
    :goto_f
    const/16 v1, 0x27

    const/16 v2, 0x22

    if-lez p1, :cond_2b

    add-int/lit8 v3, p1, -0x1

    .line 1
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-eq v3, v2, :cond_28

    if-eq v3, v1, :cond_28

    .line 2
    invoke-static {v3}, Ljava/lang/Character;->getType(C)I

    move-result v3

    const/16 v4, 0x15

    if-eq v3, v4, :cond_28

    goto :goto_2b

    :cond_28
    add-int/lit8 p1, p1, -0x1

    goto :goto_f

    :cond_2b
    :goto_2b
    move v3, p1

    :goto_2c
    if-lez v3, :cond_3f

    add-int/lit8 v4, v3, -0x1

    .line 3
    invoke-interface {p0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_3c

    const/16 v5, 0x9

    if-ne v4, v5, :cond_3f

    :cond_3c
    add-int/lit8 v3, v3, -0x1

    goto :goto_2c

    :cond_3f
    if-eqz v3, :cond_9f

    add-int/lit8 v4, v3, -0x1

    .line 4
    invoke-interface {p0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_4c

    goto :goto_9f

    :cond_4c
    and-int/lit16 p2, p2, 0x4000

    if-nez p2, :cond_55

    if-eq p1, v3, :cond_54

    or-int/lit16 v0, v0, 0x2000

    :cond_54
    return v0

    :cond_55
    if-ne p1, v3, :cond_58

    return v0

    :cond_58
    :goto_58
    if-lez v3, :cond_70

    add-int/lit8 p1, v3, -0x1

    .line 5
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    if-eq p1, v2, :cond_6d

    if-eq p1, v1, :cond_6d

    .line 6
    invoke-static {p1}, Ljava/lang/Character;->getType(C)I

    move-result p1

    const/16 p2, 0x16

    if-eq p1, p2, :cond_6d

    goto :goto_70

    :cond_6d
    add-int/lit8 v3, v3, -0x1

    goto :goto_58

    :cond_70
    :goto_70
    if-lez v3, :cond_9e

    add-int/lit8 p1, v3, -0x1

    .line 7
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    const/16 p2, 0x2e

    if-eq p1, p2, :cond_84

    const/16 v1, 0x3f

    if-eq p1, v1, :cond_84

    const/16 v1, 0x21

    if-ne p1, v1, :cond_9e

    :cond_84
    if-ne p1, p2, :cond_9b

    add-int/lit8 v3, v3, -0x2

    :goto_88
    if-ltz v3, :cond_9b

    .line 8
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    if-ne p1, p2, :cond_91

    return v0

    .line 9
    :cond_91
    invoke-static {p1}, Ljava/lang/Character;->isLetter(C)Z

    move-result p1

    if-nez p1, :cond_98

    goto :goto_9b

    :cond_98
    add-int/lit8 v3, v3, -0x1

    goto :goto_88

    :cond_9b
    :goto_9b
    or-int/lit16 p0, v0, 0x4000

    return p0

    :cond_9e
    return v0

    :cond_9f
    :goto_9f
    or-int/lit16 p0, v0, 0x2000

    return p0
.end method

.method public static getChars(Ljava/lang/CharSequence;II[CI)V
    .registers 7

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 2
    const-class v1, Ljava/lang/String;

    if-ne v0, v1, :cond_e

    .line 3
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/lang/String;->getChars(II[CI)V

    goto :goto_3a

    .line 4
    :cond_e
    const-class v1, Ljava/lang/StringBuffer;

    if-ne v0, v1, :cond_18

    .line 5
    check-cast p0, Ljava/lang/StringBuffer;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/lang/StringBuffer;->getChars(II[CI)V

    goto :goto_3a

    .line 6
    :cond_18
    const-class v1, Ljava/lang/StringBuilder;

    if-ne v0, v1, :cond_22

    .line 7
    check-cast p0, Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/lang/StringBuilder;->getChars(II[CI)V

    goto :goto_3a

    .line 8
    :cond_22
    instance-of v0, p0, Landroid/text/GetChars;

    if-eqz v0, :cond_2c

    .line 9
    check-cast p0, Landroid/text/GetChars;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/text/GetChars;->getChars(II[CI)V

    goto :goto_3a

    :cond_2c
    :goto_2c
    if-ge p1, p2, :cond_3a

    add-int/lit8 v0, p4, 0x1

    .line 10
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    aput-char v1, p3, p4

    add-int/lit8 p1, p1, 0x1

    move p4, v0

    goto :goto_2c

    :cond_3a
    :goto_3a
    return-void
.end method

.method public static getOffsetAfter(Ljava/lang/CharSequence;I)I
    .registers 6

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ne p1, v0, :cond_7

    return v0

    :cond_7
    add-int/lit8 v1, v0, -0x1

    if-ne p1, v1, :cond_c

    return v0

    .line 2
    :cond_c
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const v1, 0xd800

    if-lt v0, v1, :cond_2d

    const v1, 0xdbff

    if-gt v0, v1, :cond_2d

    add-int/lit8 v0, p1, 0x1

    .line 3
    invoke-interface {p0, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const v2, 0xdc00

    if-lt v1, v2, :cond_2f

    const v2, 0xdfff

    if-gt v1, v2, :cond_2f

    add-int/lit8 v0, p1, 0x2

    goto :goto_2f

    :cond_2d
    add-int/lit8 v0, p1, 0x1

    .line 4
    :cond_2f
    :goto_2f
    instance-of p1, p0, Landroid/text/Spanned;

    if-eqz p1, :cond_55

    .line 5
    check-cast p0, Landroid/text/Spanned;

    const-class p1, Ljoa/zipper/editor/text/style/ReplacementSpan;

    invoke-interface {p0, v0, v0, p1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljoa/zipper/editor/text/style/ReplacementSpan;

    const/4 v1, 0x0

    .line 6
    :goto_3e
    array-length v2, p1

    if-ge v1, v2, :cond_55

    .line 7
    aget-object v2, p1, v1

    invoke-interface {p0, v2}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v2

    .line 8
    aget-object v3, p1, v1

    invoke-interface {p0, v3}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v3

    if-ge v2, v0, :cond_52

    if-le v3, v0, :cond_52

    move v0, v3

    :cond_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_3e

    :cond_55
    return v0
.end method

.method public static getOffsetBefore(Ljava/lang/CharSequence;I)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x1

    if-ne p1, v1, :cond_8

    return v0

    :cond_8
    add-int/lit8 v1, p1, -0x1

    .line 1
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const v2, 0xdc00

    if-lt v1, v2, :cond_2b

    const v2, 0xdfff

    if-gt v1, v2, :cond_2b

    add-int/lit8 v1, p1, -0x2

    .line 2
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const v2, 0xd800

    if-lt v1, v2, :cond_2b

    const v2, 0xdbff

    if-gt v1, v2, :cond_2b

    add-int/lit8 p1, p1, -0x2

    goto :goto_2d

    :cond_2b
    add-int/lit8 p1, p1, -0x1

    .line 3
    :goto_2d
    instance-of v1, p0, Landroid/text/Spanned;

    if-eqz v1, :cond_52

    .line 4
    check-cast p0, Landroid/text/Spanned;

    const-class v1, Ljoa/zipper/editor/text/style/ReplacementSpan;

    invoke-interface {p0, p1, p1, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljoa/zipper/editor/text/style/ReplacementSpan;

    .line 5
    :goto_3b
    array-length v2, v1

    if-ge v0, v2, :cond_52

    .line 6
    aget-object v2, v1, v0

    invoke-interface {p0, v2}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v2

    .line 7
    aget-object v3, v1, v0

    invoke-interface {p0, v3}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v3

    if-ge v2, p1, :cond_4f

    if-le v3, p1, :cond_4f

    move p1, v2

    :cond_4f
    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    :cond_52
    return p1
.end method

.method public static getReverse(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;
    .registers 4

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/TextUtils$Reverser;

    invoke-direct {v0, p0, p1, p2}, Ljoa/zipper/editor/text/TextUtils$Reverser;-><init>(Ljava/lang/CharSequence;II)V

    return-object v0
.end method

.method public static getTrimmedLength(Ljava/lang/CharSequence;)I
    .registers 5

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    const/16 v2, 0x20

    if-ge v1, v0, :cond_12

    .line 2
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-gt v3, v2, :cond_12

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_12
    :goto_12
    if-le v0, v1, :cond_1f

    add-int/lit8 v3, v0, -0x1

    .line 3
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-gt v3, v2, :cond_1f

    add-int/lit8 v0, v0, -0x1

    goto :goto_12

    :cond_1f
    sub-int/2addr v0, v1

    return v0
.end method

.method public static htmlEncode(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 2
    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_48

    .line 3
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_40

    const/16 v3, 0x3c

    if-eq v2, v3, :cond_3a

    const/16 v3, 0x3e

    if-eq v2, v3, :cond_34

    const/16 v3, 0x26

    if-eq v2, v3, :cond_2e

    const/16 v3, 0x27

    if-eq v2, v3, :cond_28

    .line 4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_45

    :cond_28
    const-string v2, "&apos;"

    .line 5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_45

    :cond_2e
    const-string v2, "&amp;"

    .line 6
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_45

    :cond_34
    const-string v2, "&gt;"

    .line 7
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_45

    :cond_3a
    const-string v2, "&lt;"

    .line 8
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_45

    :cond_40
    const-string v2, "&quot;"

    .line 9
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 10
    :cond_48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static indexOf(Ljava/lang/CharSequence;C)I
    .registers 3

    const/4 v0, 0x0

    .line 1
    invoke-static {p0, p1, v0}, Ljoa/zipper/editor/text/TextUtils;->indexOf(Ljava/lang/CharSequence;CI)I

    move-result p0

    return p0
.end method

.method public static indexOf(Ljava/lang/CharSequence;CI)I
    .registers 5

    .line 2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 3
    const-class v1, Ljava/lang/String;

    if-ne v0, v1, :cond_f

    .line 4
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    return p0

    .line 5
    :cond_f
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p0, p1, p2, v0}, Ljoa/zipper/editor/text/TextUtils;->indexOf(Ljava/lang/CharSequence;CII)I

    move-result p0

    return p0
.end method

.method public static indexOf(Ljava/lang/CharSequence;CII)I
    .registers 10

    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 7
    instance-of v1, p0, Landroid/text/GetChars;

    const/4 v2, -0x1

    if-nez v1, :cond_23

    const-class v1, Ljava/lang/StringBuffer;

    if-eq v0, v1, :cond_23

    const-class v1, Ljava/lang/StringBuilder;

    if-eq v0, v1, :cond_23

    const-class v1, Ljava/lang/String;

    if-ne v0, v1, :cond_16

    goto :goto_23

    :cond_16
    :goto_16
    if-ge p2, p3, :cond_22

    .line 8
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_1f

    return p2

    :cond_1f
    add-int/lit8 p2, p2, 0x1

    goto :goto_16

    :cond_22
    return v2

    :cond_23
    :goto_23
    const/16 v0, 0x1f4

    .line 9
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v0

    :goto_29
    if-ge p2, p3, :cond_46

    add-int/lit16 v1, p2, 0x1f4

    if-le v1, p3, :cond_30

    move v1, p3

    :cond_30
    const/4 v3, 0x0

    .line 10
    invoke-static {p0, p2, v1, v0, v3}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    sub-int v4, v1, p2

    :goto_36
    if-ge v3, v4, :cond_44

    .line 11
    aget-char v5, v0, v3

    if-ne v5, p1, :cond_41

    .line 12
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    add-int/2addr v3, p2

    return v3

    :cond_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_36

    :cond_44
    move p2, v1

    goto :goto_29

    .line 13
    :cond_46
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    return v2
.end method

.method public static indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I
    .registers 4

    .line 14
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0}, Ljoa/zipper/editor/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)I

    move-result p0

    return p0
.end method

.method public static indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)I
    .registers 4

    .line 15
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p0, p1, p2, v0}, Ljoa/zipper/editor/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)I

    move-result p0

    return p0
.end method

.method public static indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)I
    .registers 9

    .line 16
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_7

    return p2

    :cond_7
    const/4 v1, 0x0

    .line 17
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 18
    :goto_c
    invoke-static {p0, v2, p2}, Ljoa/zipper/editor/text/TextUtils;->indexOf(Ljava/lang/CharSequence;CI)I

    move-result p2

    sub-int v3, p3, v0

    const/4 v4, -0x1

    if-le p2, v3, :cond_16

    return v4

    :cond_16
    if-gez p2, :cond_19

    return v4

    .line 19
    :cond_19
    invoke-static {p0, p2, p1, v1, v0}, Ljoa/zipper/editor/text/TextUtils;->regionMatches(Ljava/lang/CharSequence;ILjava/lang/CharSequence;II)Z

    move-result v3

    if-eqz v3, :cond_20

    return p2

    :cond_20
    add-int/lit8 p2, p2, 0x1

    goto :goto_c
.end method

.method public static isDigitsOnly(Ljava/lang/CharSequence;)Z
    .registers 5

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_16

    .line 2
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-nez v3, :cond_13

    return v1

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method public static isEmpty(Ljava/lang/CharSequence;)Z
    .registers 1

    if-eqz p0, :cond_b

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    if-nez p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public static isGraphic(C)Z
    .registers 2

    .line 3
    invoke-static {p0}, Ljava/lang/Character;->getType(C)I

    move-result p0

    const/16 v0, 0xf

    if-eq p0, v0, :cond_20

    const/16 v0, 0x10

    if-eq p0, v0, :cond_20

    const/16 v0, 0x13

    if-eq p0, v0, :cond_20

    if-eqz p0, :cond_20

    const/16 v0, 0xd

    if-eq p0, v0, :cond_20

    const/16 v0, 0xe

    if-eq p0, v0, :cond_20

    const/16 v0, 0xc

    if-eq p0, v0, :cond_20

    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    :goto_21
    return p0
.end method

.method public static isGraphic(Ljava/lang/CharSequence;)Z
    .registers 6

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_2f

    .line 2
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->getType(C)I

    move-result v3

    const/16 v4, 0xf

    if-eq v3, v4, :cond_2c

    const/16 v4, 0x10

    if-eq v3, v4, :cond_2c

    const/16 v4, 0x13

    if-eq v3, v4, :cond_2c

    if-eqz v3, :cond_2c

    const/16 v4, 0xd

    if-eq v3, v4, :cond_2c

    const/16 v4, 0xe

    if-eq v3, v4, :cond_2c

    const/16 v4, 0xc

    if-eq v3, v4, :cond_2c

    const/4 p0, 0x1

    return p0

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_2f
    return v1
.end method

.method public static isPrintableAscii(C)Z
    .registers 2

    const/16 v0, 0x20

    if-gt v0, p0, :cond_8

    const/16 v0, 0x7e

    if-le p0, v0, :cond_13

    :cond_8
    const/16 v0, 0xd

    if-eq p0, v0, :cond_13

    const/16 v0, 0xa

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method public static isPrintableAsciiOnly(Ljava/lang/CharSequence;)Z
    .registers 5

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_16

    .line 2
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljoa/zipper/editor/text/TextUtils;->isPrintableAscii(C)Z

    move-result v3

    if-nez v3, :cond_13

    return v1

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method public static join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
    .registers 5

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 7
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v1, :cond_18

    const/4 v1, 0x0

    goto :goto_1b

    .line 8
    :cond_18
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 9
    :goto_1b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 10
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 8

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v1, :cond_1a

    aget-object v5, p1, v4

    if-eqz v3, :cond_11

    const/4 v3, 0x0

    goto :goto_14

    .line 3
    :cond_11
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 4
    :goto_14
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 5
    :cond_1a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static lastIndexOf(Ljava/lang/CharSequence;C)I
    .registers 3

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p0, p1, v0}, Ljoa/zipper/editor/text/TextUtils;->lastIndexOf(Ljava/lang/CharSequence;CI)I

    move-result p0

    return p0
.end method

.method public static lastIndexOf(Ljava/lang/CharSequence;CI)I
    .registers 5

    .line 2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 3
    const-class v1, Ljava/lang/String;

    if-ne v0, v1, :cond_f

    .line 4
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result p0

    return p0

    :cond_f
    const/4 v0, 0x0

    .line 5
    invoke-static {p0, p1, v0, p2}, Ljoa/zipper/editor/text/TextUtils;->lastIndexOf(Ljava/lang/CharSequence;CII)I

    move-result p0

    return p0
.end method

.method public static lastIndexOf(Ljava/lang/CharSequence;CII)I
    .registers 8

    const/4 v0, -0x1

    if-gez p3, :cond_4

    return v0

    .line 6
    :cond_4
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lt p3, v1, :cond_10

    .line 7
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    :cond_10
    add-int/lit8 p3, p3, 0x1

    .line 8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 9
    instance-of v2, p0, Landroid/text/GetChars;

    if-nez v2, :cond_36

    const-class v2, Ljava/lang/StringBuffer;

    if-eq v1, v2, :cond_36

    const-class v2, Ljava/lang/StringBuilder;

    if-eq v1, v2, :cond_36

    const-class v2, Ljava/lang/String;

    if-ne v1, v2, :cond_27

    goto :goto_36

    :cond_27
    add-int/lit8 p3, p3, -0x1

    :goto_29
    if-lt p3, p2, :cond_35

    .line 10
    invoke-interface {p0, p3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    if-ne v1, p1, :cond_32

    return p3

    :cond_32
    add-int/lit8 p3, p3, -0x1

    goto :goto_29

    :cond_35
    return v0

    :cond_36
    :goto_36
    const/16 v1, 0x1f4

    .line 11
    invoke-static {v1}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v1

    :goto_3c
    if-ge p2, p3, :cond_5a

    add-int/lit16 v2, p3, -0x1f4

    if-ge v2, p2, :cond_43

    move v2, p2

    :cond_43
    const/4 v3, 0x0

    .line 12
    invoke-static {p0, v2, p3, v1, v3}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    sub-int/2addr p3, v2

    add-int/lit8 p3, p3, -0x1

    :goto_4a
    if-ltz p3, :cond_58

    .line 13
    aget-char v3, v1, p3

    if-ne v3, p1, :cond_55

    .line 14
    invoke-static {v1}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    add-int/2addr p3, v2

    return p3

    :cond_55
    add-int/lit8 p3, p3, -0x1

    goto :goto_4a

    :cond_58
    move p3, v2

    goto :goto_3c

    .line 15
    :cond_5a
    invoke-static {v1}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    return v0
.end method

.method public static regionMatches(Ljava/lang/CharSequence;ILjava/lang/CharSequence;II)Z
    .registers 8

    mul-int/lit8 v0, p4, 0x2

    .line 1
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v0

    add-int v1, p1, p4

    const/4 v2, 0x0

    .line 2
    invoke-static {p0, p1, v1, v0, v2}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    add-int p0, p3, p4

    .line 3
    invoke-static {p2, p3, p0, v0, p4}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    const/4 p0, 0x0

    :goto_12
    if-ge p0, p4, :cond_20

    .line 4
    aget-char p1, v0, p0

    add-int p2, p0, p4

    aget-char p2, v0, p2

    if-eq p1, p2, :cond_1d

    goto :goto_21

    :cond_1d
    add-int/lit8 p0, p0, 0x1

    goto :goto_12

    :cond_20
    const/4 v2, 0x1

    .line 5
    :goto_21
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    return v2
.end method

.method public static replace(Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 9

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    const/4 v1, 0x0

    .line 2
    :goto_7
    array-length v2, p1

    if-ge v1, v2, :cond_23

    .line 3
    aget-object v2, p1, v1

    invoke-static {v0, v2}, Ljoa/zipper/editor/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I

    move-result v2

    if-ltz v2, :cond_20

    .line 4
    aget-object v3, p1, v1

    aget-object v4, p1, v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v2

    const/16 v5, 0x21

    invoke-virtual {v0, v3, v2, v4, v5}, Ljoa/zipper/editor/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 5
    :cond_23
    :goto_23
    array-length v1, p1

    if-ge p0, v1, :cond_3c

    .line 6
    aget-object v1, p1, p0

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v1

    .line 7
    aget-object v2, p1, p0

    invoke-virtual {v0, v2}, Ljoa/zipper/editor/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v2

    if-ltz v1, :cond_39

    .line 8
    aget-object v3, p2, p0

    invoke-virtual {v0, v1, v2, v3}, Ljoa/zipper/editor/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Ljoa/zipper/editor/text/SpannableStringBuilder;

    :cond_39
    add-int/lit8 p0, p0, 0x1

    goto :goto_23

    :cond_3c
    return-object v0
.end method

.method public static split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    .line 2
    sget-object p0, Ljoa/zipper/editor/text/TextUtils;->a:[Ljava/lang/String;

    return-object p0

    :cond_9
    const/4 v0, -0x1

    .line 3
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static split(Ljava/lang/String;Ljava/util/regex/Pattern;)[Ljava/lang/String;
    .registers 3

    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    .line 5
    sget-object p0, Ljoa/zipper/editor/text/TextUtils;->a:[Ljava/lang/String;

    return-object p0

    :cond_9
    const/4 v0, -0x1

    .line 6
    invoke-virtual {p1, p0, v0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stringOrSpannedString(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1
    :cond_4
    instance-of v0, p0, Landroid/text/SpannedString;

    if-eqz v0, :cond_9

    return-object p0

    .line 2
    :cond_9
    instance-of v0, p0, Landroid/text/Spanned;

    if-eqz v0, :cond_13

    .line 3
    new-instance v0, Landroid/text/SpannedString;

    invoke-direct {v0, p0}, Landroid/text/SpannedString;-><init>(Ljava/lang/CharSequence;)V

    return-object v0

    .line 4
    :cond_13
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static substring(Ljava/lang/CharSequence;II)Ljava/lang/String;
    .registers 6

    .line 1
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 2
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3
    :cond_b
    instance-of v0, p0, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_16

    .line 4
    check-cast p0, Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5
    :cond_16
    instance-of v0, p0, Ljava/lang/StringBuffer;

    if-eqz v0, :cond_21

    .line 6
    check-cast p0, Ljava/lang/StringBuffer;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    sub-int v0, p2, p1

    .line 7
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v1

    .line 8
    instance-of v2, p0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    if-eqz v2, :cond_40

    if-lt p2, p1, :cond_3d

    if-ltz p1, :cond_3d

    if-ltz p2, :cond_3d

    .line 9
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-gt p1, v2, :cond_3d

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-le p2, v2, :cond_40

    :cond_3d
    const-string p0, ""

    return-object p0

    :cond_40
    const/4 v2, 0x0

    .line 10
    invoke-static {p0, p1, p2, v1, v2}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    .line 11
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1, v2, v0}, Ljava/lang/String;-><init>([CII)V

    .line 12
    invoke-static {v1}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    return-object p0
.end method

.method public static writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V
    .registers 10

    .line 1
    instance-of v0, p0, Landroid/text/Spanned;

    if-eqz v0, :cond_4c

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4
    move-object v1, p0

    check-cast v1, Landroid/text/Spanned;

    .line 5
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    const-class v2, Ljava/lang/Object;

    invoke-interface {v1, v0, p0, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    .line 6
    :goto_1d
    array-length v3, p0

    if-ge v2, v3, :cond_48

    .line 7
    aget-object v3, p0, v2

    .line 8
    aget-object v4, p0, v2

    .line 9
    instance-of v5, v4, Landroid/text/style/CharacterStyle;

    if-eqz v5, :cond_2e

    .line 10
    check-cast v4, Landroid/text/style/CharacterStyle;

    invoke-virtual {v4}, Landroid/text/style/CharacterStyle;->getUnderlying()Landroid/text/style/CharacterStyle;

    move-result-object v4

    .line 11
    :cond_2e
    instance-of v5, v4, Landroid/text/ParcelableSpan;

    if-eqz v5, :cond_45

    .line 12
    check-cast v4, Landroid/text/ParcelableSpan;

    .line 13
    invoke-interface {v4}, Landroid/text/ParcelableSpan;->getSpanTypeId()I

    move-result v5

    const/16 v6, 0x12

    if-gt v5, v6, :cond_45

    .line 14
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 15
    invoke-interface {v4, p1, p2}, Landroid/text/ParcelableSpan;->writeToParcel(Landroid/os/Parcel;I)V

    .line 16
    invoke-static {p1, v1, v3}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spanned;Ljava/lang/Object;)V

    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 17
    :cond_48
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_5e

    :cond_4c
    const/4 p2, 0x1

    .line 18
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz p0, :cond_5a

    .line 19
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_5e

    :cond_5a
    const/4 p0, 0x0

    .line 20
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :goto_5e
    return-void
.end method
