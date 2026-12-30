.class interface abstract Ljoa/zipper/editor/text/TextView$CursorController;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "CursorController"
.end annotation


# virtual methods
.method public abstract hide()V
.end method

.method public abstract isShowing()Z
.end method

.method public abstract onDetached()V
.end method

.method public abstract onTouchEvent(Landroid/view/MotionEvent;)Z
.end method

.method public abstract show()V
.end method

.method public abstract updatePosition()V
.end method

.method public abstract updatePosition(Ljoa/zipper/editor/text/TextView$HandleView;II)V
.end method
