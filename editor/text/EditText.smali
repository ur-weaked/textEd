.class public Ljoa/zipper/editor/text/EditText;
.super Ljoa/zipper/editor/text/TextView;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/EditText$ShortcutListener;
    }
.end annotation


# instance fields
.field private A1:Ljava/lang/String;

.field private B1:Ljava/lang/String;

.field protected C1:Z

.field private D1:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private E1:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private y1:Ljoa/zipper/editor/text/JotaTextWatcher;

.field private z1:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljoa/zipper/editor/text/EditText$ShortcutListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/text/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/EditText;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const v0, 0x101006e

    .line 3
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 4
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/EditText;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 5
    invoke-direct {p0, p1, p2, p3}, Ljoa/zipper/editor/text/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p2, "UTF-8"

    .line 6
    iput-object p2, p0, Ljoa/zipper/editor/text/EditText;->A1:Ljava/lang/String;

    const-string p2, ""

    .line 7
    iput-object p2, p0, Ljoa/zipper/editor/text/EditText;->B1:Ljava/lang/String;

    const/4 p2, 0x0

    .line 8
    iput-boolean p2, p0, Ljoa/zipper/editor/text/EditText;->C1:Z

    .line 9
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Ljoa/zipper/editor/text/EditText;->D1:Ljava/util/ArrayList;

    .line 10
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Ljoa/zipper/editor/text/EditText;->E1:Ljava/util/ArrayList;

    .line 11
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/EditText;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/text/EditText;)Ljava/util/ArrayList;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/text/EditText;->D1:Ljava/util/ArrayList;

    return-object p0
.end method

