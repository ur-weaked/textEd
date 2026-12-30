.class Ljoa/zipper/editor/control/DraggableGridView$a;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/DraggableGridView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/DraggableGridView;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/DraggableGridView;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongPress(Landroid/view/MotionEvent;)V
    .registers 8

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-virtual {v2, v0, v1}, Landroid/widget/GridView;->pointToPosition(II)I

    move-result v2

    if-gez v2, :cond_13

    return-void

    .line 4
    :cond_13
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3}, Ljoa/zipper/editor/control/DraggableGridView;->a(Ljoa/zipper/editor/control/DraggableGridView;)Z

    move-result v3

    if-eqz v3, :cond_b0

    .line 5
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3}, Ljoa/zipper/editor/control/DraggableGridView;->b(Ljoa/zipper/editor/control/DraggableGridView;)Ljoa/zipper/editor/control/DraggableGridView$c;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 6
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3}, Ljoa/zipper/editor/control/DraggableGridView;->b(Ljoa/zipper/editor/control/DraggableGridView;)Ljoa/zipper/editor/control/DraggableGridView$c;

    move-result-object v3

    invoke-virtual {v3}, Ljoa/zipper/editor/control/DraggableGridView$c;->e()V

    .line 7
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Ljoa/zipper/editor/control/DraggableGridView;->a(Ljoa/zipper/editor/control/DraggableGridView;Ljoa/zipper/editor/control/DraggableGridView$c;)Ljoa/zipper/editor/control/DraggableGridView$c;

    .line 8
    :cond_32
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3}, Ljoa/zipper/editor/control/DraggableGridView;->c(Ljoa/zipper/editor/control/DraggableGridView;)Lj/b/a/a/a;

    move-result-object v3

    if-eqz v3, :cond_47

    .line 9
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3}, Ljoa/zipper/editor/control/DraggableGridView;->c(Ljoa/zipper/editor/control/DraggableGridView;)Lj/b/a/a/a;

    move-result-object v3

    invoke-interface {v3, v2}, Lj/b/a/a/a;->b(I)Z

    move-result v3

    if-nez v3, :cond_47

    return-void

    .line 10
    :cond_47
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3, v2}, Ljoa/zipper/editor/control/DraggableGridView;->a(Ljoa/zipper/editor/control/DraggableGridView;I)I

    .line 11
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3, v2}, Ljoa/zipper/editor/control/DraggableGridView;->b(Ljoa/zipper/editor/control/DraggableGridView;I)I

    .line 12
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3}, Ljoa/zipper/editor/control/DraggableGridView;->d(Ljoa/zipper/editor/control/DraggableGridView;)I

    move-result v4

    invoke-static {v3, v4}, Ljoa/zipper/editor/control/DraggableGridView;->c(Ljoa/zipper/editor/control/DraggableGridView;I)I

    .line 13
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    .line 14
    invoke-virtual {v3}, Landroid/widget/GridView;->getFirstVisiblePosition()I

    move-result v4

    sub-int/2addr v2, v4

    .line 15
    invoke-virtual {v3, v2}, Landroid/widget/GridView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    .line 16
    invoke-virtual {v2, v3}, Landroid/view/View;->setPressed(Z)V

    .line 17
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    new-instance v4, Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {v3}, Landroid/widget/GridView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Ljoa/zipper/editor/control/DraggableGridView$c;-><init>(Ljoa/zipper/editor/control/DraggableGridView;Landroid/content/Context;)V

    invoke-static {v3, v4}, Ljoa/zipper/editor/control/DraggableGridView;->a(Ljoa/zipper/editor/control/DraggableGridView;Ljoa/zipper/editor/control/DraggableGridView$c;)Ljoa/zipper/editor/control/DraggableGridView$c;

    .line 18
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v3}, Ljoa/zipper/editor/control/DraggableGridView;->b(Ljoa/zipper/editor/control/DraggableGridView;)Ljoa/zipper/editor/control/DraggableGridView$c;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    sub-int/2addr p1, v1

    invoke-virtual {v3, v0, v1, p1, v2}, Ljoa/zipper/editor/control/DraggableGridView$c;->a(IIILandroid/view/View;)V

    .line 19
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-virtual {p1}, Landroid/widget/GridView;->getHeight()I

    move-result p1

    .line 20
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v0}, Ljoa/zipper/editor/control/DraggableGridView;->f(Ljoa/zipper/editor/control/DraggableGridView;)I

    move-result v2

    sub-int v2, v1, v2

    div-int/lit8 v3, p1, 0x3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljoa/zipper/editor/control/DraggableGridView;->d(Ljoa/zipper/editor/control/DraggableGridView;I)I

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v0}, Ljoa/zipper/editor/control/DraggableGridView;->f(Ljoa/zipper/editor/control/DraggableGridView;)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 p1, p1, 0x2

    div-int/lit8 p1, p1, 0x3

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, p1}, Ljoa/zipper/editor/control/DraggableGridView;->e(Ljoa/zipper/editor/control/DraggableGridView;I)I

    goto :goto_c1

    .line 22
    :cond_b0
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {p1}, Ljoa/zipper/editor/control/DraggableGridView;->c(Ljoa/zipper/editor/control/DraggableGridView;)Lj/b/a/a/a;

    move-result-object p1

    if-eqz p1, :cond_c1

    .line 23
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$a;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {p1}, Ljoa/zipper/editor/control/DraggableGridView;->c(Ljoa/zipper/editor/control/DraggableGridView;)Lj/b/a/a/a;

    move-result-object p1

    invoke-interface {p1, v2}, Lj/b/a/a/a;->a(I)V

    :cond_c1
    :goto_c1
    return-void
.end method
