.class Ljoa/zipper/editor/Main$c0;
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->H(Ljoa/zipper/editor/Main;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->t(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    invoke-static {v0, v1}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;

    .line 3
    :cond_17
    iget-object v0, p0, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->H(Ljoa/zipper/editor/Main;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljoa/zipper/editor/Main$c0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->I(Ljoa/zipper/editor/Main;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljoa/zipper/editor/Main$c0$a;

    invoke-direct {v3, p0}, Ljoa/zipper/editor/Main$c0$a;-><init>(Ljoa/zipper/editor/Main$c0;)V

    invoke-static {v0, v1, v2, v3}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V

    return-void
.end method
