.class Ljoa/zipper/editor/t/b$d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/t/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Lj/b/a/a/d/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/t/b;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/t/b;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/t/b$d;->a:Ljoa/zipper/editor/t/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/t/b$d;->a:Ljoa/zipper/editor/t/b;

    invoke-static {p1}, Ljoa/zipper/editor/t/b;->e(Ljoa/zipper/editor/t/b;)Lj/b/a/a/d/a;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/t/b$d;->a:Ljoa/zipper/editor/t/b;

    invoke-static {p1}, Ljoa/zipper/editor/t/b;->f(Ljoa/zipper/editor/t/b;)V

    return-void
.end method
