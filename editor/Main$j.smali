.class Ljoa/zipper/editor/Main$j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;ILjava/lang/String;)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    iput p2, p0, Ljoa/zipper/editor/Main$j;->a:I

    iput-object p3, p0, Ljoa/zipper/editor/Main$j;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "chinyh"

    const-string v1, "mRunnableAfterLoadingDocument"

    .line 1
    invoke-static {v0, v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_10

    return-void

    .line 3
    :cond_10
    iget-object v0, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 4
    iget v0, p0, Ljoa/zipper/editor/Main$j;->a:I

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    const/4 v2, 0x0

    const-string v3, "history"

    invoke-virtual {v1, v3, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 6
    iget-object v3, p0, Ljoa/zipper/editor/Main$j;->b:Ljava/lang/String;

    const-string v4, "-1,-1"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, -0x1

    if-eq v0, v3, :cond_43

    .line 7
    :try_start_2f
    iget-object v4, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v4}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljoa/zipper/editor/text/EditText;->setSelection(I)V

    .line 8
    iget-object v4, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v4}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v4

    invoke-virtual {v4}, Ljoa/zipper/editor/text/TextView;->centerCursor()Z
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_41} :catch_42

    goto :goto_43

    :catch_42
    const/4 v0, -0x1

    :cond_43
    :goto_43
    if-ne v0, v3, :cond_84

    if-eqz v1, :cond_84

    const-string v0, ","

    .line 9
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 10
    array-length v1, v0

    const/4 v4, 0x2

    if-lt v1, v4, :cond_84

    .line 11
    :try_start_51
    aget-object v1, v0, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v4, 0x1

    .line 12
    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-ltz v1, :cond_84

    if-ltz v0, :cond_84

    .line 13
    iget-object v4, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v4}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v4

    invoke-virtual {v4}, Ljoa/zipper/editor/text/TextView;->length()I

    move-result v4

    if-lt v1, v4, :cond_70

    add-int/lit8 v1, v4, -0x1

    .line 14
    :cond_70
    iget-object v0, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/EditText;->setSelection(I)V

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->centerCursor()Z
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_82} :catch_83

    goto :goto_84

    :catch_83
    nop

    .line 16
    :cond_84
    :goto_84
    iget-object v0, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v0, v3}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;I)I

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->o(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$p;

    move-result-object v0

    iget-boolean v0, v0, Ljoa/zipper/editor/SettingsActivity$p;->a:Z

    if-eqz v0, :cond_9c

    .line 18
    iget-object v0, p0, Ljoa/zipper/editor/Main$j;->c:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljoa/zipper/editor/text/TextView;->showIme(Z)V

    :cond_9c
    return-void
.end method
