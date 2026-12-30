.class Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a()V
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
    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_37

    if-eq p1, p2, :cond_1e

    const/4 p2, 0x3

    if-eq p1, p2, :cond_14

    const/4 p2, 0x4

    if-eq p1, p2, :cond_14

    const/4 p2, 0x5

    if-eq p1, p2, :cond_14

    goto :goto_5d

    .line 2
    :cond_14
    iget-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p1}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_5d

    .line 3
    :cond_1e
    iget-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p1}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p1}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->e(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p2}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->h(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_5d

    .line 5
    :cond_37
    iget-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p1, v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;Z)Z

    .line 6
    iget-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p1}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p1}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->e(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p2}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->h(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;->a:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {p1}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->h(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_5d
    return v0
.end method
