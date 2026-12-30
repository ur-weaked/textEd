.class Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/TextView$CursorController;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InsertionPointCursorController"
.end annotation


# instance fields
.field private final a:Ljoa/zipper/editor/text/TextView$HandleView;

.field private final b:Ljava/lang/Runnable;

.field final synthetic c:Ljoa/zipper/editor/text/TextView;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController$1;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController$1;-><init>(Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->b:Ljava/lang/Runnable;

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/TextView$HandleView;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p0, v1}, Ljoa/zipper/editor/text/TextView$HandleView;-><init>(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/TextView$CursorController;I)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    return-void
.end method

.method private a(I)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->b:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->b:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public hide()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$HandleView;->hide()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->b:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public isShowing()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$HandleView;->isShowing()Z

    move-result v0

    return v0
.end method

.method public onDetached()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->b:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public onTouchModeChanged(Z)V
    .registers 2

    if-nez p1, :cond_5

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->hide()V

    :cond_5
    return-void
.end method

.method public show()V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->updatePosition()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$HandleView;->show()V

    const/16 v0, 0x1004

    .line 3
    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->a(I)V

    return-void
.end method

.method public updatePosition()V
    .registers 4

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    if-gez v0, :cond_13

    .line 7
    sget-object v0, Ljoa/zipper/editor/text/TextView;->r1:Ljava/lang/String;

    const-string v1, "Update cursor controller position called with no cursor"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->hide()V

    return-void

    .line 9
    :cond_13
    :try_start_13
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljoa/zipper/editor/text/TextView$HandleView;->a(IZ)V
    :try_end_19
    .catch Ljava/lang/NullPointerException; {:try_start_13 .. :try_end_19} :catch_1a

    goto :goto_1e

    :catch_1a
    move-exception v0

    .line 10
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_1e
    return-void
.end method

.method public updatePosition(Ljoa/zipper/editor/text/TextView$HandleView;II)V
    .registers 5

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result p1

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p2, p3, p1}, Ljoa/zipper/editor/text/TextView;->a(III)I

    move-result p2

    if-eq p2, p1, :cond_1a

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->c:Ljoa/zipper/editor/text/TextView;

    iget-object p1, p1, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p1, p2}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->updatePosition()V

    :cond_1a
    const/16 p1, 0x1004

    .line 5
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->a(I)V

    return-void
.end method
