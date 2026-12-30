.class Ljoa/zipper/editor/Main$m0;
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
    iput-object p1, p0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    const v1, 0x7f0e00cf

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    const v3, 0x7f0e00e9

    .line 2
    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    const v4, 0x7f0e00ea

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    const v5, 0x104000a

    .line 3
    invoke-virtual {v4, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    const/high16 v6, 0x1040000

    .line 4
    invoke-virtual {v5, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljoa/zipper/editor/Main$m0$a;

    invoke-direct {v6, p0}, Ljoa/zipper/editor/Main$m0$a;-><init>(Ljoa/zipper/editor/Main$m0;)V

    .line 5
    invoke-virtual/range {v0 .. v6}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lj/b/a/a/d/a;)V

    return-void
.end method
