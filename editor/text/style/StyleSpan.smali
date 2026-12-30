.class public Ljoa/zipper/editor/text/style/StyleSpan;
.super Ljoa/zipper/editor/text/style/MetricAffectingSpan;
.source "SourceFile"

# interfaces
.implements Landroid/text/ParcelableSpan;


# instance fields
.field private final a:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/style/StyleSpan;->a:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;-><init>()V

    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/text/style/StyleSpan;->a:I

    return-void
.end method

.method private static a(Landroid/graphics/Paint;I)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v1, 0x0

    goto :goto_c

    .line 2
    :cond_8
    invoke-virtual {v0}, Landroid/graphics/Typeface;->getStyle()I

    move-result v1

    :goto_c
    or-int/2addr p1, v1

    if-nez v0, :cond_14

    .line 3
    invoke-static {p1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_18

    .line 4
    :cond_14
    invoke-static {v0, p1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    .line 5
    :goto_18
    invoke-virtual {v0}, Landroid/graphics/Typeface;->getStyle()I

    move-result v1

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr p1, v1

    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_27

    const/4 v1, 0x1

    .line 6
    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    :cond_27
    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_30

    const/high16 p1, -0x41800000    # -0.25f

    .line 7
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSkewX(F)V

    .line 8
    :cond_30
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getSpanTypeId()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/StyleSpan;->getSpanTypeIdInternal()I

    move-result v0

    return v0
.end method

.method public getSpanTypeIdInternal()I
    .registers 2

    const/4 v0, 0x7

    return v0
.end method

.method public getStyle()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/StyleSpan;->a:I

    return v0
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/StyleSpan;->a:I

    invoke-static {p1, v0}, Ljoa/zipper/editor/text/style/StyleSpan;->a(Landroid/graphics/Paint;I)V

    return-void
.end method

.method public updateMeasureState(Landroid/text/TextPaint;)V
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/StyleSpan;->a:I

    invoke-static {p1, v0}, Ljoa/zipper/editor/text/style/StyleSpan;->a(Landroid/graphics/Paint;I)V

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/style/StyleSpan;->writeToParcelInternal(Landroid/os/Parcel;I)V

    return-void
.end method

.method public writeToParcelInternal(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    iget p2, p0, Ljoa/zipper/editor/text/style/StyleSpan;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
