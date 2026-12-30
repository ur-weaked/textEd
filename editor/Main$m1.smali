.class Ljoa/zipper/editor/Main$m1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    iput-object p1, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->O(Ljoa/zipper/editor/Main;)Landroid/widget/CheckedTextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    if-eqz p1, :cond_4f

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->P(Ljoa/zipper/editor/Main;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->Q(Ljoa/zipper/editor/Main;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_3c

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->R(Ljoa/zipper/editor/Main;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->c(Ljoa/zipper/editor/Main;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_63

    .line 7
    :cond_3c
    iget-object v0, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->R(Ljoa/zipper/editor/Main;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->c(Ljoa/zipper/editor/Main;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_63

    .line 9
    :cond_4f
    iget-object v0, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->P(Ljoa/zipper/editor/Main;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->v(Ljoa/zipper/editor/Main;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 11
    :goto_63
    iget-object v0, p0, Ljoa/zipper/editor/Main$m1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->O(Ljoa/zipper/editor/Main;)Landroid/widget/CheckedTextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    return-void
.end method
