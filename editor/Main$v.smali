.class Ljoa/zipper/editor/Main$v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->y()V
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$v;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const/4 p1, 0x2

    if-eqz p2, :cond_46

    const/4 v0, 0x1

    if-eq p2, v0, :cond_3a

    const/4 v0, 0x4

    if-eq p2, p1, :cond_30

    const/4 p1, 0x3

    if-eq p2, p1, :cond_26

    const/4 p1, 0x5

    if-eq p2, v0, :cond_1c

    if-eq p2, p1, :cond_12

    goto :goto_4f

    .line 1
    :cond_12
    iget-object p1, p0, Ljoa/zipper/editor/Main$v;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->E(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_4f

    .line 2
    :cond_1c
    iget-object p2, p0, Ljoa/zipper/editor/Main$v;->a:Ljoa/zipper/editor/Main;

    invoke-static {p2}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto :goto_4f

    .line 3
    :cond_26
    iget-object p2, p0, Ljoa/zipper/editor/Main$v;->a:Ljoa/zipper/editor/Main;

    invoke-static {p2}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto :goto_4f

    .line 4
    :cond_30
    iget-object p1, p0, Ljoa/zipper/editor/Main$v;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto :goto_4f

    .line 5
    :cond_3a
    iget-object p1, p0, Ljoa/zipper/editor/Main$v;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p1

    const/16 p2, 0xf

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto :goto_4f

    .line 6
    :cond_46
    iget-object p2, p0, Ljoa/zipper/editor/Main$v;->a:Ljoa/zipper/editor/Main;

    invoke-static {p2}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    :goto_4f
    return-void
.end method
