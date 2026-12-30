.class public Ljoa/zipper/editor/text/JotaTextKeyListener;
.super Landroid/text/method/TextKeyListener;
.source "SourceFile"


# static fields
.field private static a:[Landroid/text/method/TextKeyListener;

.field private static b:Z

.field private static c:I

.field private static final d:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Landroid/text/method/TextKeyListener$Capitalize;->values()[Landroid/text/method/TextKeyListener$Capitalize;

    move-result-object v0

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Landroid/text/method/TextKeyListener;

    sput-object v0, Ljoa/zipper/editor/text/JotaTextKeyListener;->a:[Landroid/text/method/TextKeyListener;

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Ljoa/zipper/editor/text/JotaTextKeyListener;->b:Z

    const/16 v0, 0x70

    .line 3
    sput v0, Ljoa/zipper/editor/text/JotaTextKeyListener;->c:I

    .line 4
    sget-boolean v0, Ljoa/zipper/editor/AbcTextEditor;->e:Z

    if-eqz v0, :cond_19

    const/16 v0, 0x800

    goto :goto_1b

    :cond_19
    const/high16 v0, 0x10000

    :goto_1b
    sput v0, Ljoa/zipper/editor/text/JotaTextKeyListener;->d:I

    return-void
.end method

.method public constructor <init>(Landroid/text/method/TextKeyListener$Capitalize;Z)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/text/method/TextKeyListener;-><init>(Landroid/text/method/TextKeyListener$Capitalize;Z)V

    return-void
.end method

.method public static getForwardDelKeycode()I
    .registers 1

    .line 1
    sget v0, Ljoa/zipper/editor/text/JotaTextKeyListener;->c:I

    return v0
.end method

.method public static getInstance(ZLandroid/text/method/TextKeyListener$Capitalize;)Landroid/text/method/TextKeyListener;
    .registers 5

    .line 1
    invoke-virtual {p1}, Landroid/text/method/TextKeyListener$Capitalize;->ordinal()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p0

    .line 2
    sget-object v1, Ljoa/zipper/editor/text/JotaTextKeyListener;->a:[Landroid/text/method/TextKeyListener;

    aget-object v2, v1, v0

    if-nez v2, :cond_14

    .line 3
    new-instance v2, Ljoa/zipper/editor/text/JotaTextKeyListener;

    invoke-direct {v2, p1, p0}, Ljoa/zipper/editor/text/JotaTextKeyListener;-><init>(Landroid/text/method/TextKeyListener$Capitalize;Z)V

    aput-object v2, v1, v0

    .line 4
    :cond_14
    sget-object p0, Ljoa/zipper/editor/text/JotaTextKeyListener;->a:[Landroid/text/method/TextKeyListener;

    aget-object p0, p0, v0

    return-object p0
.end method

.method public static final getMetaStateSelecting(Ljava/lang/CharSequence;)I
    .registers 2

    .line 1
    sget v0, Ljoa/zipper/editor/text/JotaTextKeyListener;->d:I

    invoke-static {p0, v0}, Landroid/text/method/MetaKeyKeyListener;->getMetaState(Ljava/lang/CharSequence;I)I

    move-result p0

    return p0
.end method

.method public static setAutoIndent(Z)V
    .registers 1

    .line 1
    sput-boolean p0, Ljoa/zipper/editor/text/JotaTextKeyListener;->b:Z

    return-void
.end method

.method public static setForwardDelKeycode(I)V
    .registers 1

    .line 1
    sput p0, Ljoa/zipper/editor/text/JotaTextKeyListener;->c:I

    return-void
.end method


# virtual methods
.method public forwardDelete(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 1
    invoke-static {p2}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p1

    .line 2
    invoke-static {p2}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result p3

    .line 3
    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 4
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-eq p4, p1, :cond_16

    .line 5
    invoke-interface {p2, p4, p1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    goto :goto_27

    .line 6
    :cond_16
    invoke-static {p2, p1}, Landroid/text/TextUtils;->getOffsetAfter(Ljava/lang/CharSequence;I)I

    move-result p3

    if-eq p3, p1, :cond_29

    .line 7
    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p4

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p4, p1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    :goto_27
    const/4 p1, 0x1

    goto :goto_2a

    :cond_29
    const/4 p1, 0x0

    :goto_2a
    if-eqz p1, :cond_2f

    .line 8
    invoke-static {p2}, Landroid/text/method/TextKeyListener;->adjustMetaAfterKeypress(Landroid/text/Spannable;)V

    :cond_2f
    return p1
.end method

.method public onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z
    .registers 14

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/text/method/TextKeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result v0

    .line 2
    sget-boolean v1, Ljoa/zipper/editor/text/JotaTextKeyListener;->b:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_5b

    const/16 v1, 0x42

    if-ne p3, v1, :cond_5b

    .line 3
    invoke-static {p2}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v1

    .line 4
    invoke-static {p2}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v3

    if-ne v1, v3, :cond_5b

    add-int/lit8 v4, v1, -0x2

    :goto_19
    if-ltz v4, :cond_26

    .line 5
    invoke-interface {p2, v4}, Landroid/text/Editable;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    if-eq v5, v6, :cond_26

    add-int/lit8 v4, v4, -0x1

    goto :goto_19

    :cond_26
    add-int/2addr v4, v2

    move v5, v4

    .line 6
    :goto_28
    invoke-interface {p2, v5}, Landroid/text/Editable;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    if-eq v6, v7, :cond_58

    invoke-interface {p2, v5}, Landroid/text/Editable;->charAt(I)C

    move-result v6

    const/16 v7, 0x9

    if-eq v6, v7, :cond_58

    invoke-interface {p2, v5}, Landroid/text/Editable;->charAt(I)C

    move-result v6

    const/16 v7, 0x3000

    if-ne v6, v7, :cond_41

    goto :goto_58

    :cond_41
    sub-int v6, v5, v4

    if-lez v6, :cond_5b

    .line 7
    new-array v7, v6, [C

    const/4 v8, 0x0

    .line 8
    invoke-interface {p2, v4, v5, v7, v8}, Landroid/text/Editable;->getChars(II[CI)V

    .line 9
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v7}, Ljava/lang/String;-><init>([C)V

    invoke-interface {p2, v1, v3, v4}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    add-int/2addr v1, v6

    .line 10
    invoke-static {p2, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    goto :goto_5b

    :cond_58
    :goto_58
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    .line 11
    :cond_5b
    :goto_5b
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xb

    if-ge v1, v3, :cond_71

    .line 12
    sget v1, Ljoa/zipper/editor/text/JotaTextKeyListener;->c:I

    if-ne p3, v1, :cond_71

    .line 13
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v1

    and-int/lit16 v1, v1, 0x200

    if-nez v1, :cond_71

    .line 14
    invoke-virtual {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/JotaTextKeyListener;->forwardDelete(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    return v2

    :cond_71
    return v0
.end method
