.class Ljoa/zipper/editor/text/EditText$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/text/EditText;->onCreateContextMenu(Landroid/view/ContextMenu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/text/EditText;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/EditText;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/EditText$1;->a:Ljoa/zipper/editor/text/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1
    :try_start_0
    iget-object p1, p0, Ljoa/zipper/editor/text/EditText$1;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v0, p0, Ljoa/zipper/editor/text/EditText$1;->a:Ljoa/zipper/editor/text/EditText;

    invoke-static {v0}, Ljoa/zipper/editor/text/EditText;->a(Ljoa/zipper/editor/text/EditText;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception p1

    .line 2
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 3
    :goto_1a
    iget-object p1, p0, Ljoa/zipper/editor/text/EditText$1;->a:Ljoa/zipper/editor/text/EditText;

    invoke-static {p1}, Ljoa/zipper/editor/text/EditText;->b(Ljoa/zipper/editor/text/EditText;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/text/EditText$1;->a:Ljoa/zipper/editor/text/EditText;

    invoke-static {p1}, Ljoa/zipper/editor/text/EditText;->a(Ljoa/zipper/editor/text/EditText;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
