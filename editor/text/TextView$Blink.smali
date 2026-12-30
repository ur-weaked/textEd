.class Ljoa/zipper/editor/text/TextView$Blink;
.super Landroid/os/Handler;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Blink"
.end annotation


# instance fields
.field private final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljoa/zipper/editor/text/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private b:Z


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 2
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView$Blink;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method a()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView$Blink;->b:Z

    if-nez v0, :cond_a

    .line 2
    invoke-virtual {p0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    .line 3
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView$Blink;->b:Z

    :cond_a
    return-void
.end method

.method b()V
    .registers 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView$Blink;->b:Z

    return-void
.end method

.method public run()V
    .registers 5

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView$Blink;->b:Z

    if-eqz v0, :cond_5

    return-void

    .line 2
    :cond_5
    invoke-virtual {p0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$Blink;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/text/TextView;

    if-eqz v0, :cond_39

    .line 4
    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 5
    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    .line 6
    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    if-ne v1, v2, :cond_39

    if-ltz v1, :cond_39

    if-ltz v2, :cond_39

    .line 7
    invoke-static {v0}, Ljoa/zipper/editor/text/TextView;->b(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/Layout;

    move-result-object v1

    if-eqz v1, :cond_2f

    .line 8
    invoke-static {v0}, Ljoa/zipper/editor/text/TextView;->c(Ljoa/zipper/editor/text/TextView;)V

    .line 9
    :cond_2f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1f4

    add-long/2addr v0, v2

    invoke-virtual {p0, p0, v0, v1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    :cond_39
    return-void
.end method
