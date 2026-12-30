.class Ljoa/zipper/editor/Main$q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/Main;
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$q0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$q0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->t(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->c:Landroid/content/Intent;

    invoke-static {v0, v1}, Ljoa/zipper/editor/Main;->b(Ljoa/zipper/editor/Main;Landroid/content/Intent;)V

    return-void
.end method
