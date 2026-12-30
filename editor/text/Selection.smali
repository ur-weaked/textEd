.class public Ljoa/zipper/editor/text/Selection;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/lang/Object;

.field public static final b:Ljava/lang/Object;

.field private static c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    sget-object v0, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    sput-object v0, Ljoa/zipper/editor/text/Selection;->a:Ljava/lang/Object;

    .line 2
    sget-object v0, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    sput-object v0, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 3
    sput-boolean v0, Ljoa/zipper/editor/text/Selection;->c:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;I)I
    .registers 4

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result p0

    .line 2
    invoke-virtual {p1, p0}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result p0

    .line 3
    invoke-virtual {p1, p0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v0

    mul-int p2, p2, v0

    if-gez p2, :cond_15

    .line 4
    invoke-virtual {p1, p0}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p0

    return p0

    .line 5
    :cond_15
    invoke-virtual {p1, p0}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result p2

    .line 6
    invoke-virtual {p1}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ne p0, p1, :cond_22

    return p2

    :cond_22
    add-int/lit8 p2, p2, -0x1

    return p2
.end method

.method private static a(Ljoa/zipper/editor/text/Layout;III)I
    .registers 6

    .line 7
    invoke-virtual {p0, p2}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 8
    invoke-virtual {p0, p3}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v1

    if-ne v0, v1, :cond_20

    .line 9
    invoke-virtual {p0, p2}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v0

    .line 10
    invoke-virtual {p0, p3}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result p0

    if-gez p1, :cond_1a

    cmpg-float p0, v0, p0

    if-gez p0, :cond_19

    return p2

    :cond_19
    return p3

    :cond_1a
    cmpl-float p0, v0, p0

    if-lez p0, :cond_1f

    return p2

    :cond_1f
    return p3

    .line 11
    :cond_20
    invoke-virtual {p0, p2}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 12
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result p0

    if-ne p0, p1, :cond_2f

    .line 13
    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 14
    :cond_2f
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public static extendDown(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 7

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v1

    .line 3
    invoke-virtual {p1}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_2c

    .line 4
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v2

    add-int/2addr v1, v3

    .line 5
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v4

    if-ne v2, v4, :cond_24

    .line 6
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v0

    .line 7
    invoke-virtual {p1, v1, v0}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    goto :goto_28

    .line 8
    :cond_24
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p1

    .line 9
    :goto_28
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    return v3

    .line 10
    :cond_2c
    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result p1

    if-eq v0, p1, :cond_39

    .line 11
    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result p1

    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    :cond_39
    return v3
.end method

.method public static extendLeft(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 4

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getOffsetToLeftOf(I)I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v0, :cond_e

    .line 3
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    :cond_e
    return v1
.end method

.method public static extendRight(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 4

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getOffsetToRightOf(I)I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v0, :cond_e

    .line 3
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    :cond_e
    return v1
.end method

.method public static final extendSelection(Landroid/text/Spannable;I)V
    .registers 4

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result v0

    if-eq v0, p1, :cond_f

    .line 2
    sget-object v0, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    const/16 v1, 0x22

    invoke-interface {p0, v0, p1, p1, v1}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_f
    return-void
.end method

.method public static final extendSelection(Landroid/text/Spannable;IZ)V
    .registers 4

    const/16 v0, 0x22

    if-eqz p2, :cond_12

    .line 3
    sget-object p2, Ljoa/zipper/editor/text/Selection;->a:Ljava/lang/Object;

    invoke-interface {p0, p2}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result p2

    if-eq p2, p1, :cond_1f

    .line 4
    sget-object p2, Ljoa/zipper/editor/text/Selection;->a:Ljava/lang/Object;

    invoke-interface {p0, p2, p1, p1, v0}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1f

    .line 5
    :cond_12
    sget-object p2, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    invoke-interface {p0, p2}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result p2

    if-eq p2, p1, :cond_1f

    .line 6
    sget-object p2, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    invoke-interface {p0, p2, p1, p1, v0}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method public static extendToLeftEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 3

    const/4 v0, -0x1

    .line 1
    invoke-static {p0, p1, v0}, Ljoa/zipper/editor/text/Selection;->a(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;I)I

    move-result p1

    .line 2
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    const/4 p0, 0x1

    return p0
.end method

.method public static extendToRightEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 3

    const/4 v0, 0x1

    .line 1
    invoke-static {p0, p1, v0}, Ljoa/zipper/editor/text/Selection;->a(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;I)I

    move-result p1

    .line 2
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    return v0
.end method

.method public static extendUp(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 7

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_27

    .line 3
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v3

    sub-int/2addr v1, v2

    .line 4
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v4

    if-ne v3, v4, :cond_1f

    .line 5
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v0

    .line 6
    invoke-virtual {p1, v1, v0}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    goto :goto_23

    .line 7
    :cond_1f
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p1

    .line 8
    :goto_23
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    return v2

    :cond_27
    if-eqz v0, :cond_2d

    const/4 p1, 0x0

    .line 9
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    :cond_2d
    return v2
.end method

.method public static final getSelectionEnd(Ljava/lang/CharSequence;)I
    .registers 2

    .line 1
    instance-of v0, p0, Landroid/text/Spanned;

    if-eqz v0, :cond_d

    .line 2
    check-cast p0, Landroid/text/Spanned;

    sget-object v0, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_d
    const/4 p0, -0x1

    return p0
.end method

.method public static final getSelectionStart(Ljava/lang/CharSequence;)I
    .registers 2

    .line 1
    instance-of v0, p0, Landroid/text/Spanned;

    if-eqz v0, :cond_d

    .line 2
    check-cast p0, Landroid/text/Spanned;

    sget-object v0, Ljoa/zipper/editor/text/Selection;->a:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_d
    const/4 p0, -0x1

    return p0
.end method

.method public static moveDown(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 7

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_21

    .line 3
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 4
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 5
    invoke-static {p0, v0}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    if-nez p1, :cond_20

    .line 6
    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result p0

    if-ne v0, p0, :cond_20

    const/4 p0, 0x0

    return p0

    :cond_20
    return v2

    .line 7
    :cond_21
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 8
    invoke-virtual {p1}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v3

    sub-int/2addr v3, v2

    if-ge v0, v3, :cond_48

    .line 9
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v3

    add-int/2addr v0, v2

    .line 10
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v4

    if-ne v3, v4, :cond_40

    .line 11
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    .line 12
    invoke-virtual {p1, v0, v1}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    goto :goto_44

    .line 13
    :cond_40
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p1

    .line 14
    :goto_44
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v2

    .line 15
    :cond_48
    sget-boolean p0, Ljoa/zipper/editor/text/Selection;->c:Z

    return p0
.end method

.method public static moveLeft(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 6

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_14

    const/4 v3, -0x1

    .line 3
    invoke-static {p1, v3, v0, v1}, Ljoa/zipper/editor/text/Selection;->a(Ljoa/zipper/editor/text/Layout;III)I

    move-result p1

    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v2

    .line 4
    :cond_14
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getOffsetToLeftOf(I)I

    move-result p1

    if-eq p1, v1, :cond_1e

    .line 5
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v2

    .line 6
    :cond_1e
    sget-boolean p0, Ljoa/zipper/editor/text/Selection;->c:Z

    return p0
.end method

.method public static moveRight(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 5

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_13

    .line 3
    invoke-static {p1, v2, v0, v1}, Ljoa/zipper/editor/text/Selection;->a(Ljoa/zipper/editor/text/Layout;III)I

    move-result p1

    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v2

    .line 4
    :cond_13
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getOffsetToRightOf(I)I

    move-result p1

    if-eq p1, v1, :cond_1d

    .line 5
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v2

    .line 6
    :cond_1d
    sget-boolean p0, Ljoa/zipper/editor/text/Selection;->c:Z

    return p0
.end method

.method public static moveToLeftEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 3

    const/4 v0, -0x1

    .line 1
    invoke-static {p0, p1, v0}, Ljoa/zipper/editor/text/Selection;->a(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;I)I

    move-result p1

    .line 2
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    const/4 p0, 0x1

    return p0
.end method

.method public static moveToRightEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 3

    const/4 v0, 0x1

    .line 1
    invoke-static {p0, p1, v0}, Ljoa/zipper/editor/text/Selection;->a(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;I)I

    move-result p1

    .line 2
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v0
.end method

.method public static moveUp(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z
    .registers 7

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_21

    .line 3
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 4
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 5
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    if-nez p1, :cond_20

    .line 6
    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result p0

    if-ne v0, p0, :cond_20

    const/4 p0, 0x0

    return p0

    :cond_20
    return v2

    .line 7
    :cond_21
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    if-lez v0, :cond_43

    .line 8
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v3

    sub-int/2addr v0, v2

    .line 9
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v4

    if-ne v3, v4, :cond_3b

    .line 10
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    .line 11
    invoke-virtual {p1, v0, v1}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    goto :goto_3f

    .line 12
    :cond_3b
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p1

    .line 13
    :goto_3f
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v2

    .line 14
    :cond_43
    sget-boolean p0, Ljoa/zipper/editor/text/Selection;->c:Z

    return p0
.end method

.method public static final removeSelection(Landroid/text/Spannable;)V
    .registers 2

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/Selection;->a:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    .line 2
    sget-object v0, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    return-void
.end method

.method public static final selectAll(Landroid/text/Spannable;)V
    .registers 3

    .line 1
    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    return-void
.end method

.method public static setDisableLostFocus(Z)V
    .registers 1

    .line 1
    sput-boolean p0, Ljoa/zipper/editor/text/Selection;->c:Z

    return-void
.end method

.method public static final setSelection(Landroid/text/Spannable;I)V
    .registers 2

    .line 7
    invoke-static {p0, p1, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    return-void
.end method

.method public static setSelection(Landroid/text/Spannable;II)V
    .registers 5

    if-lt p2, p1, :cond_32

    if-ltz p1, :cond_32

    if-ltz p2, :cond_32

    .line 1
    :try_start_6
    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result v0

    if-gt p1, v0, :cond_32

    invoke-interface {p0}, Landroid/text/Spannable;->length()I

    move-result v0

    if-le p2, v0, :cond_13

    goto :goto_32

    .line 2
    :cond_13
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 3
    invoke-static {p0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    if-ne v0, p1, :cond_1f

    if-eq v1, p2, :cond_32

    .line 4
    :cond_1f
    sget-object v0, Ljoa/zipper/editor/text/Selection;->a:Ljava/lang/Object;

    const/16 v1, 0x222

    invoke-interface {p0, v0, p1, p1, v1}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 5
    sget-object p1, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    const/16 v0, 0x22

    invoke-interface {p0, p1, p2, p2, v0}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_2d} :catch_2e

    goto :goto_32

    :catch_2e
    move-exception p0

    .line 6
    invoke-static {p0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_32
    :goto_32
    return-void
.end method
