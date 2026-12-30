.class Ljoa/zipper/editor/control/FileSaveDialog$l;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/FileSaveDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "l"
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/FileSaveDialog;


# direct methods
.method private constructor <init>(Ljoa/zipper/editor/control/FileSaveDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$l;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljoa/zipper/editor/control/FileSaveDialog;Ljoa/zipper/editor/control/FileSaveDialog$a;)V
    .registers 3

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/FileSaveDialog$l;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;)V

    return-void
.end method


# virtual methods
.method public a()Landroid/content/IntentFilter;
    .registers 3

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.MEDIA_EJECT"

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.MEDIA_REMOVED"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.MEDIA_UNMOUNTED"

    .line 4
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.MEDIA_SHARED"

    .line 5
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "file"

    .line 6
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Received MEDIA event: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BrowserDialog"

    invoke-static {p2, p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$l;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_53

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$l;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileSaveDialog;->d(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_3f

    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$l;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileSaveDialog;->d(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Activity;

    if-eqz p1, :cond_3f

    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$l;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    .line 4
    invoke-static {p1}, Ljoa/zipper/editor/control/FileSaveDialog;->d(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_3f

    return-void

    .line 5
    :cond_3f
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$l;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileSaveDialog;->z(Ljoa/zipper/editor/control/FileSaveDialog;)Lj/b/a/a/d/a;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 6
    :try_start_49
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$l;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_4e} :catch_4f

    goto :goto_53

    :catch_4f
    move-exception p1

    .line 7
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_53
    :goto_53
    return-void
.end method
