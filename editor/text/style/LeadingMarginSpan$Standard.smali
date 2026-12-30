.class public Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/LeadingMarginSpan;
.implements Landroid/text/ParcelableSpan;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/style/LeadingMarginSpan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Standard"
.end annotation


# instance fields
.field private final a:I

.field private final b:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 4
    invoke-direct {p0, p1, p1}, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->a:I

    .line 3
    iput p2, p0, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->b:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->a:I

    .line 7
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->b:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public drawLeadingMargin(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLjoa/zipper/editor/text/Layout;)V
    .registers 13

    return-void
.end method

.method public getLeadingMargin(Z)I
    .registers 2

    if-eqz p1, :cond_5

    .line 1
    iget p1, p0, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->a:I

    goto :goto_7

    :cond_5
    iget p1, p0, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->b:I

    :goto_7
    return p1
.end method

.method public getSpanTypeId()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->getSpanTypeIdInternal()I

    move-result v0

    return v0
.end method

.method public getSpanTypeIdInternal()I
    .registers 2

    const/16 v0, 0xa

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->writeToParcelInternal(Landroid/os/Parcel;I)V

    return-void
.end method

.method public writeToParcelInternal(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    iget p2, p0, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2
    iget p2, p0, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;->b:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
