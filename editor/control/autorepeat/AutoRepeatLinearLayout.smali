.class public Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;
    }
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private final c:Landroid/os/Handler;

.field private d:Ljava/lang/Object;

.field private e:Z

.field private final f:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

.field private g:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final h:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x1f4

    .line 2
    iput p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a:I

    const/16 p1, 0x32

    .line 3
    iput p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->b:I

    .line 4
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->c:Landroid/os/Handler;

    .line 5
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->d:Ljava/lang/Object;

    .line 6
    new-instance p1, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

    invoke-direct {p1, p0, p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;-><init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;Landroid/view/View;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->f:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

    .line 7
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 8
    new-instance p1, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;-><init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->h:Ljava/lang/Runnable;

    .line 9
    invoke-direct {p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 10
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x1f4

    .line 11
    iput p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a:I

    const/16 p1, 0x32

    .line 12
    iput p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->b:I

    .line 13
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->c:Landroid/os/Handler;

    .line 14
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->d:Ljava/lang/Object;

    .line 15
    new-instance p1, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

    invoke-direct {p1, p0, p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;-><init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;Landroid/view/View;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->f:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

    .line 16
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 17
    new-instance p1, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;-><init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->h:Ljava/lang/Runnable;

    .line 18
    invoke-direct {p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 19
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0x1f4

    .line 20
    iput p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a:I

    const/16 p1, 0x32

    .line 21
    iput p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->b:I

    .line 22
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->c:Landroid/os/Handler;

    .line 23
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->d:Ljava/lang/Object;

    .line 24
    new-instance p1, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

    invoke-direct {p1, p0, p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;-><init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;Landroid/view/View;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->f:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

    .line 25
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 26
    new-instance p1, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$a;-><init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->h:Ljava/lang/Runnable;

    .line 27
    invoke-direct {p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a()V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private a()V
    .registers 2

    .line 3
    new-instance v0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$b;-><init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;Z)Z
    .registers 2

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->e:Z

    return p1
.end method

.method static synthetic b(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->e:Z

    return p0
.end method

.method static synthetic c(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->f:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;

    return-object p0
.end method

.method static synthetic d(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->b:I

    return p0
.end method

.method static synthetic e(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Landroid/os/Handler;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->c:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic f(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a:I

    return p0
.end method

.method static synthetic g(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/lang/Object;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->d:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic h(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/lang/Runnable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->h:Ljava/lang/Runnable;

    return-object p0
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 2
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public setInitialDelay(I)V
    .registers 2

    .line 1
    iput p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->a:I

    return-void
.end method

.method public setRepeatPeriod(I)V
    .registers 2

    .line 1
    iput p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->b:I

    return-void
.end method
