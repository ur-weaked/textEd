.class Ljoa/zipper/editor/control/DraggableGridView$c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/DraggableGridView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/view/WindowManager;

.field private c:Landroid/view/WindowManager$LayoutParams;

.field private d:Landroid/widget/LinearLayout;

.field private e:Landroid/widget/ImageView;

.field private f:Landroid/graphics/Bitmap;

.field private g:I

.field private h:I

.field private i:I

.field private j:I

.field private k:Z

.field private l:Ljava/lang/Runnable;

.field private m:Ljava/lang/Runnable;

.field final synthetic n:Ljoa/zipper/editor/control/DraggableGridView;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/control/DraggableGridView;Landroid/content/Context;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->k:Z

    .line 3
    new-instance p1, Ljoa/zipper/editor/control/DraggableGridView$c$a;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/control/DraggableGridView$c$a;-><init>(Ljoa/zipper/editor/control/DraggableGridView$c;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->l:Ljava/lang/Runnable;

    .line 4
    new-instance p1, Ljoa/zipper/editor/control/DraggableGridView$c$b;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/control/DraggableGridView$c$b;-><init>(Ljoa/zipper/editor/control/DraggableGridView$c;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->m:Ljava/lang/Runnable;

    .line 5
    iput-object p2, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->a:Landroid/content/Context;

    const-string p1, "window"

    .line 6
    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->b:Landroid/view/WindowManager;

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/DraggableGridView$c;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->k:Z

    return p0
.end method


# virtual methods
.method public a()I
    .registers 4

    .line 54
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    iget v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->i:I

    iget v2, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->j:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/GridView;->pointToPosition(II)I

    move-result v0

    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pos="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DraggableGridView"

    invoke-static {v2, v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public a(III)V
    .registers 5

    .line 46
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {v0}, Ljoa/zipper/editor/control/DraggableGridView;->g(Ljoa/zipper/editor/control/DraggableGridView;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_19

    sub-int/2addr p3, p2

    .line 47
    iput p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->g:I

    .line 48
    iget-object p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {p3}, Ljoa/zipper/editor/control/DraggableGridView;->g(Ljoa/zipper/editor/control/DraggableGridView;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p3

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 49
    :cond_19
    iput p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->i:I

    .line 50
    iput p2, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->j:I

    .line 51
    iget-object p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->c:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 52
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->c:Landroid/view/WindowManager$LayoutParams;

    iget p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->h:I

    sub-int/2addr p2, p3

    iget p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->g:I

    add-int/2addr p2, p3

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 53
    iget-object p2, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->b:Landroid/view/WindowManager;

    iget-object p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    invoke-interface {p2, p3, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public a(IIILandroid/view/View;)V
    .registers 11

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/control/DraggableGridView$c;->f()V

    .line 3
    iput p2, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->j:I

    .line 4
    iput p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->g:I

    .line 5
    invoke-virtual {p4}, Landroid/view/View;->getTop()I

    move-result p3

    sub-int p3, p2, p3

    iput p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->h:I

    .line 6
    invoke-virtual {p4}, Landroid/view/View;->getHeight()I

    .line 7
    iget-object p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-virtual {p3}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p3

    iget-object p4, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {p4}, Ljoa/zipper/editor/control/DraggableGridView;->e(Ljoa/zipper/editor/control/DraggableGridView;)I

    move-result p4

    invoke-interface {p3, p4}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljoa/zipper/editor/q/b;

    if-nez p3, :cond_27

    return-void

    .line 8
    :cond_27
    new-instance p4, Landroid/widget/LinearLayout;

    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->a:Landroid/content/Context;

    invoke-direct {p4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    .line 9
    invoke-virtual {p4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 10
    iget-object p4, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    invoke-virtual {p4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 11
    iget-object p4, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    const/4 v1, 0x6

    invoke-virtual {p4, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 12
    iget-object p4, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    iget-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800fe

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 13
    new-instance p4, Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->a:Landroid/content/Context;

    invoke-direct {p4, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->e:Landroid/widget/ImageView;

    const/16 p4, 0x28

    int-to-float p4, p4

    .line 14
    iget-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    .line 15
    invoke-virtual {v1}, Landroid/widget/GridView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 16
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 17
    invoke-static {v0, p4, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p4

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr p4, v1

    const/high16 v1, 0x41200000    # 10.0f

    mul-float p4, p4, v1

    div-float/2addr p4, v1

    float-to-int p4, p4

    int-to-float p4, p4

    .line 18
    iget-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p3, Ljoa/zipper/editor/q/b;->g:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    .line 19
    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    float-to-int p4, p4

    .line 20
    invoke-static {v1, p4, p4, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->f:Landroid/graphics/Bitmap;

    .line 21
    iget-object v2, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->e:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 22
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 23
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    iget-object v4, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->e:Landroid/widget/ImageView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 24
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->a:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 25
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v3, 0x41700000    # 15.0f

    .line 26
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 27
    iget-object v3, p3, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v3, :cond_e3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_e3

    .line 28
    iget-object v3, p3, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x5

    if-le v3, v5, :cond_de

    .line 29
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p3, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    invoke-virtual {p3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "..."

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e3

    .line 30
    :cond_de
    iget-object p3, p3, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    :cond_e3
    :goto_e3
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 32
    iget-object v3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 33
    new-instance p3, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p3}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->c:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    .line 34
    iput v1, p3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 35
    iget-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    .line 36
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v1

    if-lez v1, :cond_106

    iget-object p4, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    .line 37
    invoke-virtual {p4}, Landroid/widget/LinearLayout;->getWidth()I

    move-result p4

    :cond_106
    div-int/lit8 p4, p4, 0x2

    sub-int/2addr p1, p4

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 38
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->c:Landroid/view/WindowManager$LayoutParams;

    iget p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->h:I

    sub-int/2addr p2, p3

    iget p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->g:I

    add-int/2addr p2, p3

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 39
    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 40
    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 p2, 0x198

    .line 41
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 p2, -0x3

    .line 42
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 43
    iput v4, p1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 44
    iget-object p2, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->b:Landroid/view/WindowManager;

    iget-object p3, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    invoke-interface {p2, p3, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    iget-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-static {p1}, Ljoa/zipper/editor/control/DraggableGridView;->g(Ljoa/zipper/editor/control/DraggableGridView;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public b()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->k:Z

    return v0
.end method

.method public c()V
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-virtual {v0}, Landroid/widget/GridView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->m:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public d()V
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-virtual {v0}, Landroid/widget/GridView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->l:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public e()V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/control/DraggableGridView$c;->f()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->e:Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->b:Landroid/view/WindowManager;

    iget-object v2, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    invoke-interface {v0, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 5
    iput-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->e:Landroid/widget/ImageView;

    .line 6
    :cond_16
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->f:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_27

    .line 7
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_25

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 9
    :cond_25
    iput-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->f:Landroid/graphics/Bitmap;

    .line 10
    :cond_27
    iput-object v1, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->d:Landroid/widget/LinearLayout;

    return-void
.end method

.method public f()V
    .registers 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c;->k:Z

    return-void
.end method
