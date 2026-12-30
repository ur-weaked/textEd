.class Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->b(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->c(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;->run()V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->e(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {v3}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->d(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_48

    .line 5
    :cond_33
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->e(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {v3}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->f(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 6
    :goto_48
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;Z)Z

    :cond_4e
    return-void
.end method
