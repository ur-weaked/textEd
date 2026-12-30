.class Ljoa/zipper/editor/Main$n0$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$n0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/widget/EditText;

.field final synthetic b:Ljoa/zipper/editor/Main$n0;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$n0;Landroid/widget/EditText;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$n0$a;->b:Ljoa/zipper/editor/Main$n0;

    iput-object p2, p0, Ljoa/zipper/editor/Main$n0$a;->a:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$n0$a;->a:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2
    iget-object p2, p0, Ljoa/zipper/editor/Main$n0$a;->b:Ljoa/zipper/editor/Main$n0;

    invoke-static {p2, p1}, Ljoa/zipper/editor/Main$n0;->a(Ljoa/zipper/editor/Main$n0;Ljava/lang/String;)V

    return-void
.end method
