.class Ljoa/zipper/editor/text/TextView$InsertionPointCursorController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController$1;->a:Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController$1;->a:Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;->hide()V

    return-void
.end method
