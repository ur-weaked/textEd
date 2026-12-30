.class Ljoa/zipper/editor/text/TextView$CharWrapper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/CharSequence;
.implements Landroid/text/GetChars;
.implements Landroid/text/GraphicsOperations;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CharWrapper"
.end annotation


# instance fields
.field private a:[C

.field private b:I

.field private c:I


# direct methods
.method public constructor <init>([CII)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    .line 3
    iput p2, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    .line 4
    iput p3, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->c:I

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/text/TextView$CharWrapper;[C)[C
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    return-object p1
.end method


# virtual methods
.method a([CII)V
    .registers 4

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    .line 3
    iput p2, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    .line 4
    iput p3, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->c:I

    return-void
.end method

.method public charAt(I)C
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    iget v1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    add-int/2addr p1, v1

    aget-char p1, v0, p1

    return p1
.end method

.method public drawText(Landroid/graphics/BaseCanvas;IIFFLandroid/graphics/Paint;)V
    .registers 15

    .line 2
    instance-of v0, p1, Landroid/graphics/Canvas;

    if-eqz v0, :cond_10

    .line 3
    move-object v2, p1

    check-cast v2, Landroid/graphics/Canvas;

    move-object v1, p0

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-virtual/range {v1 .. v7}, Ljoa/zipper/editor/text/TextView$CharWrapper;->drawText(Landroid/graphics/Canvas;IIFFLandroid/graphics/Paint;)V

    :cond_10
    return-void
.end method

.method public drawText(Landroid/graphics/Canvas;IIFFLandroid/graphics/Paint;)V
    .registers 14

    .line 1
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    iget v0, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    add-int v2, p2, v0

    sub-int v3, p3, p2

    move-object v0, p1

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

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

    invoke-virtual/range {v2 .. v11}, Ljoa/zipper/editor/text/TextView$CharWrapper;->drawTextRun(Landroid/graphics/Canvas;IIIIFFZLandroid/graphics/Paint;)V

    :cond_1a
    return-void
.end method

.method public drawTextRun(Landroid/graphics/Canvas;IIIIFFZLandroid/graphics/Paint;)V
    .registers 10

    return-void
.end method

.method public getChars(II[CI)V
    .registers 7

    if-ltz p1, :cond_14

    if-ltz p2, :cond_14

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->c:I

    if-gt p1, v0, :cond_14

    if-gt p2, v0, :cond_14

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    iget v1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    add-int/2addr v1, p1

    sub-int/2addr p2, p1

    invoke-static {v0, v1, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 3
    :cond_14
    new-instance p3, Ljava/lang/IndexOutOfBoundsException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public getTextRunAdvances(IIIIZ[FILandroid/graphics/Paint;)F
    .registers 9

    const/4 p1, 0x0

    return p1
.end method

.method public getTextRunCursor(IIIIILandroid/graphics/Paint;)I
    .registers 14

    sub-int v3, p2, p1

    .line 1
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    iget p2, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    add-int v2, p1, p2

    add-int v5, p4, p2

    move-object v0, p6

    move v4, p3

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Paint;->getTextRunCursor([CIIIII)I

    move-result p1

    return p1
.end method

.method public getTextWidths(II[FLandroid/graphics/Paint;)I
    .registers 7

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    iget v1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    add-int/2addr v1, p1

    sub-int/2addr p2, p1

    invoke-virtual {p4, v0, v1, p2, p3}, Landroid/graphics/Paint;->getTextWidths([CII[F)I

    move-result p1

    return p1
.end method

.method public length()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->c:I

    return v0
.end method

.method public measureText(IILandroid/graphics/Paint;)F
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    iget v1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    add-int/2addr v1, p1

    sub-int/2addr p2, p1

    invoke-virtual {p3, v0, v1, p2}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    return p1
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 6

    if-ltz p1, :cond_16

    if-ltz p2, :cond_16

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->c:I

    if-gt p1, v0, :cond_16

    if-gt p2, v0, :cond_16

    .line 2
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    iget v2, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    add-int/2addr v2, p1

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, p2}, Ljava/lang/String;-><init>([CII)V

    return-object v0

    .line 3
    :cond_16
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

.method public toString()Ljava/lang/String;
    .registers 5

    .line 1
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->a:[C

    iget v2, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->b:I

    iget v3, p0, Ljoa/zipper/editor/text/TextView$CharWrapper;->c:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method
