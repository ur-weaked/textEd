.class public Ljoa/zipper/editor/q/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static b:Ljoa/zipper/editor/q/g;


# instance fields
.field a:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljoa/zipper/editor/q/g;

    invoke-direct {v0}, Ljoa/zipper/editor/q/g;-><init>()V

    sput-object v0, Ljoa/zipper/editor/q/g;->b:Ljoa/zipper/editor/q/g;

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/q/g;->a:Z

    .line 3
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object v0

    iget-boolean v1, p0, Ljoa/zipper/editor/q/g;->a:Z

    const-string v2, "USE_SHORT_CUT"

    invoke-virtual {v0, v2, v1}, Lj/b/a/c/a;->a(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ljoa/zipper/editor/q/g;->a:Z

    return-void
.end method


# virtual methods
.method public a(Z)V
    .registers 4

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/q/g;->a:Z

    .line 3
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object p1

    iget-boolean v0, p0, Ljoa/zipper/editor/q/g;->a:Z

    const-string v1, "USE_SHORT_CUT"

    invoke-virtual {p1, v1, v0}, Lj/b/a/c/a;->b(Ljava/lang/String;Z)V

    return-void
.end method

.method public a()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/q/g;->a:Z

    return v0
.end method
