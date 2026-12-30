.class Ljoa/zipper/editor/Main$e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->i()[Ljava/io/File;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljoa/zipper/editor/Main$l;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljoa/zipper/editor/Main$l;Ljoa/zipper/editor/Main$l;)I
    .registers 6

    .line 1
    iget-wide v0, p2, Ljoa/zipper/editor/Main$l;->b:J

    iget-wide p1, p1, Ljoa/zipper/editor/Main$l;->b:J

    cmp-long v2, v0, p1

    if-gez v2, :cond_a

    const/4 p1, -0x1

    return p1

    :cond_a
    cmp-long v2, v0, p1

    if-lez v2, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Ljoa/zipper/editor/Main$l;

    check-cast p2, Ljoa/zipper/editor/Main$l;

    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/Main$e0;->a(Ljoa/zipper/editor/Main$l;Ljoa/zipper/editor/Main$l;)I

    move-result p1

    return p1
.end method
