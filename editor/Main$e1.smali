.class Ljoa/zipper/editor/Main$e1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/u/a;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;Ljoa/zipper/editor/u/a;)V
    .registers 3

    .line 1
    iput-object p2, p0, Ljoa/zipper/editor/Main$e1;->a:Ljoa/zipper/editor/u/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2
    instance-of p2, p1, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    if-eqz p2, :cond_18

    .line 3
    check-cast p1, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 4
    invoke-virtual {p1}, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;->a()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v0

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/Main$e1;->a:Ljoa/zipper/editor/u/a;

    invoke-interface {p1, p2}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V

    :cond_18
    return-void
.end method
