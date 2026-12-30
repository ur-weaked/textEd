.class Ljoa/zipper/editor/Main$d0$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$d0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main$d0;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$d0;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$d0$b;->a:Ljoa/zipper/editor/Main$d0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1
    check-cast p1, Ljoa/zipper/editor/control/SkinSelectListDialog;

    .line 2
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main$d0$b;->a:Ljoa/zipper/editor/Main$d0;

    iget-object v0, v0, Ljoa/zipper/editor/Main$d0;->b:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->u(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    return-void
.end method
