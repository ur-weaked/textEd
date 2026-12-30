.class Ljoa/zipper/editor/Main$c1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Ljava/lang/String;ILjoa/zipper/editor/u/a;)V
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
    iput-object p2, p0, Ljoa/zipper/editor/Main$c1;->a:Ljoa/zipper/editor/u/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2
    instance-of p2, p1, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    if-eqz p2, :cond_2e

    .line 3
    check-cast p1, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 4
    invoke-virtual {p1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v0

    const/4 v0, 0x1

    .line 5
    invoke-virtual {p1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->b()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v0

    const/4 v0, 0x2

    .line 6
    invoke-virtual {p1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->c()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v0

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/Main$c1;->a:Ljoa/zipper/editor/u/a;

    invoke-interface {p1, p2}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V

    :cond_2e
    return-void
.end method
