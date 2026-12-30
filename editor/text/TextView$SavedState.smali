.class public Ljoa/zipper/editor/text/TextView$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SavedState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ljoa/zipper/editor/text/TextView$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field a:I

.field b:I

.field c:Ljava/lang/CharSequence;

.field d:Z

.field e:Ljava/lang/CharSequence;

.field f:Ljoa/zipper/editor/text/UndoBuffer;

.field g:Ljoa/zipper/editor/text/UndoBuffer;

.field h:Z

.field i:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/TextView$SavedState$1;

    invoke-direct {v0}, Ljoa/zipper/editor/text/TextView$SavedState$1;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/TextView$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 6

    .line 2
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->a:I

    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->b:I

    .line 5
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->d:Z

    .line 6
    :try_start_1c
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    sget-object v3, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->b:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    invoke-static {v0, v3}, Ljoa/zipper/editor/text/util/StateCacheModule;->openInFile(Landroid/content/Context;Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;)Ljava/io/ObjectInputStream;

    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Ljoa/zipper/editor/text/TextView$SavedState;->c:Ljava/lang/CharSequence;

    .line 8
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->close()V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_2f} :catch_30

    goto :goto_34

    :catch_30
    move-exception v0

    .line 9
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 10
    :goto_34
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_44

    .line 11
    sget-object v0, Ljoa/zipper/editor/text/TextUtils;->b:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->e:Ljava/lang/CharSequence;

    .line 12
    :cond_44
    :try_start_44
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    sget-object v3, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->c:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    invoke-static {v0, v3}, Ljoa/zipper/editor/text/util/StateCacheModule;->openInFile(Landroid/content/Context;Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;)Ljava/io/ObjectInputStream;

    move-result-object v0

    .line 13
    invoke-static {v0}, Ljoa/zipper/editor/text/UndoBuffer;->createUndoBuffer(Ljava/io/ObjectInputStream;)Ljoa/zipper/editor/text/UndoBuffer;

    move-result-object v3

    iput-object v3, p0, Ljoa/zipper/editor/text/TextView$SavedState;->f:Ljoa/zipper/editor/text/UndoBuffer;

    .line 14
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->close()V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_55} :catch_56

    goto :goto_5a

    :catch_56
    move-exception v0

    .line 15
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 16
    :goto_5a
    :try_start_5a
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    sget-object v3, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->d:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    invoke-static {v0, v3}, Ljoa/zipper/editor/text/util/StateCacheModule;->openInFile(Landroid/content/Context;Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;)Ljava/io/ObjectInputStream;

    move-result-object v0

    .line 17
    invoke-static {v0}, Ljoa/zipper/editor/text/UndoBuffer;->createUndoBuffer(Ljava/io/ObjectInputStream;)Ljoa/zipper/editor/text/UndoBuffer;

    move-result-object v3

    iput-object v3, p0, Ljoa/zipper/editor/text/TextView$SavedState;->g:Ljoa/zipper/editor/text/UndoBuffer;

    .line 18
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->close()V
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_6b} :catch_6c

    goto :goto_70

    :catch_6c
    move-exception v0

    .line 19
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 20
    :goto_70
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_77

    goto :goto_78

    :cond_77
    const/4 v1, 0x0

    :goto_78
    iput-boolean v1, p0, Ljoa/zipper/editor/text/TextView$SavedState;->h:Z

    .line 21
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/text/TextView$SavedState;->i:F

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Ljoa/zipper/editor/text/TextView$1;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TextView.SavedState{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljoa/zipper/editor/text/TextView$SavedState;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " end="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljoa/zipper/editor/text/TextView$SavedState;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$SavedState;->c:Ljava/lang/CharSequence;

    if-eqz v1, :cond_47

    .line 4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " text="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->c:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5
    :cond_47
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->a:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3
    iget v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->b:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->d:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 5
    :try_start_12
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    sget-object v1, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->b:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    invoke-static {v0, v1}, Ljoa/zipper/editor/text/util/StateCacheModule;->openOutFile(Landroid/content/Context;Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;)Ljava/io/ObjectOutputStream;

    move-result-object v0

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$SavedState;->c:Ljava/lang/CharSequence;

    if-eqz v1, :cond_27

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$SavedState;->c:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 8
    :cond_27
    invoke-virtual {v0}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_2a} :catch_2b

    goto :goto_2f

    :catch_2b
    move-exception v0

    .line 9
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 10
    :goto_2f
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->e:Ljava/lang/CharSequence;

    if-nez v0, :cond_38

    const/4 p2, 0x0

    .line 11
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_41

    :cond_38
    const/4 v0, 0x1

    .line 12
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->e:Ljava/lang/CharSequence;

    invoke-static {v0, p1, p2}, Ljoa/zipper/editor/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    .line 14
    :goto_41
    :try_start_41
    sget-object p2, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    sget-object v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->c:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    invoke-static {p2, v0}, Ljoa/zipper/editor/text/util/StateCacheModule;->openOutFile(Landroid/content/Context;Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;)Ljava/io/ObjectOutputStream;

    move-result-object p2

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->f:Ljoa/zipper/editor/text/UndoBuffer;

    if-eqz v0, :cond_52

    .line 16
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->f:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {v0, p2}, Ljoa/zipper/editor/text/UndoBuffer;->writeToObject(Ljava/io/ObjectOutputStream;)V

    .line 17
    :cond_52
    invoke-virtual {p2}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_55} :catch_56

    goto :goto_5a

    :catch_56
    move-exception p2

    .line 18
    invoke-static {p2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 19
    :goto_5a
    :try_start_5a
    sget-object p2, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    sget-object v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->d:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    invoke-static {p2, v0}, Ljoa/zipper/editor/text/util/StateCacheModule;->openOutFile(Landroid/content/Context;Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;)Ljava/io/ObjectOutputStream;

    move-result-object p2

    .line 20
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->g:Ljoa/zipper/editor/text/UndoBuffer;

    if-eqz v0, :cond_6b

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SavedState;->g:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {v0, p2}, Ljoa/zipper/editor/text/UndoBuffer;->writeToObject(Ljava/io/ObjectOutputStream;)V

    .line 22
    :cond_6b
    invoke-virtual {p2}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_6e
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_6e} :catch_6f

    goto :goto_73

    :catch_6f
    move-exception p2

    .line 23
    invoke-static {p2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 24
    :goto_73
    iget-boolean p2, p0, Ljoa/zipper/editor/text/TextView$SavedState;->h:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 25
    iget p2, p0, Ljoa/zipper/editor/text/TextView$SavedState;->i:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method
