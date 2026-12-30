.class public final enum Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/util/StateCacheModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CacheFile"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

.field public static final enum c:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

.field public static final enum d:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

.field private static final synthetic e:[Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    const/4 v1, 0x0

    const-string v2, "TextCache"

    const-string v3, "text_cache"

    invoke-direct {v0, v2, v1, v3}, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->b:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    new-instance v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    const/4 v2, 0x1

    const-string v3, "UndoBuffer"

    const-string v4, "undo_buffer_cache"

    invoke-direct {v0, v3, v2, v4}, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->c:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    new-instance v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    const/4 v3, 0x2

    const-string v4, "RedoBuffer"

    const-string v5, "redo_buffer_cache"

    invoke-direct {v0, v4, v3, v5}, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->d:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    const/4 v4, 0x3

    new-array v4, v4, [Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    .line 2
    sget-object v5, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->b:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    aput-object v5, v4, v1

    sget-object v1, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->c:Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    aput-object v1, v4, v2

    aput-object v0, v4, v3

    sput-object v4, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->e:[Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    iput-object p3, p0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->a:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    return-object p0
.end method

.method public static values()[Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->e:[Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    invoke-virtual {v0}, [Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;

    return-object v0
.end method


# virtual methods
.method public getText()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/util/StateCacheModule$CacheFile;->a:Ljava/lang/String;

    return-object v0
.end method
