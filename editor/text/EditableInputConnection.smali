.class public Ljoa/zipper/editor/text/EditableInputConnection;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "SourceFile"


# instance fields
.field private final a:Ljoa/zipper/editor/text/TextView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const-class v0, Ljoa/zipper/editor/text/EditableInputConnection;

    return-void
.end method

.method public constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 3

    const/4 v0, 0x1

    .line 1
    invoke-direct {p0, p1, v0}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    return-void
.end method


# virtual methods
.method public beginBatchEdit()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->beginBatchEdit()V

    const/4 v0, 0x1

    return v0
.end method

.method public clearMetaKeyStates(I)Z
    .registers 5

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/EditableInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p1, 0x0

    return p1

    .line 2
    :cond_8
    iget-object v1, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getKeyListener()Landroid/text/method/KeyListener;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 3
    :try_start_10
    iget-object v2, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-interface {v1, v2, v0, p1}, Landroid/text/method/KeyListener;->clearMetaKeyState(Landroid/view/View;Landroid/text/Editable;I)V
    :try_end_15
    .catch Ljava/lang/AbstractMethodError; {:try_start_10 .. :try_end_15} :catch_15

    :catch_15
    :cond_15
    const/4 p1, 0x1

    return p1
.end method

.method public commitCompletion(Landroid/view/inputmethod/CompletionInfo;)Z
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->beginBatchEdit()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/TextView;->onCommitCompletion(Landroid/view/inputmethod/CompletionInfo;)V

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    const/4 p1, 0x1

    return p1
.end method

.method public commitText(Ljava/lang/CharSequence;I)Z
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    if-nez v0, :cond_9

    .line 2
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    move-result p1

    return p1

    .line 3
    :cond_9
    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getError()Ljava/lang/CharSequence;

    move-result-object v0

    .line 4
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    move-result p1

    .line 5
    iget-object p2, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p2}, Ljoa/zipper/editor/text/TextView;->getError()Ljava/lang/CharSequence;

    move-result-object p2

    if-eqz p2, :cond_21

    if-ne v0, p2, :cond_21

    .line 6
    iget-object p2, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v0}, Ljoa/zipper/editor/text/TextView;->setError(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V

    :cond_21
    return p1
.end method

.method public endBatchEdit()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    const/4 v0, 0x1

    return v0
.end method

.method public getEditable()Landroid/text/Editable;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    if-eqz v0, :cond_9

    .line 2
    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    if-eqz v0, :cond_33

    .line 2
    new-instance v0, Landroid/view/inputmethod/ExtractedText;

    invoke-direct {v0}, Landroid/view/inputmethod/ExtractedText;-><init>()V

    .line 3
    :try_start_9
    iget-object v1, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v1, p1, v0}, Ljoa/zipper/editor/text/TextView;->extractText(Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)Z

    move-result v1

    if-eqz v1, :cond_33

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_1a

    .line 4
    iget-object p2, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p2, p1}, Ljoa/zipper/editor/text/TextView;->setExtracting(Landroid/view/inputmethod/ExtractedTextRequest;)V
    :try_end_1a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_9 .. :try_end_1a} :catch_1b

    :cond_1a
    return-object v0

    :catch_1b
    move-exception p1

    .line 5
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 6
    new-instance p1, Ljoa/zipper/editor/v/a$a;

    sget-object p2, Ljoa/zipper/editor/v/a$b;->a:Ljoa/zipper/editor/v/a$b;

    const v0, 0x7f0e0107

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Ljoa/zipper/editor/v/a$a;-><init>(Ljoa/zipper/editor/v/a$b;Ljava/lang/Object;)V

    invoke-static {p1}, Ljoa/zipper/editor/v/a;->a(Ljoa/zipper/editor/v/a$a;)V

    .line 7
    invoke-static {}, Lj/b/a/d/g;->a()V

    :cond_33
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTextAfterCursor(II)Ljava/lang/CharSequence;
    .registers 3

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->getTextAfterCursor(II)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public getTextBeforeCursor(II)Ljava/lang/CharSequence;
    .registers 3

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public performContextMenuAction(I)Z
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->beginBatchEdit()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    const/4 p1, 0x1

    return p1
.end method

.method public performEditorAction(I)Z
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/TextView;->onEditorAction(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public performPrivateCommand(Ljava/lang/String;Landroid/os/Bundle;)Z
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditableInputConnection;->a:Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0, p1, p2}, Ljoa/zipper/editor/text/TextView;->onPrivateIMECommand(Ljava/lang/String;Landroid/os/Bundle;)Z

    const/4 p1, 0x1

    return p1
.end method
