.class public final synthetic Ljoa/zipper/editor/f;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Le/a/l/c;


# instance fields
.field private final synthetic a:Ljoa/zipper/editor/o;


# direct methods
.method public synthetic constructor <init>(Ljoa/zipper/editor/o;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/f;->a:Ljoa/zipper/editor/o;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Ljoa/zipper/editor/f;->a:Ljoa/zipper/editor/o;

    check-cast p1, Le/a/j/b;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/o;->a(Le/a/j/b;)V

    return-void
.end method