.method private a(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 3
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 4
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->setFastScrollEnabled(Z)V

    .line 5
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070051

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setCaretThick(F)V

    .line 6
    invoke-static {}, Ljoa/zipper/editor/text/JotaEditableFactory;->getInstance()Landroid/text/Editable$Factory;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setEditableFactory(Landroid/text/Editable$Factory;)V

    .line 7
    sget-boolean p1, Ljoa/zipper/editor/AbcTextEditor;->e:Z

    if-eqz p1, :cond_2a

    const p1, 0x12000006

    .line 8
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setImeOptions(I)V

    goto :goto_30

    :cond_2a
    const p1, -0x6ffffffa

    .line 9
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setImeOptions(I)V

    :goto_30
    return-void
.end method

.method private a(I)Z
    .registers 4

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/text/EditText;->z1:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/text/EditText$ShortcutListener;

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_56

    goto :goto_55

    .line 11
    :pswitch_d
    invoke-static {}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getForwardDelKeycode()I

    move-result p1

    .line 12
    new-instance v0, Landroid/view/KeyEvent;

    invoke-direct {v0, v1, p1}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Ljoa/zipper/editor/text/TextView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 13
    :pswitch_1b
    invoke-virtual {p0}, Landroid/view/View;->showContextMenu()Z

    const/4 p1, 0x1

    return p1

    .line 14
    :pswitch_20
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->centerCursor()Z

    move-result p1

    return p1

    .line 15
    :pswitch_25
    new-instance p1, Landroid/view/KeyEvent;

    const/16 v0, 0x43

    invoke-direct {p1, v1, v0}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Ljoa/zipper/editor/text/TextView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 16
    :pswitch_31
    new-instance p1, Landroid/view/KeyEvent;

    const/16 v0, 0x3d

    invoke-direct {p1, v1, v0}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Ljoa/zipper/editor/text/TextView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 17
    :pswitch_3d
    new-instance p1, Landroid/view/KeyEvent;

    const/16 v0, 0x42

    invoke-direct {p1, v1, v0}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Ljoa/zipper/editor/text/TextView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :pswitch_49
    if-eqz v0, :cond_55

    .line 18
    invoke-interface {v0, p1}, Ljoa/zipper/editor/text/EditText$ShortcutListener;->onCommand(I)Z

    move-result p1

    return p1

    .line 19
    :pswitch_50
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->doCommand(I)Z

    move-result p1

    return p1

    :cond_55
    :goto_55
    return v1

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_49
        :pswitch_49
        :pswitch_3d
        :pswitch_31
        :pswitch_25
        :pswitch_20
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_50
        :pswitch_1b
        :pswitch_49
        :pswitch_d
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_50
        :pswitch_50
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_49
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_49
        :pswitch_49
        :pswitch_50
        :pswitch_49
    .end packed-switch
.end method

.method static synthetic b(Ljoa/zipper/editor/text/EditText;)Ljava/util/ArrayList;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/text/EditText;->E1:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public doFunction(I)Z
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/EditText;->a(I)Z

    move-result p1

    return p1
.end method

.method public extendSelection(I)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    return-void
.end method

.method protected getDefaultEditable()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method protected getDefaultMovementMethod()Ljoa/zipper/editor/text/MovementMethod;
    .registers 2

    .line 1
    invoke-static {}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->getInstance()Ljoa/zipper/editor/text/MovementMethod;

    move-result-object v0

    return-object v0
.end method

.method public getEncoding()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditText;->A1:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditText;->B1:Ljava/lang/String;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .registers 4

    .line 1
    :try_start_0
    invoke-virtual {p0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 2
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_23

    :catch_9
    move-exception v0

    .line 3
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 4
    new-instance v0, Ljoa/zipper/editor/v/a$a;

    sget-object v1, Ljoa/zipper/editor/v/a$b;->a:Ljoa/zipper/editor/v/a$b;

    const v2, 0x7f0e0107

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljoa/zipper/editor/v/a$a;-><init>(Ljoa/zipper/editor/v/a$b;Ljava/lang/Object;)V

    invoke-static {v0}, Ljoa/zipper/editor/v/a;->a(Ljoa/zipper/editor/v/a$a;)V

    .line 5
    invoke-static {}, Lj/b/a/d/g;->a()V

    const-string v0, ""

    :goto_23
    return-object v0
.end method

.method public getText()Landroid/text/Editable;
    .registers 2

    .line 2
    invoke-super {p0}, Ljoa/zipper/editor/text/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Editable;

    return-object v0
.end method

.method public bridge synthetic getText()Ljava/lang/CharSequence;
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    return-object v0
.end method

.method public hide()V
    .registers 2

    const/16 v0, 0x8

    .line 1
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public isChanged()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditText;->y1:Ljoa/zipper/editor/text/JotaTextWatcher;

    if-eqz v0, :cond_9

    .line 2
    invoke-virtual {v0}, Ljoa/zipper/editor/text/JotaTextWatcher;->isChanged()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public isReadOnlyMode()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/EditText;->C1:Z

    return v0
.end method

.method protected onCreateContextMenu(Landroid/view/ContextMenu;)V
    .registers 6

    .line 1
    invoke-super {p0, p1}, Ljoa/zipper/editor/text/TextView;->onCreateContextMenu(Landroid/view/ContextMenu;)V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/EditText;->D1:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/EditText;->E1:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4
    invoke-interface {p1}, Landroid/view/ContextMenu;->size()I

    move-result v0

    if-gtz v0, :cond_14

    return-void

    :cond_14
    const/4 v0, 0x0

    .line 5
    :goto_15
    invoke-interface {p1}, Landroid/view/ContextMenu;->size()I

    move-result v1

    if-ge v0, v1, :cond_3c

    .line 6
    invoke-interface {p1, v0}, Landroid/view/ContextMenu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 7
    iget-object v2, p0, Ljoa/zipper/editor/text/EditText;->D1:Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/view/MenuItem;->getItemId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    iget-object v2, p0, Ljoa/zipper/editor/text/EditText;->E1:Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 9
    :cond_3c
    invoke-interface {p1}, Landroid/view/ContextMenu;->clear()V

    .line 10
    invoke-interface {p1}, Landroid/view/ContextMenu;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/text/EditText;->E1:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->D:Ljoa/zipper/editor/j;

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    const v2, 0x7f0e0061

    .line 13
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljoa/zipper/editor/text/EditText$1;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/text/EditText$1;-><init>(Ljoa/zipper/editor/text/EditText;)V

    .line 14
    invoke-interface {v0, v1, p1, v2}, Ljoa/zipper/editor/j;->a(Ljava/lang/String;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public selectAll()V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Ljoa/zipper/editor/text/Selection;->selectAll(Landroid/text/Spannable;)V

    return-void
.end method

.method public setAutoIndent(Z)V
    .registers 2

    .line 1
    invoke-static {p1}, Ljoa/zipper/editor/text/JotaTextKeyListener;->setAutoIndent(Z)V

    return-void
.end method

.method public setChanged(Z)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/EditText;->y1:Ljoa/zipper/editor/text/JotaTextWatcher;

    if-eqz v0, :cond_7

    .line 2
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/JotaTextWatcher;->setChanged(Z)V

    .line 3
    :cond_7
    invoke-super {p0, p1}, Ljoa/zipper/editor/text/TextView;->setChanged(Z)V

    return-void
.end method

.method public setCtrlPreIme(Z)V
    .registers 2

    return-void
.end method

.method public setDocumentChangedListener(Ljoa/zipper/editor/text/JotaDocumentWatcher;)V
    .registers 3

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/JotaTextWatcher;

    invoke-direct {v0, p1}, Ljoa/zipper/editor/text/JotaTextWatcher;-><init>(Ljoa/zipper/editor/text/JotaDocumentWatcher;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/EditText;->y1:Ljoa/zipper/editor/text/JotaTextWatcher;

    .line 2
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method public setDpadCenterFunction(I)V
    .registers 2

    return-void
.end method

.method public setEllipsize(Ljoa/zipper/editor/text/TextUtils$TruncateAt;)V
    .registers 3

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-eq p1, v0, :cond_8

    .line 2
    invoke-super {p0, p1}, Ljoa/zipper/editor/text/TextView;->setEllipsize(Ljoa/zipper/editor/text/TextUtils$TruncateAt;)V

    return-void

    .line 3
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "EditText cannot use the ellipsize mode TextUtils.TruncateAt.MARQUEE"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/EditText;->A1:Ljava/lang/String;

    return-void
.end method

.method public setKeycodes(III)V
    .registers 4

    .line 1
    invoke-static {p1}, Ljoa/zipper/editor/text/JotaTextKeyListener;->setForwardDelKeycode(I)V

    .line 2
    invoke-static {p2, p3}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->setHomeEndKeycode(II)V

    return-void
.end method

.method public setMainAct(Ljoa/zipper/editor/j;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->D:Ljoa/zipper/editor/j;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/EditText;->B1:Ljava/lang/String;

    return-void
.end method

.method public setReadOnly()V
    .registers 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/EditText;->C1:Z

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 3
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0}, Lj/b/a/d/d;->a(Landroid/content/Context;Landroid/view/View;)V

    :cond_17
    return-void
.end method

.method public setSelection(I)V
    .registers 3

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void
.end method

.method public setSelection(II)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->length()I

    move-result v0

    if-gt p1, v0, :cond_14

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->length()I

    move-result v0

    if-le p2, v0, :cond_d

    goto :goto_14

    .line 2
    :cond_d
    invoke-virtual {p0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0, p1, p2}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    :cond_14
    :goto_14
    return-void
.end method

.method public setShortcutListener(Ljoa/zipper/editor/text/EditText$ShortcutListener;)V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/EditText;->z1:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public setShortcutMetaKey(II)V
    .registers 3

    .line 1
    invoke-static {p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->setCtrlKey(I)V

    return-void
.end method

.method public setShortcutSettings(Ljava/util/HashMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V
    .registers 3

    .line 1
    sget-object p2, Ljoa/zipper/editor/text/TextView$BufferType;->c:Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-super {p0, p1, p2}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    return-void
.end method

.method public setText2(Ljava/lang/CharSequence;)V
    .registers 4

    .line 1
    :try_start_0
    invoke-super {p0, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_1c

    :catch_4
    move-exception p1

    .line 2
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 3
    new-instance p1, Ljoa/zipper/editor/v/a$a;

    sget-object v0, Ljoa/zipper/editor/v/a$b;->a:Ljoa/zipper/editor/v/a$b;

    const v1, 0x7f0e0107

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljoa/zipper/editor/v/a$a;-><init>(Ljoa/zipper/editor/v/a$b;Ljava/lang/Object;)V

    invoke-static {p1}, Ljoa/zipper/editor/v/a;->a(Ljoa/zipper/editor/v/a$a;)V

    .line 4
    invoke-static {}, Lj/b/a/d/g;->a()V

    :goto_1c
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public setUseVolumeKey(Z)V
    .registers 2

    .line 1
    invoke-static {p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->setUseVolumeKey(Z)V

    return-void
.end method

.method public setWriteable()V
    .registers 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/EditText;->C1:Z

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 3
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    return-void
.end method

.method public show()V
    .registers 2

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
