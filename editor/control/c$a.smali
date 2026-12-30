.class Ljoa/zipper/editor/control/c$a;
.super Ljava/util/TimerTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/c;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/c;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/c;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/c$a;->a:Ljoa/zipper/editor/control/c;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    invoke-virtual {v0}, Ljoa/zipper/editor/AbcTextEditor;->a()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Ljoa/zipper/editor/control/c$a$a;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/c$a$a;-><init>(Ljoa/zipper/editor/control/c$a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
