.class Ljoa/zipper/editor/Main$n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$n;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$n;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->q(Ljoa/zipper/editor/Main;)V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$n;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/EditText;->setChanged(Z)V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main$n;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Ljoa/zipper/editor/Main;->onChanged()V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main$n;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->r(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/Main$n;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->r(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 6
    :cond_25
    iget-object v0, p0, Ljoa/zipper/editor/Main$n;->a:Ljoa/zipper/editor/Main;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    return-void
.end method
