.class Ljoa/zipper/editor/control/DraggableGridView$c$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/DraggableGridView$c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/DraggableGridView$c;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/DraggableGridView$c;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/DraggableGridView$c$a;->a:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1
    sget v0, Lj/b/a/b/a;->d:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_1e

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c$a;->a:Ljoa/zipper/editor/control/DraggableGridView$c;

    iget-object v0, v0, Ljoa/zipper/editor/control/DraggableGridView$c;->n:Ljoa/zipper/editor/control/DraggableGridView;

    const/16 v1, -0x32

    const/16 v2, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/widget/GridView;->smoothScrollBy(II)V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c$a;->a:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-static {v0}, Ljoa/zipper/editor/control/DraggableGridView$c;->a(Ljoa/zipper/editor/control/DraggableGridView$c;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/DraggableGridView$c$a;->a:Ljoa/zipper/editor/control/DraggableGridView$c;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/DraggableGridView$c;->d()V

    :cond_1e
    return-void
.end method
