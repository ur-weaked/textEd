.class Ljoa/zipper/editor/Main$n0$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$n0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/widget/EditText;

.field final synthetic b:Landroid/app/AlertDialog;

.field final synthetic c:Ljoa/zipper/editor/Main$n0;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$n0;Landroid/widget/EditText;Landroid/app/AlertDialog;)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$n0$b;->c:Ljoa/zipper/editor/Main$n0;

    iput-object p2, p0, Ljoa/zipper/editor/Main$n0$b;->a:Landroid/widget/EditText;

    iput-object p3, p0, Ljoa/zipper/editor/Main$n0$b;->b:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/16 p1, 0x42

    if-ne p2, p1, :cond_1f

    .line 1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1f

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/Main$n0$b;->a:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object p2, p0, Ljoa/zipper/editor/Main$n0$b;->c:Ljoa/zipper/editor/Main$n0;

    invoke-static {p2, p1}, Ljoa/zipper/editor/Main$n0;->a(Ljoa/zipper/editor/Main$n0;Ljava/lang/String;)V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/Main$n0$b;->b:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->cancel()V

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method
