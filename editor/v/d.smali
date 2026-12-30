.class public Ljoa/zipper/editor/v/d;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/v/d$b;
    }
.end annotation


# instance fields
.field private a:Lb/a/c/f;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Lb/a/c/g;

    invoke-direct {v0}, Lb/a/c/g;-><init>()V

    .line 4
    invoke-virtual {v0}, Lb/a/c/g;->a()Lb/a/c/f;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/v/d;->a:Lb/a/c/f;

    return-void
.end method

.method synthetic constructor <init>(Ljoa/zipper/editor/v/d$a;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/v/d;-><init>()V

    return-void
.end method

.method public static b()Ljoa/zipper/editor/v/d;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/v/d$b;->a:Ljoa/zipper/editor/v/d;

    return-object v0
.end method


# virtual methods
.method public a()Lb/a/c/f;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/v/d;->a:Lb/a/c/f;

    return-object v0
.end method
