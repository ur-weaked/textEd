.class Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;->a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;->b(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;->c(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$c;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$c;->run()V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;->e(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-static {v3}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;->d(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto :goto_48

    .line 5
    :cond_33
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;->e(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-static {v3}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;->f(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 6
    :goto_48
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView$a;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;->a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;Z)Z

    :cond_4e
    return-void
.end method
