.class Ljoa/zipper/editor/Main$b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/Main;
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, v0, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v0

    const-string v2, "utf-8"

    iput-object v2, v0, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v0

    const/4 v2, 0x2

    iput v2, v0, Ljoa/zipper/editor/q/d;->c:I

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v0

    const/4 v2, 0x0

    iput-boolean v2, v0, Ljoa/zipper/editor/q/d;->e:Z

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    const-string v3, ""

    invoke-virtual {v0, v3}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljoa/zipper/editor/text/EditText;->setChanged(Z)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljoa/zipper/editor/text/EditText;->setSelection(II)V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->o(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$p;

    move-result-object v0

    iget-boolean v0, v0, Ljoa/zipper/editor/SettingsActivity$p;->a:Z

    if-eqz v0, :cond_56

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljoa/zipper/editor/text/TextView;->showIme(Z)V

    .line 10
    :cond_56
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->d(Ljoa/zipper/editor/Main;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->P(Ljoa/zipper/editor/Main;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->v(Ljoa/zipper/editor/Main;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->O(Ljoa/zipper/editor/Main;)Landroid/widget/CheckedTextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    .line 16
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->Q(Ljoa/zipper/editor/Main;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->R(Ljoa/zipper/editor/Main;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 18
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->c(Ljoa/zipper/editor/Main;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 19
    iget-object v0, p0, Ljoa/zipper/editor/Main$b0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0, v1}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    return-void
.end method
