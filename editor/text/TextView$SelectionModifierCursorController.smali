.class Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;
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
    name = "SelectionModifierCursorController"
.end annotation


# instance fields
.field private a:Ljoa/zipper/editor/text/TextView$HandleView;

.field private b:Ljoa/zipper/editor/text/TextView$HandleView;

.field private c:I

.field private d:Z

.field private e:J

.field private f:I

.field private g:I

.field final synthetic h:Ljoa/zipper/editor/text/TextView;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 2
    iput-wide v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->e:J

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/TextView$HandleView;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Ljoa/zipper/editor/text/TextView$HandleView;-><init>(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/TextView$CursorController;I)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    .line 4
    new-instance v0, Ljoa/zipper/editor/text/TextView$HandleView;

    const/4 v1, 0x2

    invoke-direct {v0, p1, p0, v1}, Ljoa/zipper/editor/text/TextView$HandleView;-><init>(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/TextView$CursorController;I)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->b:Ljoa/zipper/editor/text/TextView$HandleView;

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->resetTouchOffsets()V

    return-void
.end method


# virtual methods
.method public getMinTouchOffset()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->c:I

    return v0
.end method

.method public hide()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$HandleView;->hide()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->b:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$HandleView;->hide()V

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->d:Z

    return-void
.end method

.method public isSelectionStartDragged()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$HandleView;->isDragging()Z

    move-result v0

    return v0
.end method

.method public isShowing()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->d:Z

    return v0
.end method

.method public onDetached()V
    .registers 1

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_13

    const/4 p1, 0x1

    if-eq v0, p1, :cond_c

    goto :goto_5d

    .line 2
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->e:J

    goto :goto_5d

    .line 3
    :cond_13
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1, v0, p1}, Ljoa/zipper/editor/text/TextView;->getOffset(II)I

    move-result v1

    iput v1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->c:I

    .line 6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->e:J

    sub-long/2addr v1, v3

    .line 7
    invoke-static {}, Landroid/view/ViewConfiguration;->getDoubleTapTimeout()I

    move-result v3

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-gtz v5, :cond_59

    .line 8
    iget v1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->f:I

    sub-int v1, v0, v1

    .line 9
    iget v2, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->g:I

    sub-int v2, p1, v2

    mul-int v1, v1, v1

    mul-int v2, v2, v2

    add-int/2addr v1, v2

    .line 10
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledDoubleTapSlop()I

    move-result v2

    mul-int v2, v2, v2

    if-ge v1, v2, :cond_59

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->startTextSelectionMode()V

    .line 12
    :cond_59
    iput v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->f:I

    .line 13
    iput p1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->g:I

    :goto_5d
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchModeChanged(Z)V
    .registers 2

    if-nez p1, :cond_5

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->hide()V

    :cond_5
    return-void
.end method

.method public resetTouchOffsets()V
    .registers 2

    const/4 v0, -0x1

    .line 1
    iput v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->c:I

    return-void
.end method

.method public show()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->d()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->d:Z

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->updatePosition()V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$HandleView;->show()V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->b:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$HandleView;->show()V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-static {v0}, Ljoa/zipper/editor/text/TextView;->l(Ljoa/zipper/editor/text/TextView;)V

    return-void
.end method

.method public updatePosition()V
    .registers 5

    .line 9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->isShowing()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 10
    :cond_7
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-ltz v0, :cond_29

    if-gez v1, :cond_18

    goto :goto_29

    .line 12
    :cond_18
    :try_start_18
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Ljoa/zipper/editor/text/TextView$HandleView;->a(IZ)V

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->b:Ljoa/zipper/editor/text/TextView$HandleView;

    invoke-virtual {v0, v1, v3}, Ljoa/zipper/editor/text/TextView$HandleView;->a(IZ)V
    :try_end_23
    .catch Ljava/lang/NullPointerException; {:try_start_18 .. :try_end_23} :catch_24

    goto :goto_28

    :catch_24
    move-exception v0

    .line 14
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_28
    return-void

    .line 15
    :cond_29
    :goto_29
    sget-object v0, Ljoa/zipper/editor/text/TextView;->r1:Ljava/lang/String;

    const-string v1, "Update selection controller position called with no cursor"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->hide()V

    return-void
.end method

.method public updatePosition(Ljoa/zipper/editor/text/TextView$HandleView;II)V
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    if-ne p1, v2, :cond_12

    move v2, v0

    goto :goto_13

    :cond_12
    move v2, v1

    .line 4
    :goto_13
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v3, p2, p3, v2}, Ljoa/zipper/editor/text/TextView;->a(III)I

    move-result p2

    .line 5
    iget-object p3, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->a:Ljoa/zipper/editor/text/TextView$HandleView;

    if-ne p1, p3, :cond_2b

    if-eq v0, p2, :cond_2a

    if-le p2, v1, :cond_22

    goto :goto_2a

    :cond_22
    if-ne p2, v1, :cond_28

    add-int/lit8 p1, v1, -0x1

    move v0, p1

    goto :goto_37

    :cond_28
    move v0, p2

    goto :goto_37

    :cond_2a
    :goto_2a
    return-void

    :cond_2b
    if-eq v1, p2, :cond_48

    if-ge p2, v0, :cond_30

    goto :goto_48

    :cond_30
    if-ne p2, v0, :cond_36

    add-int/lit8 p1, v0, 0x1

    move v1, p1

    goto :goto_37

    :cond_36
    move v1, p2

    .line 6
    :goto_37
    :try_start_37
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->h:Ljoa/zipper/editor/text/TextView;

    iget-object p1, p1, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->updatePosition()V
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_43} :catch_44

    goto :goto_48

    :catch_44
    move-exception p1

    .line 8
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_48
    :goto_48
    return-void
.end method
