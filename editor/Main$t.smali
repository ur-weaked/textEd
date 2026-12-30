.class Ljoa/zipper/editor/Main$t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Landroid/view/MenuItem;Landroid/view/Menu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/Menu;

.field final synthetic b:Landroid/view/MenuItem;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;Landroid/view/Menu;Landroid/view/MenuItem;)V
    .registers 4

    .line 1
    iput-object p2, p0, Ljoa/zipper/editor/Main$t;->a:Landroid/view/Menu;

    iput-object p3, p0, Ljoa/zipper/editor/Main$t;->b:Landroid/view/MenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$t;->a:Landroid/view/Menu;

    iget-object v0, p0, Ljoa/zipper/editor/Main$t;->b:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/view/Menu;->performIdentifierAction(II)Z

    return-void
.end method
