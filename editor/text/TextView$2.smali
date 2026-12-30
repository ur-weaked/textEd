.class Ljoa/zipper/editor/text/TextView$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

.field final synthetic b:Ljoa/zipper/editor/text/TextView;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 1
    iget-object p4, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    invoke-static {p4}, Ljoa/zipper/editor/text/TextView;->m(Ljoa/zipper/editor/text/TextView;)Z

    move-result p4

    if-eqz p4, :cond_f

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView;Z)Z

    goto :goto_39

    :cond_f
    const/high16 p4, 0x80000

    if-ge p3, p4, :cond_24

    .line 3
    new-instance p4, Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    invoke-direct {p4}, Ljoa/zipper/editor/text/UndoBuffer$TextChange;-><init>()V

    iput-object p4, p0, Ljoa/zipper/editor/text/TextView$2;->a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    .line 4
    iput p2, p4, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    add-int/2addr p3, p2

    .line 5
    invoke-interface {p1, p2, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p4, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    goto :goto_39

    .line 6
    :cond_24
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/UndoBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->j(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/UndoBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    const/4 p1, 0x0

    .line 8
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    :goto_39
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    .line 1
    iget-object p3, p0, Ljoa/zipper/editor/text/TextView$2;->a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    if-eqz p3, :cond_5f

    const/high16 v0, 0x80000

    if-ge p4, v0, :cond_4a

    add-int/2addr p4, p2

    .line 2
    invoke-interface {p1, p2, p4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p3, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    iget p3, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    if-ne p2, p3, :cond_5c

    iget-object p1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    .line 4
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-gtz p1, :cond_27

    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    iget-object p1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_5c

    :cond_27
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    iget-object p2, p0, Ljoa/zipper/editor/text/TextView$2;->a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    iget-object p3, p2, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    iget-object p2, p2, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    .line 5
    invoke-static {p1, p3, p2}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5c

    .line 6
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/UndoBuffer;

    move-result-object p1

    iget-object p2, p0, Ljoa/zipper/editor/text/TextView$2;->a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/UndoBuffer;->push(Ljoa/zipper/editor/text/UndoBuffer$TextChange;)V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->j(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/UndoBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    goto :goto_5c

    .line 8
    :cond_4a
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/UndoBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->b:Ljoa/zipper/editor/text/TextView;

    invoke-static {p1}, Ljoa/zipper/editor/text/TextView;->j(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/UndoBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    :cond_5c
    :goto_5c
    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$2;->a:Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    :cond_5f
    return-void
.end method
