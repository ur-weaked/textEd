.class public Ljoa/zipper/editor/text/UndoBuffer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/UndoBuffer$TextChange;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ljoa/zipper/editor/text/UndoBuffer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/text/UndoBuffer$TextChange;",
            ">;"
        }
    .end annotation
.end field

.field private b:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/UndoBuffer$1;

    invoke-direct {v0}, Ljoa/zipper/editor/text/UndoBuffer$1;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/UndoBuffer;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    .line 16
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    .line 17
    iput v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 6

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/text/UndoBuffer;-><init>()V

    .line 3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 4
    :goto_7
    invoke-virtual {p1}, Landroid/os/Parcel;->dataAvail()I

    move-result v1

    if-lez v1, :cond_4d

    add-int/lit8 v1, v0, -0x1

    if-lez v0, :cond_4d

    .line 5
    new-instance v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    invoke-direct {v0}, Ljoa/zipper/editor/text/UndoBuffer$TextChange;-><init>()V

    .line 6
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    .line 7
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    .line 8
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    const-string v3, ""

    if-nez v2, :cond_2e

    .line 9
    iput-object v3, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    .line 10
    :cond_2e
    iget-object v2, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    if-nez v2, :cond_34

    .line 11
    iput-object v3, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    .line 12
    :cond_34
    iget-object v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 13
    iget v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    iget-object v3, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    iget-object v0, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/2addr v3, v0

    add-int/2addr v2, v3

    iput v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    move v0, v1

    goto :goto_7

    :cond_4d
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Ljoa/zipper/editor/text/UndoBuffer$1;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/UndoBuffer;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public static createUndoBuffer(Ljava/io/ObjectInputStream;)Ljoa/zipper/editor/text/UndoBuffer;
    .registers 6

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/UndoBuffer;

    invoke-direct {v0}, Ljoa/zipper/editor/text/UndoBuffer;-><init>()V

    .line 2
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v1

    .line 3
    :goto_9
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->available()I

    move-result v2

    if-lez v2, :cond_53

    add-int/lit8 v2, v1, -0x1

    if-lez v1, :cond_53

    .line 4
    new-instance v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    invoke-direct {v1}, Ljoa/zipper/editor/text/UndoBuffer$TextChange;-><init>()V

    .line 5
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v3

    iput v3, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    .line 6
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    iput-object v3, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    .line 7
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    iput-object v3, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    const-string v4, ""

    if-nez v3, :cond_34

    .line 8
    iput-object v4, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    .line 9
    :cond_34
    iget-object v3, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    if-nez v3, :cond_3a

    .line 10
    iput-object v4, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    .line 11
    :cond_3a
    iget-object v3, v0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 12
    iget v3, v0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    iget-object v4, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    iget-object v1, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    add-int/2addr v4, v1

    add-int/2addr v3, v4

    iput v3, v0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    move v1, v2

    goto :goto_9

    :cond_53
    return-object v0
.end method


# virtual methods
.method public canUndo()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public pop()Ljoa/zipper/editor/text/UndoBuffer$TextChange;
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2a

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 4
    iget-object v0, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iget-object v2, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v0, v2

    .line 5
    iget v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    sub-int/2addr v2, v0

    iput v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    return-object v1

    :cond_2a
    const/4 v0, 0x0

    return-object v0
.end method

.method public push(Ljoa/zipper/editor/text/UndoBuffer$TextChange;)V
    .registers 5

    .line 1
    iget-object v0, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    const-string v1, ""

    if-nez v0, :cond_8

    .line 2
    iput-object v1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    .line 3
    :cond_8
    iget-object v0, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    if-nez v0, :cond_e

    .line 4
    iput-object v1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    .line 5
    :cond_e
    iget-object v0, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iget-object v1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    add-int/2addr v0, v1

    const/high16 v1, 0x80000

    if-ge v0, v1, :cond_34

    .line 6
    iget v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    add-int/2addr v2, v0

    iput v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    :cond_29
    iget p1, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    if-le p1, v1, :cond_37

    .line 9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/UndoBuffer;->removeLast()Z

    move-result p1

    if-nez p1, :cond_29

    goto :goto_37

    .line 10
    :cond_34
    invoke-virtual {p0}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    :cond_37
    :goto_37
    return-void
.end method

.method public removeAll()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v0}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    return-void
.end method

.method public removeLast()Z
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_2a

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 4
    iget v1, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    iget-object v2, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    iget-object v0, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/2addr v2, v0

    sub-int/2addr v1, v2

    iput v1, p0, Ljoa/zipper/editor/text/UndoBuffer;->b:I

    const/4 v0, 0x1

    return v0

    :cond_2a
    return v1
.end method

.method public writeToObject(Ljava/io/ObjectOutputStream;)V
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    .line 3
    iget v2, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 4
    iget-object v2, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 5
    iget-object v1, v1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    goto :goto_f

    :cond_33
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2
    iget-object p2, p0, Ljoa/zipper/editor/text/UndoBuffer;->a:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    .line 3
    iget v1, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4
    iget-object v1, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 5
    iget-object v0, v0, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_f

    :cond_33
    return-void
.end method
