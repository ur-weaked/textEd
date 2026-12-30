.class Ljoa/zipper/editor/text/TextView$InputContentType;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "InputContentType"
.end annotation


# instance fields
.field a:I

.field b:Ljava/lang/String;

.field c:Ljava/lang/CharSequence;

.field d:I

.field e:Landroid/os/Bundle;

.field f:Ljoa/zipper/editor/text/TextView$OnEditorActionListener;

.field g:Z


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView$InputContentType;->a:I

    return-void
.end method
