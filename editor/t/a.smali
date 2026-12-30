.class public final synthetic Ljoa/zipper/editor/t/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Ljoa/zipper/editor/t/b;


# direct methods
.method public synthetic constructor <init>(Ljoa/zipper/editor/t/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/t/a;->a:Ljoa/zipper/editor/t/b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Ljoa/zipper/editor/t/a;->a:Ljoa/zipper/editor/t/b;

    invoke-virtual {v0}, Ljoa/zipper/editor/t/b;->a()V

    return-void
.end method
