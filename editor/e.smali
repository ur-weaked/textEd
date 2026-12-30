.class public final synthetic Ljoa/zipper/editor/e;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic a:Ljoa/zipper/editor/o;

.field private final synthetic b:[Ljava/lang/CharSequence;


# direct methods
.method public synthetic constructor <init>(Ljoa/zipper/editor/o;[Ljava/lang/CharSequence;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/e;->a:Ljoa/zipper/editor/o;

    iput-object p2, p0, Ljoa/zipper/editor/e;->b:[Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Ljoa/zipper/editor/e;->a:Ljoa/zipper/editor/o;

    iget-object v1, p0, Ljoa/zipper/editor/e;->b:[Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/o;->b([Ljava/lang/CharSequence;)Le/a/c;

    move-result-object v0

    return-object v0
.end method
