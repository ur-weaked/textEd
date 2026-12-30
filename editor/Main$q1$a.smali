.class Ljoa/zipper/editor/Main$q1$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$q1;->a(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroidx/appcompat/view/ActionMode;

.field final synthetic b:Landroid/view/MenuItem;

.field final synthetic c:Ljoa/zipper/editor/Main$q1;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$q1;Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$q1$a;->c:Ljoa/zipper/editor/Main$q1;

    iput-object p2, p0, Ljoa/zipper/editor/Main$q1$a;->a:Landroidx/appcompat/view/ActionMode;

    iput-object p3, p0, Ljoa/zipper/editor/Main$q1$a;->b:Landroid/view/MenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$q1$a;->c:Ljoa/zipper/editor/Main$q1;

    iget-object v0, p0, Ljoa/zipper/editor/Main$q1$a;->a:Landroidx/appcompat/view/ActionMode;

    iget-object v1, p0, Ljoa/zipper/editor/Main$q1$a;->b:Landroid/view/MenuItem;

    invoke-virtual {p1, v0, v1}, Ljoa/zipper/editor/Main$q1;->onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z

    return-void
.end method
