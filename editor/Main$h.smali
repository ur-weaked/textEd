.class Ljoa/zipper/editor/Main$h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/u/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/StringBuilder;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljoa/zipper/editor/u/a<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;Ljava/lang/String;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$h;->b:Ljoa/zipper/editor/Main;

    iput-object p2, p0, Ljoa/zipper/editor/Main$h;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/io/File;)V
    .registers 5

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$h;->b:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_26

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 3
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-static {p1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/Main$h;->b:Ljoa/zipper/editor/Main;

    iget-object v1, p0, Ljoa/zipper/editor/Main$h;->a:Ljava/lang/String;

    new-instance v2, Ljoa/zipper/editor/Main$h$a;

    invoke-direct {v2, p0, p1}, Ljoa/zipper/editor/Main$h$a;-><init>(Ljoa/zipper/editor/Main$h;Ljava/lang/String;)V

    invoke-static {v0, v1, p1, v2}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V

    :cond_26
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/Main$h;->a(Ljava/io/File;)V

    return-void
.end method
