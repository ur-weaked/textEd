.class Ljoa/zipper/editor/FileSelectorActivity$d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/FileSelectorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/FileSelectorActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/FileSelectorActivity;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$d;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$d;->a:Ljoa/zipper/editor/FileSelectorActivity;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/ListActivity;->setResult(ILandroid/content/Intent;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$d;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-virtual {p1}, Landroid/app/ListActivity;->finish()V

    return-void
.end method
