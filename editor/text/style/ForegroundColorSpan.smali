.class public Ljoa/zipper/editor/text/style/ForegroundColorSpan;
.super Landroid/text/style/CharacterStyle;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/UpdateAppearance;
.implements Landroid/text/ParcelableSpan;


# static fields
.field private static d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/text/style/ForegroundColorSpan;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:I

.field private b:I

.field private c:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->d:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->a:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 3
    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V

    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->a:I

    return-void
.end method

.method public static obtain(III)Ljoa/zipper/editor/text/style/ForegroundColorSpan;
    .registers 5

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_e

    .line 2
    new-instance p1, Ljoa/zipper/editor/text/style/ForegroundColorSpan;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/text/style/ForegroundColorSpan;-><init>(I)V

    return-object p1

    .line 3
    :cond_e
    sget-object v0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->d:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;

    .line 4
    sget-object v1, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 5
    iput p0, v0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->a:I

    .line 6
    iput p1, v0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->b:I

    .line 7
    iput p2, v0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->c:I

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getForegroundColor()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->a:I

    return v0
.end method

.method public getSpanTypeId()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->getSpanTypeIdInternal()I

    move-result v0

    return v0
.end method

.method public getSpanTypeIdInternal()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public isLapped(II)Z
    .registers 4

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->b:I

    if-ge v0, p2, :cond_a

    iget p2, p0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->c:I

    if-ge p1, p2, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    return p1
.end method

.method public recycle()V
    .registers 2

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->a:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->writeToParcelInternal(Landroid/os/Parcel;I)V

    return-void
.end method

.method public writeToParcelInternal(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    iget p2, p0, Ljoa/zipper/editor/text/style/ForegroundColorSpan;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
