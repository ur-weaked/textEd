.class Ljoa/zipper/editor/text/TextView$MenuHandler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuHandler"
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/text/TextView;


# direct methods
.method private constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$MenuHandler;->a:Ljoa/zipper/editor/text/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/TextView$1;)V
    .registers 3

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView$MenuHandler;-><init>(Ljoa/zipper/editor/text/TextView;)V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$MenuHandler;->a:Ljoa/zipper/editor/text/TextView;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1
.end method
