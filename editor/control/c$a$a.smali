.class Ljoa/zipper/editor/control/c$a$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/c$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/c$a;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/c$a;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/c$a$a;->a:Ljoa/zipper/editor/control/c$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1
    :try_start_0
    iget-object v0, p0, Ljoa/zipper/editor/control/c$a$a;->a:Ljoa/zipper/editor/control/c$a;

    iget-object v0, v0, Ljoa/zipper/editor/control/c$a;->a:Ljoa/zipper/editor/control/c;

    invoke-virtual {v0}, Landroidx/fragment/app/DialogFragment;->dismissAllowingStateLoss()V
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_c

    :catch_8
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    :goto_c
    return-void
.end method
