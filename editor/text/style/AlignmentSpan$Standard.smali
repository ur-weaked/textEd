.class public Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/AlignmentSpan;
.implements Landroid/text/ParcelableSpan;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/style/AlignmentSpan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Standard"
.end annotation


# instance fields
.field private final a:Ljoa/zipper/editor/text/Layout$Alignment;


# direct methods
.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljoa/zipper/editor/text/Layout$Alignment;->valueOf(Ljava/lang/String;)Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    return-void
.end method

.method public constructor <init>(Ljoa/zipper/editor/text/Layout$Alignment;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getAlignment()Ljoa/zipper/editor/text/Layout$Alignment;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    return-object v0
.end method

.method public getSpanTypeId()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;->getSpanTypeIdInternal()I

    move-result v0

    return v0
.end method

.method public getSpanTypeIdInternal()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;->writeToParcelInternal(Landroid/os/Parcel;I)V

    return-void
.end method

.method public writeToParcelInternal(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    invoke-virtual {p2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
