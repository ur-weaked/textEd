.class Ljoa/zipper/editor/Main$d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Landroid/content/Intent;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Intent;

.field final synthetic b:Z

.field final synthetic c:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;Landroid/content/Intent;Z)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$d;->c:Ljoa/zipper/editor/Main;

    iput-object p2, p0, Ljoa/zipper/editor/Main$d;->a:Landroid/content/Intent;

    iput-boolean p3, p0, Ljoa/zipper/editor/Main$d;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$d;->c:Ljoa/zipper/editor/Main;

    iget-object v1, p0, Ljoa/zipper/editor/Main$d;->a:Landroid/content/Intent;

    iget-boolean v2, p0, Ljoa/zipper/editor/Main$d;->b:Z

    invoke-static {v0, v1, v2}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Landroid/content/Intent;Z)V

    return-void
.end method
