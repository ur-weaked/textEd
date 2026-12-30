.class Ljoa/zipper/editor/control/FileSaveDialog$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/FileSaveDialog;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/FileSaveDialog;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/FileSaveDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog$a;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog$a;->a:Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-static {v0}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Ljoa/zipper/editor/control/FileSaveDialog;)V

    return-void
.end method
