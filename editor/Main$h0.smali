.class Ljoa/zipper/editor/Main$h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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
    iput-object p1, p0, Ljoa/zipper/editor/Main$h0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x3

    if-eq p2, p1, :cond_4

    goto :goto_19

    .line 1
    :cond_4
    iget-object p1, p0, Ljoa/zipper/editor/Main$h0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageButton;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/Main$h0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageButton;->performClick()Z

    :cond_19
    :goto_19
    const/4 p1, 0x1

    return p1
.end method
