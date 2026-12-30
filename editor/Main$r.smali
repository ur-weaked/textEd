.class Ljoa/zipper/editor/Main$r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/MenuItem;

.field final synthetic b:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;Landroid/view/MenuItem;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$r;->b:Ljoa/zipper/editor/Main;

    iput-object p2, p0, Ljoa/zipper/editor/Main$r;->a:Landroid/view/MenuItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$r;->b:Ljoa/zipper/editor/Main;

    iget-object v0, p0, Ljoa/zipper/editor/Main$r;->a:Landroid/view/MenuItem;

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/Main;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    return-void
.end method
