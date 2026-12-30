.class public Ljoa/zipper/editor/text/FastScroller$ScrollFade;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/FastScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ScrollFade"
.end annotation


# instance fields
.field a:J

.field b:J

.field final synthetic c:Ljoa/zipper/editor/text/FastScroller;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/text/FastScroller;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->c:Ljoa/zipper/editor/text/FastScroller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a()I
    .registers 10

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->c:Ljoa/zipper/editor/text/FastScroller;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/FastScroller;->getState()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_c

    const/16 v0, 0xd0

    return v0

    .line 2
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 3
    iget-wide v2, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->a:J

    iget-wide v4, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->b:J

    add-long v6, v2, v4

    cmp-long v8, v0, v6

    if-lez v8, :cond_1c

    const/4 v0, 0x0

    goto :goto_24

    :cond_1c
    sub-long/2addr v0, v2

    const-wide/16 v2, 0xd0

    mul-long v0, v0, v2

    .line 4
    div-long/2addr v0, v4

    sub-long/2addr v2, v0

    long-to-int v0, v2

    :goto_24
    return v0
.end method

.method b()V
    .registers 3

    const-wide/16 v0, 0xc8

    .line 1
    iput-wide v0, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->b:J

    .line 2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->a:J

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->c:Ljoa/zipper/editor/text/FastScroller;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    return-void
.end method

.method public run()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->c:Ljoa/zipper/editor/text/FastScroller;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/FastScroller;->getState()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_d

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->b()V

    return-void

    .line 3
    :cond_d
    invoke-virtual {p0}, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->a()I

    move-result v0

    if-lez v0, :cond_1d

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->c:Ljoa/zipper/editor/text/FastScroller;

    invoke-static {v0}, Ljoa/zipper/editor/text/FastScroller;->a(Ljoa/zipper/editor/text/FastScroller;)Ljoa/zipper/editor/text/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    goto :goto_23

    .line 5
    :cond_1d
    iget-object v0, p0, Ljoa/zipper/editor/text/FastScroller$ScrollFade;->c:Ljoa/zipper/editor/text/FastScroller;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/FastScroller;->setState(I)V

    :goto_23
    return-void
.end method
