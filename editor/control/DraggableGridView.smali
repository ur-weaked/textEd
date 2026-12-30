.class public Ljoa/zipper/editor/control/DraggableGridView;
.super Landroid/widget/GridView;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/control/DraggableGridView$c;
    }
.end annotation


# instance fields
.field private a:Lj/b/a/a/a;

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:Ljoa/zipper/editor/control/DraggableGridView$c;

.field private i:Landroid/view/GestureDetector;

.field private j:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private k:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const v0, 0x1010074

    .line 1
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/control/DraggableGridView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 2
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/GridView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 3
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    .line 4
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Ljoa/zipper/editor/control/DraggableGridView;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5
    iput-boolean p3, p0, Ljoa/zipper/editor/control/DraggableGridView;->k:Z

    .line 6
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->g:I

    .line 7
    new-instance p1, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Landroid/widget/GridView;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance p3, Ljoa/zipper/editor/control/DraggableGridView$a;

    invoke-direct {p3, p0}, Ljoa/zipper/editor/control/DraggableGridView$a;-><init>(Ljoa/zipper/editor/control/DraggableGridView;)V

    invoke-direct {p1, p2, p3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->i:Landroid/view/GestureDetector;

    .line 8
    new-instance p1, Ljoa/zipper/editor/control/DraggableGridView$b;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/control/DraggableGridView$b;-><init>(Ljoa/zipper/editor/control/DraggableGridView;)V

    invoke-virtual {p0, p1}, Landroid/widget/GridView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/DraggableGridView;I)I
    .registers 2

    .line 3
    iput p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    return p1
.end method

.method private a(I)Landroid/view/View;
    .registers 3

    .line 4
    invoke-virtual {p0}, Landroid/widget/GridView;->getFirstVisiblePosition()I

    move-result v0

    sub-int/2addr p1, v0

    if-ltz p1, :cond_13

    .line 5
    invoke-virtual {p0}, Landroid/widget/GridView;->getChildCount()I

    move-result v0

    if-lt p1, v0, :cond_e

    goto :goto_13

    .line 6
    :cond_e
    invoke-virtual {p0, p1}, Landroid/widget/GridView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_13
    :goto_13
    const-string p1, "DraggableGridView"

    const-string v0, "Unable to get view for desired position, because it\'s not being displayed on screen."

    .line 7
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/control/DraggableGridView;Ljoa/zipper/editor/control/DraggableGridView$c;)Ljoa/zipper/editor/control/DraggableGridView$c;
    .registers 2

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    return-object p1
.end method

