.class Ljoa/zipper/editor/control/FileOpenDialog$e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/FileOpenDialog;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/FileOpenDialog;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$e;->a:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$e;->a:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->A(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$m;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$e;->a:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->A(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$m;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileOpenDialog$m;->b()V

    :cond_11
    return-void
.end method
