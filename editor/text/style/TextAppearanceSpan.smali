.class public Ljoa/zipper/editor/text/style/TextAppearanceSpan;
.super Ljoa/zipper/editor/text/style/MetricAffectingSpan;
.source "SourceFile"

# interfaces
.implements Landroid/text/ParcelableSpan;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:I

.field private final c:I

.field private final d:Landroid/content/res/ColorStateList;

.field private final e:Landroid/content/res/ColorStateList;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    const/4 v0, -0x1

    .line 1
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/style/TextAppearanceSpan;-><init>(Landroid/content/Context;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .registers 9

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;-><init>()V

    .line 3
    sget-object v0, Landroid/R$styleable;->TextAppearance:[I

    .line 4
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 v0, 0x3

    .line 5
    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, 0x6

    .line 6
    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    iput-object v2, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->e:Landroid/content/res/ColorStateList;

    const/4 v2, 0x0

    const/4 v3, -0x1

    .line 7
    invoke-virtual {p2, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->c:I

    const/4 v3, 0x2

    .line 8
    invoke-virtual {p2, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    iput v4, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->b:I

    const/4 v4, 0x1

    .line 9
    invoke-virtual {p2, v4, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    if-eq v2, v4, :cond_3d

    if-eq v2, v3, :cond_38

    if-eq v2, v0, :cond_33

    const/4 v0, 0x0

    .line 10
    iput-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    goto :goto_41

    :cond_33
    const-string v0, "monospace"

    .line 11
    iput-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    goto :goto_41

    :cond_38
    const-string v0, "serif"

    .line 12
    iput-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    goto :goto_41

    :cond_3d
    const-string v0, "sans"

    .line 13
    iput-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    .line 14
    :goto_41
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    if-ltz p3, :cond_56

    const p2, 0x1030005

    .line 15
    sget-object v0, Landroid/R$styleable;->Theme:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 16
    invoke-virtual {p1, p3}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    .line 17
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 18
    :cond_56
    iput-object v1, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 25
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;-><init>()V

    .line 26
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    .line 27
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->b:I

    .line 28
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->c:I

    .line 29
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_27

    .line 30
    sget-object v0, Landroid/content/res/ColorStateList;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/res/ColorStateList;

    iput-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    goto :goto_29

    .line 31
    :cond_27
    iput-object v1, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    .line 32
    :goto_29
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_3a

    .line 33
    sget-object v0, Landroid/content/res/ColorStateList;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/res/ColorStateList;

    iput-object p1, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->e:Landroid/content/res/ColorStateList;

    goto :goto_3c

    .line 34
    :cond_3a
    iput-object v1, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->e:Landroid/content/res/ColorStateList;

    :goto_3c
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILandroid/content/res/ColorStateList;Landroid/content/res/ColorStateList;)V
    .registers 6

    .line 19
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;-><init>()V

    .line 20
    iput-object p1, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    .line 21
    iput p2, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->b:I

    .line 22
    iput p3, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->c:I

    .line 23
    iput-object p4, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    .line 24
    iput-object p5, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->e:Landroid/content/res/ColorStateList;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getFamily()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getLinkTextColor()Landroid/content/res/ColorStateList;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->e:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getSpanTypeId()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->getSpanTypeIdInternal()I

    move-result v0

    return v0
.end method

.method public getSpanTypeIdInternal()I
    .registers 2

    const/16 v0, 0x11

    return v0
.end method

.method public getTextColor()Landroid/content/res/ColorStateList;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTextSize()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->c:I

    return v0
.end method

.method public getTextStyle()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->b:I

    return v0
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 5

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->updateMeasureState(Landroid/text/TextPaint;)V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 3
    iget-object v2, p1, Landroid/text/TextPaint;->drawableState:[I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 4
    :cond_11
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->e:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_1f

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    iget-object v2, p1, Landroid/text/TextPaint;->drawableState:[I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    iput v0, p1, Landroid/text/TextPaint;->linkColor:I

    :cond_1f
    return-void
.end method

.method public updateMeasureState(Landroid/text/TextPaint;)V
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    if-nez v0, :cond_8

    iget v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->b:I

    if-eqz v0, :cond_45

    .line 2
    :cond_8
    invoke-virtual {p1}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 3
    invoke-virtual {v0}, Landroid/graphics/Typeface;->getStyle()I

    move-result v1

    .line 4
    :cond_13
    iget v2, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->b:I

    or-int/2addr v1, v2

    .line 5
    iget-object v2, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    if-eqz v2, :cond_1f

    .line 6
    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_2a

    :cond_1f
    if-nez v0, :cond_26

    .line 7
    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_2a

    .line 8
    :cond_26
    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    .line 9
    :goto_2a
    invoke-virtual {v0}, Landroid/graphics/Typeface;->getStyle()I

    move-result v2

    xor-int/lit8 v2, v2, -0x1

    and-int/2addr v1, v2

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_39

    const/4 v2, 0x1

    .line 10
    invoke-virtual {p1, v2}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    :cond_39
    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_42

    const/high16 v1, -0x41800000    # -0.25f

    .line 11
    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTextSkewX(F)V

    .line 12
    :cond_42
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 13
    :cond_45
    iget v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->c:I

    if-lez v0, :cond_4d

    int-to-float v0, v0

    .line 14
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    :cond_4d
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->writeToParcelInternal(Landroid/os/Parcel;I)V

    return-void
.end method

.method public writeToParcelInternal(Landroid/os/Parcel;I)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->b:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->c:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1e

    .line 5
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->d:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, p1, p2}, Landroid/content/res/ColorStateList;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_21

    .line 7
    :cond_1e
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 8
    :goto_21
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->e:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_2e

    .line 9
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/text/style/TextAppearanceSpan;->e:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, p1, p2}, Landroid/content/res/ColorStateList;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_31

    .line 11
    :cond_2e
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_31
    return-void
.end method
