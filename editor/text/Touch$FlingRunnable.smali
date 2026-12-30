.class Ljoa/zipper/editor/text/Touch$FlingRunnable;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/Touch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FlingRunnable"
.end annotation


# instance fields
.field a:I

.field private final b:Landroid/widget/Scroller;

.field private c:I

.field private d:Ljoa/zipper/editor/text/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a:I

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    .line 4
    new-instance v0, Landroid/widget/Scroller;

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->b:Landroid/widget/Scroller;

    return-void
.end method

.method private a()V
    .registers 2

    const/4 v0, -0x1

    .line 9
    iput v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a:I

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    if-eqz v0, :cond_12

    .line 11
    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->moveCursorToVisibleOffset()Z

    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    :cond_12
    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/text/Touch$FlingRunnable;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a()V

    return-void
.end method


# virtual methods
.method a(Ljoa/zipper/editor/text/TextView;I)V
    .registers 12

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v1

    .line 4
    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v2

    .line 5
    iput v2, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->c:I

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->b:Landroid/widget/Scroller;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const v6, 0x7fffffff

    const/4 v7, 0x0

    const v8, 0x7fffffff

    move v4, p2

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    const/4 p1, 0x3

    .line 7
    iput p1, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a:I

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public run()V
    .registers 8

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6

    return-void

    .line 2
    :cond_6
    :try_start_6
    iget-object v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->b:Landroid/widget/Scroller;

    .line 3
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v1

    .line 4
    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v2

    .line 5
    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v0

    .line 6
    iget-object v3, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v3}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v3

    .line 7
    iget-object v4, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v4}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v4

    iget-object v5, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    .line 8
    invoke-virtual {v5}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v5

    add-int/2addr v4, v5

    .line 9
    invoke-virtual {v3}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v5

    iget-object v6, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    sub-int/2addr v6, v4

    sub-int/2addr v5, v6

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v4, 0x0

    .line 10
    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 11
    iget-object v4, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    invoke-static {v4, v3, v2, v0}, Ljoa/zipper/editor/text/Touch;->scrollTo(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/Layout;II)V

    .line 12
    iget v2, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->c:I

    sub-int/2addr v2, v0

    if-eqz v1, :cond_55

    if-eqz v2, :cond_55

    .line 13
    iget-object v1, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    .line 14
    iput v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->c:I

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/text/Touch$FlingRunnable;->d:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_5d

    .line 16
    :cond_55
    invoke-direct {p0}, Ljoa/zipper/editor/text/Touch$FlingRunnable;->a()V
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_58} :catch_59

    goto :goto_5d

    :catch_59
    move-exception v0

    .line 17
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_5d
    return-void
.end method
