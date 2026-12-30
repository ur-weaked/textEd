.class public Ljoa/zipper/editor/text/AlteredCharSequence;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/CharSequence;
.implements Landroid/text/GetChars;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;
    }
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:[C

.field private d:Ljava/lang/CharSequence;


# direct methods
.method private constructor <init>(Ljava/lang/CharSequence;[CII)V
    .registers 5

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->d:Ljava/lang/CharSequence;

    .line 4
    iput-object p2, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->c:[C

    .line 5
    iput p3, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->a:I

    .line 6
    iput p4, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->b:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/CharSequence;[CIILjoa/zipper/editor/text/AlteredCharSequence$1;)V
    .registers 6

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/AlteredCharSequence;-><init>(Ljava/lang/CharSequence;[CII)V

    return-void
.end method

.method public static make(Ljava/lang/CharSequence;[CII)Ljoa/zipper/editor/text/AlteredCharSequence;
    .registers 11

    .line 1
    instance-of v0, p0, Landroid/text/Spanned;

    if-eqz v0, :cond_10

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v1 .. v6}, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;-><init>(Ljava/lang/CharSequence;[CIILjoa/zipper/editor/text/AlteredCharSequence$1;)V

    return-object v0

    .line 3
    :cond_10
    new-instance v0, Ljoa/zipper/editor/text/AlteredCharSequence;

    invoke-direct {v0, p0, p1, p2, p3}, Ljoa/zipper/editor/text/AlteredCharSequence;-><init>(Ljava/lang/CharSequence;[CII)V

    return-object v0
.end method


# virtual methods
.method public charAt(I)C
    .registers 4

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->a:I

    if-lt p1, v0, :cond_e

    iget v1, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->b:I

    if-ge p1, v1, :cond_e

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->c:[C

    sub-int/2addr p1, v0

    aget-char p1, v1, p1

    return p1

    .line 3
    :cond_e
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->d:Ljava/lang/CharSequence;

    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    return p1
.end method

.method public getChars(II[CI)V
    .registers 7

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->d:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->a:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->b:I

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-le p1, p2, :cond_1d

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->c:[C

    iget v1, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->a:I

    sub-int v1, p1, v1

    sub-int/2addr p2, p1

    invoke-static {v0, v1, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1d
    return-void
.end method

.method public length()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->d:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->d:Ljava/lang/CharSequence;

    invoke-interface {v0, p1, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p2

    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->c:[C

    iget v1, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->a:I

    sub-int/2addr v1, p1

    iget v2, p0, Ljoa/zipper/editor/text/AlteredCharSequence;->b:I

    sub-int/2addr v2, p1

    invoke-static {p2, v0, v1, v2}, Ljoa/zipper/editor/text/AlteredCharSequence;->make(Ljava/lang/CharSequence;[CII)Ljoa/zipper/editor/text/AlteredCharSequence;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/AlteredCharSequence;->length()I

    move-result v0

    .line 2
    new-array v1, v0, [C

    const/4 v2, 0x0

    .line 3
    invoke-virtual {p0, v2, v0, v1, v2}, Ljoa/zipper/editor/text/AlteredCharSequence;->getChars(II[CI)V

    .line 4
    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
