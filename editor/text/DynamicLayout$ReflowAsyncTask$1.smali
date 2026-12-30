.class Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->a(Ljava/lang/Void;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;Ljoa/zipper/editor/Main;)V
    .registers 3

    .line 1
    iput-object p2, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask$1;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "chinyh"

    const-string v1, "invalidate"

    .line 1
    invoke-static {v0, v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask$1;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Ljoa/zipper/editor/Main;->h()Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method
