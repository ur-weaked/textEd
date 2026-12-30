.class Ljoa/zipper/editor/FileSelectorActivity$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/FileSelectorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/FileSelectorActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/FileSelectorActivity;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$b;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/16 p1, 0x42

    if-eq p2, p1, :cond_8

    const/16 p1, 0x17

    if-ne p2, p1, :cond_24

    .line 1
    :cond_8
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_24

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$b;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->h(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_24

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$b;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->h(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    :cond_24
    const/4 p1, 0x0

    return p1
.end method
