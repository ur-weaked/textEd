.class Ljoa/zipper/editor/Main$u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->z()V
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    packed-switch p2, :pswitch_data_60

    goto :goto_5f

    .line 1
    :pswitch_4
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->D(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-static {p1, p2}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)Z

    goto :goto_5f

    .line 2
    :pswitch_e
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->C(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_5f

    .line 3
    :pswitch_18
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->B(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_5f

    .line 4
    :pswitch_22
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->A(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_5f

    .line 5
    :pswitch_2c
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->z(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-static {p1, p2}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)Z

    goto :goto_5f

    .line 6
    :pswitch_36
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->y(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-static {p1, p2}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)Z

    goto :goto_5f

    .line 7
    :pswitch_40
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->x(Ljoa/zipper/editor/Main;)V

    goto :goto_5f

    .line 8
    :pswitch_46
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->p(Ljoa/zipper/editor/Main;)V

    goto :goto_5f

    .line 9
    :pswitch_4c
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->w(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_5f

    .line 10
    :pswitch_56
    iget-object p1, p0, Ljoa/zipper/editor/Main$u;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->u(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;

    move-result-object p2

    invoke-static {p1, p2}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)Z

    :goto_5f
    return-void

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_56
        :pswitch_4c
        :pswitch_46
        :pswitch_40
        :pswitch_36
        :pswitch_2c
        :pswitch_22
        :pswitch_18
        :pswitch_e
        :pswitch_4
    .end packed-switch
.end method
