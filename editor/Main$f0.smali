.class Ljoa/zipper/editor/Main$f0;
.super Ljoa/zipper/editor/Main$v1;
.source "SourceFile"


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
    iput-object p1, p0, Ljoa/zipper/editor/Main$f0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main$v1;-><init>(Ljoa/zipper/editor/Main;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1
    :try_start_0
    iget-object p1, p0, Ljoa/zipper/editor/Main$f0;->a:Ljoa/zipper/editor/Main;

    const-string p2, "history"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 2
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 3
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 4
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_14

    goto :goto_18

    :catch_14
    move-exception p1

    .line 5
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_18
    return-void
.end method

.method public run()V
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$f0;->a:Ljoa/zipper/editor/Main;

    const v1, 0x7f0e00d4

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljoa/zipper/editor/Main$f0;->a:Ljoa/zipper/editor/Main;

    const v3, 0x7f0e00eb

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ljoa/zipper/editor/Main$f0;->a:Ljoa/zipper/editor/Main;

    const v4, 0x7f0e0105

    .line 2
    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljoa/zipper/editor/Main$f0;->a:Ljoa/zipper/editor/Main;

    const v5, 0x7f0e0033

    invoke-virtual {v4, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    move-object v5, p0

    .line 3
    invoke-virtual/range {v0 .. v6}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method
