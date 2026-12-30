.class public final synthetic Ljoa/zipper/editor/text/c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field private final synthetic a:Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;


# direct methods
.method public synthetic constructor <init>(Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/text/c;->a:Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Ljoa/zipper/editor/text/c;->a:Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
