.class public Ljoa/zipper/editor/text/JotaTextWatcher;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field private a:Z

.field private b:Ljoa/zipper/editor/text/JotaDocumentWatcher;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/text/JotaDocumentWatcher;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/text/JotaTextWatcher;->a:Z

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/text/JotaTextWatcher;->b:Ljoa/zipper/editor/text/JotaDocumentWatcher;

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    const/4 p1, 0x1

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/JotaTextWatcher;->setChanged(Z)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public isChanged()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/JotaTextWatcher;->a:Z

    return v0
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public setChanged(Z)V
    .registers 3

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/JotaTextWatcher;->a:Z

    if-eq v0, p1, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 2
    :goto_7
    iput-boolean p1, p0, Ljoa/zipper/editor/text/JotaTextWatcher;->a:Z

    if-eqz v0, :cond_10

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/JotaTextWatcher;->b:Ljoa/zipper/editor/text/JotaDocumentWatcher;

    invoke-interface {p1}, Ljoa/zipper/editor/text/JotaDocumentWatcher;->onChanged()V

    :cond_10
    return-void
.end method
