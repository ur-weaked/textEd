.class Ljoa/zipper/editor/Main$o0;
.super Ljoa/zipper/editor/Main$x1;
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
.field a:Landroid/content/Intent;

.field final synthetic b:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$o0;->b:Ljoa/zipper/editor/Main;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main$x1;-><init>(Ljoa/zipper/editor/Main;)V

    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/Main$o0;->a:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Intent;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$o0;->a:Landroid/content/Intent;

    return-void
.end method

.method public run()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$o0;->a:Landroid/content/Intent;

    if-nez v0, :cond_10

    .line 2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/Main$o0;->a:Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 4
    :cond_10
    iget-object v0, p0, Ljoa/zipper/editor/Main$o0;->a:Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ljoa/zipper/editor/Main$o0;->b:Ljoa/zipper/editor/Main;

    invoke-static {v2}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v2

    iget-object v2, v2, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "text/plain"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 5
    :try_start_34
    iget-object v0, p0, Ljoa/zipper/editor/Main$o0;->b:Ljoa/zipper/editor/Main;

    iget-object v1, p0, Ljoa/zipper/editor/Main$o0;->a:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_3b
    .catch Landroid/content/ActivityNotFoundException; {:try_start_34 .. :try_end_3b} :catch_3b

    :catch_3b
    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Ljoa/zipper/editor/Main$o0;->a:Landroid/content/Intent;

    return-void
.end method