.method private a()V
    .registers 5

    .line 23
    invoke-virtual {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v0, :cond_1d

    .line 24
    invoke-virtual {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljoa/zipper/editor/q/b;

    if-eqz v3, :cond_1a

    .line 25
    iput-boolean v1, v3, Ljoa/zipper/editor/q/b;->h:Z

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 26
    :cond_1d
    invoke-virtual {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private a(IIZ)V
    .registers 5

    if-eqz p3, :cond_65

    const-string p1, "DraggableGridView"

    const-string p3, "scrollList"

    .line 8
    invoke-static {p1, p3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    monitor-enter p0

    .line 10
    :try_start_a
    iget p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    const/4 p3, -0x1

    if-eq p1, p3, :cond_29

    .line 11
    iget p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/DraggableGridView;->a(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_29

    const-string p1, "DraggableGridView"

    const-string p3, "move2"

    .line 12
    invoke-static {p1, p3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    iget p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    invoke-virtual {p0, p1}, Landroid/widget/GridView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/b;

    const/4 p3, 0x0

    .line 14
    iput-boolean p3, p1, Ljoa/zipper/editor/q/b;->h:Z

    :cond_29
    const-string p1, "DraggableGridView"

    .line 15
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "position="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    iput p2, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    .line 17
    invoke-direct {p0, p2}, Ljoa/zipper/editor/control/DraggableGridView;->a(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_57

    const-string p1, "DraggableGridView"

    const-string p3, "move3"

    .line 18
    invoke-static {p1, p3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    invoke-virtual {p0, p2}, Landroid/widget/GridView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/b;

    const/4 p2, 0x1

    .line 20
    iput-boolean p2, p1, Ljoa/zipper/editor/q/b;->h:Z

    .line 21
    :cond_57
    invoke-virtual {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Landroid/widget/BaseAdapter;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 22
    monitor-exit p0

    goto :goto_65

    :catchall_62
    move-exception p1

    monitor-exit p0
    :try_end_64
    .catchall {:try_start_a .. :try_end_64} :catchall_62

    throw p1

    :cond_65
    :goto_65
    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/DraggableGridView;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/control/DraggableGridView;->k:Z

    return p0
.end method

.method static synthetic b(Ljoa/zipper/editor/control/DraggableGridView;I)I
    .registers 2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->c:I

    return p1
.end method

.method static synthetic b(Ljoa/zipper/editor/control/DraggableGridView;)Ljoa/zipper/editor/control/DraggableGridView$c;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    return-object p0
.end method

.method static synthetic c(Ljoa/zipper/editor/control/DraggableGridView;I)I
    .registers 2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->d:I

    return p1
.end method

.method static synthetic c(Ljoa/zipper/editor/control/DraggableGridView;)Lj/b/a/a/a;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/DraggableGridView;->a:Lj/b/a/a/a;

    return-object p0
.end method

.method static synthetic d(Ljoa/zipper/editor/control/DraggableGridView;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    return p0
.end method

.method static synthetic d(Ljoa/zipper/editor/control/DraggableGridView;I)I
    .registers 2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->e:I

    return p1
.end method

.method static synthetic e(Ljoa/zipper/editor/control/DraggableGridView;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/DraggableGridView;->d:I

    return p0
.end method

.method static synthetic e(Ljoa/zipper/editor/control/DraggableGridView;I)I
    .registers 2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->f:I

    return p1
.end method

.method static synthetic f(Ljoa/zipper/editor/control/DraggableGridView;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/DraggableGridView;->g:I

    return p0
.end method

.method static synthetic g(Ljoa/zipper/editor/control/DraggableGridView;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/DraggableGridView;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private getDividerHeight()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public attachLayoutAnimationParameters(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V
    .registers 5

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/GridView;->attachLayoutAnimationParameters(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    if-eqz v0, :cond_7d

    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->a:Lj/b/a/a/a;

    if-eqz v0, :cond_7d

    .line 2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7d

    .line 3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    .line 4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "y="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", top="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/GridView;->getTop()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", bottom="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/GridView;->getBottom()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DraggableGridView"

    invoke-static {v2, v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    invoke-virtual {p0}, Landroid/widget/GridView;->getTop()I

    move-result v1

    add-int/lit8 v1, v1, 0x40

    if-ge v0, v1, :cond_5d

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/DraggableGridView$c;->b()Z

    move-result v0

    if-nez v0, :cond_7d

    const-string v0, "start prev scroll"

    .line 7
    invoke-static {v2, v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/DraggableGridView$c;->d()V

    goto :goto_7d

    .line 9
    :cond_5d
    invoke-virtual {p0}, Landroid/widget/GridView;->getBottom()I

    move-result v1

    add-int/lit8 v1, v1, -0x40

    if-le v0, v1, :cond_78

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/DraggableGridView$c;->b()Z

    move-result v0

    if-nez v0, :cond_7d

    const-string v0, "start next scroll"

    .line 11
    invoke-static {v2, v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/DraggableGridView$c;->c()V

    goto :goto_7d

    .line 13
    :cond_78
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/DraggableGridView$c;->f()V

    .line 14
    :cond_7d
    :goto_7d
    invoke-super {p0, p1}, Landroid/widget/GridView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/widget/GridView;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/AbsListView$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getAdapter()Landroid/widget/Adapter;
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/widget/GridView;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 1
    invoke-super {p0, p1}, Landroid/widget/GridView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_14

    .line 3
    invoke-virtual {p0, v1}, Landroid/widget/GridView;->onWindowFocusChanged(Z)V

    const/4 p1, 0x1

    .line 4
    invoke-virtual {p0, p1}, Landroid/widget/GridView;->onWindowFocusChanged(Z)V

    :cond_14
    return v1
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/GridView;->onSizeChanged(IIII)V

    const-string p1, "DraggableGridView"

    const-string p2, "onSizeChanged"

    .line 2
    invoke-static {p1, p2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->a:Lj/b/a/a/a;

    if-nez v0, :cond_9

    .line 2
    invoke-super {p0, p1}, Landroid/widget/GridView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 3
    :cond_9
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->i:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    return v1

    .line 4
    :cond_13
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    if-nez v0, :cond_1c

    .line 5
    invoke-super {p0, p1}, Landroid/widget/GridView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 6
    :cond_1c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const-string v3, "DraggableGridView"

    const/4 v4, 0x0

    if-eqz v2, :cond_a3

    if-eq v2, v1, :cond_33

    const/4 v5, 0x2

    if-eq v2, v5, :cond_a3

    const/4 v0, 0x3

    if-eq v2, v0, :cond_33

    goto/16 :goto_d0

    .line 8
    :cond_33
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/DraggableGridView$c;->e()V

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->a:Lj/b/a/a/a;

    const/4 v2, -0x1

    if-eqz v0, :cond_9b

    .line 11
    iget v5, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    const/4 v6, -0x2

    if-ne v5, v6, :cond_54

    .line 12
    iget p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->c:I

    if-eq p1, v2, :cond_9b

    .line 13
    iget p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->d:I

    invoke-virtual {p0}, Landroid/widget/GridView;->getCount()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-interface {v0, p1, v3}, Lj/b/a/a/a;->a(II)V

    goto :goto_9b

    :cond_54
    if-ltz v5, :cond_9b

    .line 14
    iget v6, p0, Ljoa/zipper/editor/control/DraggableGridView;->d:I

    if-ne v6, v5, :cond_72

    .line 15
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v0, p1}, Landroid/widget/GridView;->pointToPosition(II)I

    move-result p1

    if-eq p1, v2, :cond_79

    .line 16
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->a:Lj/b/a/a/a;

    iget v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->d:I

    invoke-interface {p1, v0}, Lj/b/a/a/a;->a(I)V

    goto :goto_79

    .line 17
    :cond_72
    iget p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->c:I

    if-eq p1, v2, :cond_79

    .line 18
    invoke-interface {v0, v6, v5}, Lj/b/a/a/a;->a(II)V

    .line 19
    :cond_79
    :goto_79
    iget p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    if-eq p1, v2, :cond_9b

    .line 20
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/DraggableGridView;->a(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_9b

    const-string p1, "move2"

    .line 21
    invoke-static {v3, p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    iget p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    invoke-virtual {p0, p1}, Landroid/widget/GridView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/b;

    .line 23
    iput-boolean v4, p1, Ljoa/zipper/editor/q/b;->h:Z

    .line 24
    invoke-virtual {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Landroid/widget/BaseAdapter;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 25
    :cond_9b
    :goto_9b
    invoke-direct {p0}, Ljoa/zipper/editor/control/DraggableGridView;->a()V

    .line 26
    iput v2, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    .line 27
    iput v2, p0, Ljoa/zipper/editor/control/DraggableGridView;->c:I

    goto :goto_d0

    .line 28
    :cond_a3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    .line 29
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    float-to-int v5, v5

    .line 30
    iget-object v6, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v6, v2, v5, p1}, Ljoa/zipper/editor/control/DraggableGridView$c;->a(III)V

    .line 31
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->h:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {p1}, Ljoa/zipper/editor/control/DraggableGridView$c;->a()I

    move-result p1

    .line 32
    iput p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->c:I

    if-ltz p1, :cond_d0

    if-eqz v0, :cond_c7

    .line 33
    iget v0, p0, Ljoa/zipper/editor/control/DraggableGridView;->b:I

    if-eq p1, v0, :cond_cd

    :cond_c7
    const-string v0, "move1"

    .line 34
    invoke-static {v3, v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    .line 35
    :cond_cd
    invoke-direct {p0, v5, p1, v4}, Ljoa/zipper/editor/control/DraggableGridView;->a(IIZ)V

    :cond_d0
    :goto_d0
    return v1
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .registers 2

    .line 1
    check-cast p1, Landroid/widget/ListAdapter;

    invoke-super {p0, p1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setDropListener(Lj/b/a/a/a;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->a:Lj/b/a/a/a;

    return-void
.end method

.method public setEnableDragAndDrop(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/control/DraggableGridView;->k:Z

    return-void
.end method
