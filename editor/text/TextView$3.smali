.class Ljoa/zipper/editor/text/TextView$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/text/TextView;->onKeyShortcut(ILandroid/view/KeyEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/text/TextView;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$3;->a:Ljoa/zipper/editor/text/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$3;->a:Ljoa/zipper/editor/text/TextView;

    const v1, 0x102001f

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    return-void
.end method
