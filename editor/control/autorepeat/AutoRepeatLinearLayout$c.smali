.class Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field private final a:Landroid/view/View;

.field final synthetic b:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;Landroid/view/View;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;->b:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;->b:Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;

    invoke-static {v0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;->g(Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 2
    :try_start_7
    iget-object v1, p0, Ljoa/zipper/editor/control/autorepeat/AutoRepeatLinearLayout$c;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    .line 3
    monitor-exit v0

    return-void

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw v1
.end method
