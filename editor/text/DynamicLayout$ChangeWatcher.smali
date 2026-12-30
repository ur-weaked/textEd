.class Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/text/SpanWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/DynamicLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ChangeWatcher"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/text/DynamicLayout;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private a(Ljava/lang/CharSequence;III)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/text/DynamicLayout;

    if-eqz v0, :cond_e

    .line 2
    invoke-static {v0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/DynamicLayout;->a(Ljoa/zipper/editor/text/DynamicLayout;Ljava/lang/CharSequence;III)V

    goto :goto_17

    .line 3
    :cond_e
    instance-of p2, p1, Landroid/text/Spannable;

    if-eqz p2, :cond_17

    .line 4
    check-cast p1, Landroid/text/Spannable;

    invoke-interface {p1, p0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    :cond_17
    :goto_17
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onSpanAdded(Landroid/text/Spannable;Ljava/lang/Object;II)V
    .registers 5

    .line 1
    instance-of p2, p2, Ljoa/zipper/editor/text/style/UpdateLayout;

    if-eqz p2, :cond_8

    sub-int/2addr p4, p3

    .line 2
    invoke-direct {p0, p1, p3, p4, p4}, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;->a(Ljava/lang/CharSequence;III)V

    :cond_8
    return-void
.end method

.method public onSpanChanged(Landroid/text/Spannable;Ljava/lang/Object;IIII)V
    .registers 7

    .line 1
    instance-of p2, p2, Ljoa/zipper/editor/text/style/UpdateLayout;

    if-eqz p2, :cond_c

    sub-int/2addr p4, p3

    .line 2
    invoke-direct {p0, p1, p3, p4, p4}, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;->a(Ljava/lang/CharSequence;III)V

    sub-int/2addr p6, p5

    .line 3
    invoke-direct {p0, p1, p5, p6, p6}, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;->a(Ljava/lang/CharSequence;III)V

    :cond_c
    return-void
.end method

.method public onSpanRemoved(Landroid/text/Spannable;Ljava/lang/Object;II)V
    .registers 5

    .line 1
    instance-of p2, p2, Ljoa/zipper/editor/text/style/UpdateLayout;

    if-eqz p2, :cond_8

    sub-int/2addr p4, p3

    .line 2
    invoke-direct {p0, p1, p3, p4, p4}, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;->a(Ljava/lang/CharSequence;III)V

    :cond_8
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;->a(Ljava/lang/CharSequence;III)V

    return-void
.end method
