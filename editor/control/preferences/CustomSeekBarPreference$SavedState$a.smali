.class final Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState$a;->createFromParcel(Landroid/os/Parcel;)Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;
    .registers 3

    .line 2
    new-instance v0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;

    invoke-direct {v0, p1}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState$a;->newArray(I)[Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;
    .registers 2

    .line 2
    new-array p1, p1, [Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;

    return-object p1
.end method
