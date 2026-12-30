.class Ljoa/zipper/editor/Main$s0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->onCreate(Landroid/os/Bundle;)V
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$s0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$s0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->v(Ljoa/zipper/editor/Main;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$s0;->a:Ljoa/zipper/editor/Main;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Z)Z

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main$s0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0, p1}, Ljoa/zipper/editor/Main;->d(Ljoa/zipper/editor/Main;Ljava/lang/String;)V

    return-void
.end method
