.class Ljoa/zipper/editor/FileSelectorActivity$f$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/FileSelectorActivity$f;->a(Ljava/lang/Void;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/FileSelectorActivity$f;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/FileSelectorActivity$f;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$f$b;->a:Ljoa/zipper/editor/FileSelectorActivity$f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f$b;->a:Ljoa/zipper/editor/FileSelectorActivity$f;

    invoke-static {v0}, Ljoa/zipper/editor/FileSelectorActivity$f;->a(Ljoa/zipper/editor/FileSelectorActivity$f;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 2
    :cond_9
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$f$b;->a:Ljoa/zipper/editor/FileSelectorActivity$f;

    iget-object v0, v0, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-virtual {v0}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$f$b;->a:Ljoa/zipper/editor/FileSelectorActivity$f;

    iget-object v1, v1, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v1}, Ljoa/zipper/editor/FileSelectorActivity;->f(Ljoa/zipper/editor/FileSelectorActivity;)I

    move-result v1

    if-gez v1, :cond_1d

    const/4 v1, 0x0

    goto :goto_25

    :cond_1d
    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$f$b;->a:Ljoa/zipper/editor/FileSelectorActivity$f;

    iget-object v1, v1, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v1}, Ljoa/zipper/editor/FileSelectorActivity;->f(Ljoa/zipper/editor/FileSelectorActivity;)I

    move-result v1

    :goto_25
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity$f$b;->a:Ljoa/zipper/editor/FileSelectorActivity$f;

    iget-object v2, v2, Ljoa/zipper/editor/FileSelectorActivity$f;->e:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v2}, Ljoa/zipper/editor/FileSelectorActivity;->g(Ljoa/zipper/editor/FileSelectorActivity;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    return-void
.end method
