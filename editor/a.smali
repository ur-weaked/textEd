.class public final synthetic Ljoa/zipper/editor/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Le/a/l/c;


# instance fields
.field private final synthetic a:Ljoa/zipper/editor/n;


# direct methods
.method public synthetic constructor <init>(Ljoa/zipper/editor/n;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/a;->a:Ljoa/zipper/editor/n;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Ljoa/zipper/editor/a;->a:Ljoa/zipper/editor/n;

    check-cast p1, Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/n;->a(Ljava/lang/StringBuilder;)V

    return-void
.end method
