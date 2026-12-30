.class public Ljoa/zipper/editor/text/style/BulletSpan;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/LeadingMarginSpan;
.implements Landroid/text/ParcelableSpan;


# instance fields
.field private final a:I

.field private final b:Z

.field private final c:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 2
    iput v0, p0, Ljoa/zipper/editor/text/style/BulletSpan;->a:I

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Ljoa/zipper/editor/text/style/BulletSpan;->b:Z

    .line 4
    iput v0, p0, Ljoa/zipper/editor/text/style/BulletSpan;->c:I

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput p1, p0, Ljoa/zipper/editor/text/style/BulletSpan;->a:I

    const/4 p1, 0x0

    .line 7
    iput-boolean p1, p0, Ljoa/zipper/editor/text/style/BulletSpan;->b:Z

    .line 8
    iput p1, p0, Ljoa/zipper/editor/text/style/BulletSpan;->c:I

    return-void
.end method

.method public constructor <init>(II)V
    .registers 3

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p1, p0, Ljoa/zipper/editor/text/style/BulletSpan;->a:I

    const/4 p1, 0x1

    .line 11
    iput-boolean p1, p0, Ljoa/zipper/editor/text/style/BulletSpan;->b:Z

    .line 12
    iput p2, p0, Ljoa/zipper/editor/text/style/BulletSpan;->c:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ljoa/zipper/editor/text/style/BulletSpan;->a:I

    .line 15
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    iput-boolean v0, p0, Ljoa/zipper/editor/text/style/BulletSpan;->b:Z

    .line 16
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/text/style/BulletSpan;->c:I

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

    .line 1
    check-cast p8, Landroid/text/Spanned;

    invoke-interface {p8, p0}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result p6

    if-ne p6, p9, :cond_37

    .line 2
    invoke-virtual {p2}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object p6

    const/4 p8, 0x0

    .line 3
    iget-boolean p9, p0, Ljoa/zipper/editor/text/style/BulletSpan;->b:Z

    if-eqz p9, :cond_1a

    .line 4
    invoke-virtual {p2}, Landroid/graphics/Paint;->getColor()I

    move-result p8

    .line 5
    iget p9, p0, Ljoa/zipper/editor/text/style/BulletSpan;->c:I

    invoke-virtual {p2, p9}, Landroid/graphics/Paint;->setColor(I)V

    .line 6
    :cond_1a
    sget-object p9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-int/lit8 p4, p4, 0x3

    add-int/2addr p3, p4

    int-to-float p3, p3

    add-int/2addr p5, p7

    int-to-float p4, p5

    const/high16 p5, 0x40000000    # 2.0f

    div-float/2addr p4, p5

    const/high16 p5, 0x40400000    # 3.0f

    .line 7
    invoke-virtual {p1, p3, p4, p5, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 8
    iget-boolean p1, p0, Ljoa/zipper/editor/text/style/BulletSpan;->b:Z

    if-eqz p1, :cond_34

    .line 9
    invoke-virtual {p2, p8}, Landroid/graphics/Paint;->setColor(I)V

    .line 10
    :cond_34
    invoke-virtual {p2, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_37
    return-void
.end method

.method public getLeadingMargin(Z)I
    .registers 2

    .line 1
    iget p1, p0, Ljoa/zipper/editor/text/style/BulletSpan;->a:I

    add-int/lit8 p1, p1, 0x6

    return p1
.end method

.method public getSpanTypeId()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/BulletSpan;->getSpanTypeIdInternal()I

    move-result v0

    return v0
.end method

.method public getSpanTypeIdInternal()I
    .registers 2

    const/16 v0, 0x8

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/style/BulletSpan;->writeToParcelInternal(Landroid/os/Parcel;I)V

    return-void
.end method

.method public writeToParcelInternal(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    iget p2, p0, Ljoa/zipper/editor/text/style/BulletSpan;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2
    iget-boolean p2, p0, Ljoa/zipper/editor/text/style/BulletSpan;->b:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3
    iget p2, p0, Ljoa/zipper/editor/text/style/BulletSpan;->c:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
