.class Ljoa/zipper/editor/Main$t0$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$t0;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljoa/zipper/editor/l$b;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$t0;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljoa/zipper/editor/l$b;Ljoa/zipper/editor/l$b;)I
    .registers 3

    .line 1
    iget p1, p1, Ljoa/zipper/editor/l$b;->a:I

    iget p2, p2, Ljoa/zipper/editor/l$b;->a:I

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Ljoa/zipper/editor/l$b;

    check-cast p2, Ljoa/zipper/editor/l$b;

    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/Main$t0$a;->a(Ljoa/zipper/editor/l$b;Ljoa/zipper/editor/l$b;)I

    move-result p1

    return p1
.end method
