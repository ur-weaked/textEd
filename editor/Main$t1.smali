.class Ljoa/zipper/editor/Main$t1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 4

    .line 1
    :try_start_0
    iget-object v0, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_24

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    goto :goto_31

    .line 4
    :cond_24
    iget-object v0, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 5
    :goto_31
    iget-object v0, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 6
    div-int/lit8 v1, v0, 0x2

    .line 7
    iget-object v2, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ListView;->getWidth()I

    move-result v2

    if-ge v2, v1, :cond_61

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 9
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 10
    iget-object v1, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8e

    .line 11
    :cond_61
    iget-object v1, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ListView;->getWidth()I

    move-result v1

    if-le v1, v0, :cond_8e

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    int-to-float v0, v0

    const v2, 0x3f666666    # 0.9f

    mul-float v0, v0, v2

    float-to-int v0, v0

    .line 13
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/Main$t1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_89} :catch_8a

    goto :goto_8e

    :catch_8a
    move-exception v0

    .line 15
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_8e
    :goto_8e
    return-void
.end method
