.class public final synthetic Ljoa/zipper/editor/b;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic a:Ljoa/zipper/editor/n;

.field private final synthetic b:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljoa/zipper/editor/n;[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/b;->a:Ljoa/zipper/editor/n;

    iput-object p2, p0, Ljoa/zipper/editor/b;->b:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Ljoa/zipper/editor/b;->a:Ljoa/zipper/editor/n;

    iget-object v1, p0, Ljoa/zipper/editor/b;->b:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/n;->b([Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    return-object v0
.end method
