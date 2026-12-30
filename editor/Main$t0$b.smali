.class Ljoa/zipper/editor/Main$t0$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$t0;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main$t0;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$t0;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$t0$b;->a:Ljoa/zipper/editor/Main$t0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$t0$b;->a:Ljoa/zipper/editor/Main$t0;

    iget-object v0, v0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 2
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/Main$t0$b;->a:Ljoa/zipper/editor/Main$t0;

    iget-object v0, v0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->F(Ljoa/zipper/editor/Main;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main$t0$b;->a:Ljoa/zipper/editor/Main$t0;

    iget-object v0, v0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageButton;->performClick()Z

    goto :goto_2c

    .line 4
    :cond_21
    iget-object v0, p0, Ljoa/zipper/editor/Main$t0$b;->a:Ljoa/zipper/editor/Main$t0;

    iget-object v0, v0, Ljoa/zipper/editor/Main$t0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageButton;->performClick()Z

    :goto_2c
    return-void
.end method
