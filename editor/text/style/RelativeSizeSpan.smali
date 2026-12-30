.class public Ljoa/zipper/editor/text/style/RelativeSizeSpan;
.super Ljoa/zipper/editor/text/style/MetricAffectingSpan;
.source "SourceFile"

# interfaces
.implements Landroid/text/ParcelableSpan;


# instance fields
.field private final a:F


# direct methods
.method public constructor <init>(F)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/style/RelativeSizeSpan;->a:F

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;-><init>()V

    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/text/style/RelativeSizeSpan;->a:F

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getSizeChange()F
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/RelativeSizeSpan;->a:F

    return v0
.end method

.method public getSpanTypeId()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/RelativeSizeSpan;->getSpanTypeIdInternal()I

    move-result v0

    return v0
.end method

.method public getSpanTypeIdInternal()I
    .registers 2

    const/4 v0, 0x3

    return v0
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    iget v1, p0, Ljoa/zipper/editor/text/style/RelativeSizeSpan;->a:F

    mul-float v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    return-void
.end method

.method public updateMeasureState(Landroid/text/TextPaint;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    iget v1, p0, Ljoa/zipper/editor/text/style/RelativeSizeSpan;->a:F

    mul-float v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/style/RelativeSizeSpan;->writeToParcelInternal(Landroid/os/Parcel;I)V

    return-void
.end method

.method public writeToParcelInternal(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    iget p2, p0, Ljoa/zipper/editor/text/style/RelativeSizeSpan;->a:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method
