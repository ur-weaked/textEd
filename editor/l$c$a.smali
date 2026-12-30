.class Ljoa/zipper/editor/l$c$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/l$c;->onPreExecute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/l$c;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/l$c;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/l$c$a;->a:Ljoa/zipper/editor/l$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/l$c$a;->a:Ljoa/zipper/editor/l$c;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ljoa/zipper/editor/l$c;->a(Ljoa/zipper/editor/l$c;Z)Z

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/l$c$a;->a:Ljoa/zipper/editor/l$c;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/AsyncTask;->cancel(Z)Z

    return-void
.end method
