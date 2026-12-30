.class public Ljoa/zipper/editor/q/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljoa/zipper/editor/q/b;",
        ">;"
    }
.end annotation


# instance fields
.field public a:I
    .annotation runtime Lb/a/c/x/c;
        value = "id"
    .end annotation
.end field

.field public b:Ljava/lang/String;
    .annotation runtime Lb/a/c/x/c;
        value = "keyStr"
    .end annotation
.end field

.field public c:Z
    .annotation runtime Lb/a/c/x/c;
        value = "mIsChecked"
    .end annotation
.end field

.field public d:Ljava/lang/String;
    .annotation runtime Lb/a/c/x/c;
        value = "name"
    .end annotation
.end field

.field public transient e:Z

.field public transient f:I

.field public transient g:I

.field public transient h:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ZIIILjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/q/b;->e:Z

    .line 3
    iput p2, p0, Ljoa/zipper/editor/q/b;->a:I

    .line 4
    iput p3, p0, Ljoa/zipper/editor/q/b;->f:I

    .line 5
    iput p4, p0, Ljoa/zipper/editor/q/b;->g:I

    .line 6
    iput-object p5, p0, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    .line 7
    iput-object p6, p0, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    const/4 p1, 0x0

    .line 8
    iput-boolean p1, p0, Ljoa/zipper/editor/q/b;->h:Z

    const/4 p1, 0x1

    .line 9
    iput-boolean p1, p0, Ljoa/zipper/editor/q/b;->c:Z

    return-void
.end method


# virtual methods
.method public a(Ljoa/zipper/editor/q/b;Ljoa/zipper/editor/q/b;)I
    .registers 3

    .line 1
    iget p1, p1, Ljoa/zipper/editor/q/b;->a:I

    iget p2, p2, Ljoa/zipper/editor/q/b;->a:I

    if-le p1, p2, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    if-ge p1, p2, :cond_c

    const/4 p1, -0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Ljoa/zipper/editor/q/b;

    check-cast p2, Ljoa/zipper/editor/q/b;

    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/q/b;->a(Ljoa/zipper/editor/q/b;Ljoa/zipper/editor/q/b;)I

    move-result p1

    return p1
.end method
