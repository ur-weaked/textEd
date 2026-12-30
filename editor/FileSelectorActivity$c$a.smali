.class Ljoa/zipper/editor/FileSelectorActivity$c$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/FileSelectorActivity$c;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/FileSelectorActivity$c;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/FileSelectorActivity$c;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$c$a;->a:Ljoa/zipper/editor/FileSelectorActivity$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$c$a;->a:Ljoa/zipper/editor/FileSelectorActivity$c;

    iget-object p1, p1, Ljoa/zipper/editor/FileSelectorActivity$c;->a:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p1}, Ljoa/zipper/editor/FileSelectorActivity;->j(Ljoa/zipper/editor/FileSelectorActivity;)V

    return-void
.end method
