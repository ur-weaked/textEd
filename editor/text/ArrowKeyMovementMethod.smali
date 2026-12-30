.class public Ljoa/zipper/editor/text/ArrowKeyMovementMethod;
.super Ljoa/zipper/editor/text/BaseMovementMethod;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;,
        Ljoa/zipper/editor/text/ArrowKeyMovementMethod$DoubleTapState;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "ArrowKeyMovementMethod"

.field private static b:I = 0x0

.field private static c:Z = true

.field private static d:Ljava/lang/reflect/Method; = null

.field private static final e:Ljava/lang/Object;

.field private static f:Ljoa/zipper/editor/text/ArrowKeyMovementMethod; = null

.field private static g:I = 0x7a

.field private static h:I = 0x7b

.field private static i:I = 0x5c

.field private static j:I = 0x5d

.field private static k:I = 0x1000


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/BaseMovementMethod;-><init>()V

    return-void
.end method

.method private a(IILjoa/zipper/editor/text/TextView;)I
    .registers 7

    .line 19
    invoke-virtual {p3}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    .line 20
    invoke-virtual {p3}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v0

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    if-gez p1, :cond_f

    const/4 p1, 0x0

    goto :goto_25

    .line 21
    :cond_f
    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p3}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    if-lt p1, v1, :cond_25

    .line 22
    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p3}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingRight()I

    move-result v1

    sub-int/2addr p1, v1

    add-int/lit8 p1, p1, -0x1

    :cond_25
    :goto_25
    if-gez p2, :cond_29

    const/4 p2, 0x0

    goto :goto_3f

    .line 23
    :cond_29
    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p3}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    if-lt p2, v0, :cond_3f

    .line 24
    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result p2

    invoke-virtual {p3}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v0

    sub-int/2addr p2, v0

    add-int/lit8 p2, p2, -0x1

    .line 25
    :cond_3f
    :goto_3f
    invoke-virtual {p3}, Landroid/view/View;->getScrollX()I

    move-result v0

    add-int/2addr p1, v0

    .line 26
    invoke-virtual {p3}, Landroid/view/View;->getScrollY()I

    move-result v0

    add-int/2addr p2, v0

    .line 27
    invoke-virtual {p3}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p3

    .line 28
    invoke-virtual {p3, p2}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result p2

    int-to-float p1, p1

    .line 29
    invoke-virtual {p3, p2, p1}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1
.end method

.method private static a(Ljava/lang/CharSequence;I)I
    .registers 7

    .line 54
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt v0, p1, :cond_7

    return p1

    .line 55
    :cond_7
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character$UnicodeBlock;->of(C)Ljava/lang/Character$UnicodeBlock;

    move-result-object v1

    :goto_f
    if-ge p1, v0, :cond_3c

    .line 56
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 57
    invoke-static {v2}, Ljava/lang/Character$UnicodeBlock;->of(C)Ljava/lang/Character$UnicodeBlock;

    move-result-object v3

    .line 58
    sget-object v4, Ljava/lang/Character$UnicodeBlock;->BASIC_LATIN:Ljava/lang/Character$UnicodeBlock;

    if-ne v1, v4, :cond_36

    .line 59
    invoke-static {v2}, Ljava/lang/Character;->getType(C)I

    move-result v3

    const/16 v4, 0x27

    if-eq v2, v4, :cond_39

    const/4 v2, 0x1

    if-eq v3, v2, :cond_39

    const/4 v2, 0x2

    if-eq v3, v2, :cond_39

    const/4 v2, 0x3

    if-eq v3, v2, :cond_39

    const/4 v2, 0x4

    if-eq v3, v2, :cond_39

    const/16 v2, 0x9

    if-eq v3, v2, :cond_39

    goto :goto_3c

    :cond_36
    if-eq v1, v3, :cond_39

    goto :goto_3c

    :cond_39
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    :cond_3c
    :goto_3c
    return p1
.end method

.method private static a(Ljava/lang/CharSequence;II)Z
    .registers 6

    .line 50
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 51
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljava/lang/CharSequence;I)I

    move-result p1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_c

    return v1

    .line 52
    :cond_c
    invoke-static {p0, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljava/lang/CharSequence;I)I

    move-result v2

    if-ne v0, v2, :cond_19

    .line 53
    invoke-static {p0, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljava/lang/CharSequence;I)I

    move-result p0

    if-ne p1, p0, :cond_19

    const/4 v1, 0x1

    :cond_19
    return v1
.end method

.method private a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z
    .registers 8

    const/4 v0, 0x1

    .line 3
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_11

    .line 4
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v1, 0x1

    :goto_12
    const/4 v3, 0x2

    .line 5
    invoke-static {p2, v3}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v3

    if-ne v3, v0, :cond_1b

    const/4 v3, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v3, 0x0

    .line 6
    :goto_1c
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v4

    if-eqz v1, :cond_2d

    if-eqz v3, :cond_28

    .line 7
    invoke-virtual {p1, v2, v0}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return v0

    .line 8
    :cond_28
    invoke-static {p2, v4}, Ljoa/zipper/editor/text/Selection;->extendDown(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    :cond_2d
    if-eqz v3, :cond_33

    .line 9
    invoke-virtual {p1, v2, v2}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return v0

    .line 10
    :cond_33
    invoke-static {p2, v4}, Ljoa/zipper/editor/text/Selection;->moveDown(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z
    .registers 7

    .line 30
    sget v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->i:I

    const/4 v1, 0x0

    if-ne p3, v0, :cond_b

    .line 31
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->f(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z

    move-result p1

    :goto_9
    or-int/2addr v1, p1

    goto :goto_5e

    .line 32
    :cond_b
    sget v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->j:I

    if-ne p3, v0, :cond_14

    .line 33
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z

    move-result p1

    goto :goto_9

    .line 34
    :cond_14
    sget v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->g:I

    if-ne p3, v0, :cond_1d

    .line 35
    invoke-direct {p0, p1, p2, p4}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_9

    .line 36
    :cond_1d
    sget v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->h:I

    if-ne p3, v0, :cond_26

    .line 37
    invoke-direct {p0, p1, p2, p4}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_9

    :cond_26
    packed-switch p3, :pswitch_data_68

    goto :goto_5e

    .line 38
    :pswitch_2a
    sget-boolean p3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->c:Z

    if-eqz p3, :cond_5e

    .line 39
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z

    move-result p1

    goto :goto_9

    .line 40
    :pswitch_33
    sget-boolean p3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->c:Z

    if-eqz p3, :cond_5e

    .line 41
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->f(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z

    move-result p1

    goto :goto_9

    .line 42
    :pswitch_3c
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result p3

    if-eqz p3, :cond_5e

    .line 43
    invoke-virtual {p1}, Landroid/view/View;->showContextMenu()Z

    move-result p1

    if-eqz p1, :cond_5e

    const/4 v1, 0x1

    goto :goto_5e

    .line 44
    :pswitch_4a
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->c(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z

    move-result p1

    goto :goto_9

    .line 45
    :pswitch_4f
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z

    move-result p1

    goto :goto_9

    .line 46
    :pswitch_54
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z

    move-result p1

    goto :goto_9

    .line 47
    :pswitch_59
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->d(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z

    move-result p1

    goto :goto_9

    :cond_5e
    :goto_5e
    if-eqz v1, :cond_66

    .line 48
    invoke-static {p2}, Ljoa/zipper/editor/s/a;->a(Landroid/text/Spannable;)V

    .line 49
    invoke-static {p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->resetLockedMeta(Landroid/text/Spannable;)V

    :cond_66
    return v1

    nop

    :pswitch_data_68
    .packed-switch 0x13
        :pswitch_59
        :pswitch_54
        :pswitch_4f
        :pswitch_4a
        :pswitch_3c
        :pswitch_33
        :pswitch_2a
    .end packed-switch
.end method

.method private a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z
    .registers 8

    const/4 v0, 0x1

    .line 11
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_11

    .line 12
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v1, 0x1

    .line 13
    :goto_12
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    .line 14
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getMetaState()I

    move-result p3

    sget v3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->k:I

    and-int/2addr p3, v3

    if-eqz p3, :cond_20

    const/4 v2, 0x1

    :cond_20
    if-eqz v2, :cond_34

    if-eqz v1, :cond_2c

    .line 15
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result p1

    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    return v0

    .line 16
    :cond_2c
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result p1

    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v0

    :cond_34
    if-eqz v1, :cond_3b

    .line 17
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendToRightEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 18
    :cond_3b
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveToRightEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 4

    const/4 p1, 0x1

    if-eqz p3, :cond_b

    .line 1
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result p3

    invoke-static {p2, p3}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    return p1

    .line 2
    :cond_b
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result p3

    invoke-static {p2, p3}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return p1
.end method

.method private static b(Ljava/lang/CharSequence;I)I
    .registers 6

    .line 20
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt v0, p1, :cond_7

    return p1

    .line 21
    :cond_7
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character$UnicodeBlock;->of(C)Ljava/lang/Character$UnicodeBlock;

    move-result-object v0

    :goto_f
    if-lez p1, :cond_3e

    add-int/lit8 v1, p1, -0x1

    .line 22
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 23
    invoke-static {v1}, Ljava/lang/Character$UnicodeBlock;->of(C)Ljava/lang/Character$UnicodeBlock;

    move-result-object v2

    .line 24
    sget-object v3, Ljava/lang/Character$UnicodeBlock;->BASIC_LATIN:Ljava/lang/Character$UnicodeBlock;

    if-ne v0, v3, :cond_38

    .line 25
    invoke-static {v1}, Ljava/lang/Character;->getType(C)I

    move-result v2

    const/16 v3, 0x27

    if-eq v1, v3, :cond_3b

    const/4 v1, 0x1

    if-eq v2, v1, :cond_3b

    const/4 v1, 0x2

    if-eq v2, v1, :cond_3b

    const/4 v1, 0x3

    if-eq v2, v1, :cond_3b

    const/4 v1, 0x4

    if-eq v2, v1, :cond_3b

    const/16 v1, 0x9

    if-eq v2, v1, :cond_3b

    goto :goto_3e

    :cond_38
    if-eq v0, v2, :cond_3b

    goto :goto_3e

    :cond_3b
    add-int/lit8 p1, p1, -0x1

    goto :goto_f

    :cond_3e
    :goto_3e
    return p1
.end method

.method private b(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z
    .registers 7

    const/4 v0, 0x1

    .line 4
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_11

    .line 5
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v1, 0x1

    :goto_12
    const/4 v3, 0x2

    .line 6
    invoke-static {p2, v3}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v3

    if-ne v3, v0, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 7
    :goto_1b
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    if-eqz v1, :cond_2d

    if-eqz v0, :cond_28

    .line 8
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendToLeftEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 9
    :cond_28
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendLeft(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    :cond_2d
    if-eqz v0, :cond_34

    .line 10
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveToLeftEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 11
    :cond_34
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveLeft(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private b(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z
    .registers 8

    const/4 v0, 0x1

    .line 12
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_11

    .line 13
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v1, 0x1

    .line 14
    :goto_12
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    .line 15
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getMetaState()I

    move-result p3

    sget v3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->k:I

    and-int/2addr p3, v3

    if-eqz p3, :cond_21

    const/4 p3, 0x1

    goto :goto_22

    :cond_21
    const/4 p3, 0x0

    :goto_22
    if-eqz p3, :cond_2e

    if-eqz v1, :cond_2a

    .line 16
    invoke-static {p2, v2}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    return v0

    .line 17
    :cond_2a
    invoke-static {p2, v2}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v0

    :cond_2e
    if-eqz v1, :cond_35

    .line 18
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendToLeftEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 19
    :cond_35
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveToLeftEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private b(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    if-eqz p3, :cond_b

    .line 2
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendDown(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 3
    :cond_b
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveDown(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private c(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z
    .registers 7

    const/4 v0, 0x1

    .line 4
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_11

    .line 5
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v1, 0x1

    :goto_12
    const/4 v3, 0x2

    .line 6
    invoke-static {p2, v3}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v3

    if-ne v3, v0, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 7
    :goto_1b
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    if-eqz v1, :cond_2d

    if-eqz v0, :cond_28

    .line 8
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendToRightEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 9
    :cond_28
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendRight(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    :cond_2d
    if-eqz v0, :cond_34

    .line 10
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveToRightEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 11
    :cond_34
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveRight(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private c(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    if-eqz p3, :cond_b

    .line 2
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendToRightEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 3
    :cond_b
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveToRightEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private d(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z
    .registers 8

    const/4 v0, 0x1

    .line 4
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_11

    .line 5
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v1, 0x1

    :goto_12
    const/4 v3, 0x2

    .line 6
    invoke-static {p2, v3}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v3

    if-ne v3, v0, :cond_1b

    const/4 v3, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v3, 0x0

    .line 7
    :goto_1c
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v4

    if-eqz v1, :cond_2d

    if-eqz v3, :cond_28

    .line 8
    invoke-virtual {p1, v0, v0}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return v0

    .line 9
    :cond_28
    invoke-static {p2, v4}, Ljoa/zipper/editor/text/Selection;->extendUp(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    :cond_2d
    if-eqz v3, :cond_33

    .line 10
    invoke-virtual {p1, v0, v2}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return v0

    .line 11
    :cond_33
    invoke-static {p2, v4}, Ljoa/zipper/editor/text/Selection;->moveUp(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private d(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    if-eqz p3, :cond_b

    .line 2
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendToLeftEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 3
    :cond_b
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveToLeftEdge(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private e(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z
    .registers 6

    .line 4
    sget-object v0, Ljoa/zipper/editor/q/g;->b:Ljoa/zipper/editor/q/g;

    invoke-virtual {v0}, Ljoa/zipper/editor/q/g;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    const/4 v0, 0x1

    .line 5
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v2

    if-eq v2, v0, :cond_19

    .line 6
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result p2

    if-eqz p2, :cond_17

    goto :goto_19

    :cond_17
    const/4 p2, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 p2, 0x1

    :goto_1a
    if-eqz p2, :cond_20

    .line 7
    invoke-virtual {p1, v1, v0}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return v0

    .line 8
    :cond_20
    invoke-virtual {p1, v1, v1}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return v0

    :cond_24
    return v1
.end method

.method private e(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    if-eqz p3, :cond_b

    .line 2
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendLeft(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 3
    :cond_b
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveLeft(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private f(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)Z
    .registers 6

    const/4 v0, 0x1

    .line 3
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_11

    .line 4
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result p2

    if-eqz p2, :cond_f

    goto :goto_11

    :cond_f
    const/4 p2, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p2, 0x1

    .line 5
    :goto_12
    sget-object v1, Ljoa/zipper/editor/q/g;->b:Ljoa/zipper/editor/q/g;

    invoke-virtual {v1}, Ljoa/zipper/editor/q/g;->a()Z

    move-result v1

    if-eqz v1, :cond_24

    if-eqz p2, :cond_20

    .line 6
    invoke-virtual {p1, v0, v0}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return v0

    .line 7
    :cond_20
    invoke-virtual {p1, v0, v2}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return v0

    :cond_24
    return v2
.end method

.method private f(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 5

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p3, :cond_8

    .line 1
    invoke-virtual {p1, v0, p2}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return p2

    .line 2
    :cond_8
    invoke-virtual {p1, v0, v0}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return p2
.end method

.method public static findBlockEnd(Ljava/lang/CharSequence;I)I
    .registers 5

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt v0, p1, :cond_7

    return p1

    :cond_7
    :goto_7
    if-ge p1, v0, :cond_15

    .line 2
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_12

    goto :goto_15

    :cond_12
    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    :cond_15
    :goto_15
    return p1
.end method

.method public static findBlockStart(Ljava/lang/CharSequence;I)I
    .registers 4

    .line 1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt v0, p1, :cond_7

    return p1

    :cond_7
    :goto_7
    if-lez p1, :cond_17

    add-int/lit8 v0, p1, -0x1

    .line 2
    invoke-interface {p0, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_14

    goto :goto_17

    :cond_14
    add-int/lit8 p1, p1, -0x1

    goto :goto_7

    :cond_17
    :goto_17
    return p1
.end method

.method private g(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 4

    const/4 p2, 0x1

    if-eqz p3, :cond_7

    .line 1
    invoke-virtual {p1, p2, p2}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return p2

    :cond_7
    const/4 p3, 0x0

    .line 2
    invoke-virtual {p1, p2, p3}, Ljoa/zipper/editor/text/TextView;->movePage(ZZ)Z

    return p2
.end method

.method public static getInstance()Ljoa/zipper/editor/text/MovementMethod;
    .registers 6

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->f:Ljoa/zipper/editor/text/ArrowKeyMovementMethod;

    if-nez v0, :cond_b

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;

    invoke-direct {v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->f:Ljoa/zipper/editor/text/ArrowKeyMovementMethod;

    .line 3
    :cond_b
    :try_start_b
    const-class v0, Ljoa/zipper/editor/s/a;

    const-string v1, "b"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    .line 4
    const-class v5, Landroid/text/Spannable;

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->d:Ljava/lang/reflect/Method;

    .line 5
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_20} :catch_20

    .line 6
    :catch_20
    sget-object v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->f:Ljoa/zipper/editor/text/ArrowKeyMovementMethod;

    return-object v0
.end method

.method private h(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    if-eqz p3, :cond_b

    .line 2
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendRight(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 3
    :cond_b
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveRight(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method private i(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 5

    const/4 p1, 0x1

    const/4 v0, 0x0

    if-eqz p3, :cond_8

    .line 1
    invoke-static {p2, v0}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    return p1

    .line 2
    :cond_8
    invoke-static {p2, v0}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return p1
.end method

.method private j(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object p1

    if-eqz p3, :cond_b

    .line 2
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendUp(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1

    .line 3
    :cond_b
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->moveUp(Landroid/text/Spannable;Ljoa/zipper/editor/text/Layout;)Z

    move-result p1

    return p1
.end method

.method public static resetLockedMeta(Landroid/text/Spannable;)V
    .registers 5

    .line 1
    :try_start_0
    sget-object v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->d:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_10

    .line 2
    sget-object v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->d:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_10

    :catch_10
    :cond_10
    return-void
.end method

.method public static selectBlock(Landroid/text/Spannable;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->findBlockStart(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 2
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->findBlockEnd(Ljava/lang/CharSequence;I)I

    move-result p1

    .line 3
    invoke-static {p0, v0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    return-void
.end method

.method public static selectWord(Landroid/text/Spannable;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 2
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljava/lang/CharSequence;I)I

    move-result p1

    .line 3
    invoke-static {p0, v0, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    return-void
.end method

.method public static setCtrlKey(I)V
    .registers 1

    .line 1
    sput p0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->k:I

    return-void
.end method

.method public static setHomeEndKeycode(II)V
    .registers 2

    .line 1
    sput p0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->g:I

    .line 2
    sput p1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->h:I

    return-void
.end method

.method public static setLineNumberWidth(I)V
    .registers 1

    .line 1
    sput p0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b:I

    return-void
.end method

.method public static setUseVolumeKey(Z)V
    .registers 1

    .line 1
    sput-boolean p0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->c:Z

    return-void
.end method


# virtual methods
.method public canSelectArbitrarily()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public cancelFling(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)V
    .registers 3

    .line 1
    invoke-static {p1, p2}, Ljoa/zipper/editor/text/Touch;->cancelFling(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)V

    return-void
.end method

.method public doFunction(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z
    .registers 9

    const/4 v0, 0x1

    .line 1
    invoke-static {p2, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v0, :cond_10

    .line 2
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    .line 3
    :cond_10
    :goto_10
    sget-object v1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cap="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    packed-switch p3, :pswitch_data_5c

    return v2

    .line 4
    :pswitch_2a
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 5
    :pswitch_2f
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->i(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 6
    :pswitch_34
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->c(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 7
    :pswitch_39
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->d(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 8
    :pswitch_3e
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->f(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 9
    :pswitch_43
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->g(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 10
    :pswitch_48
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 11
    :pswitch_4d
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->j(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 12
    :pswitch_52
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->h(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    .line 13
    :pswitch_57
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Z)Z

    move-result p1

    return p1

    :pswitch_data_5c
    .packed-switch 0x13
        :pswitch_57
        :pswitch_52
        :pswitch_4d
        :pswitch_48
        :pswitch_43
        :pswitch_3e
        :pswitch_39
        :pswitch_34
        :pswitch_2f
        :pswitch_2a
    .end packed-switch
.end method

.method public initialize(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)V
    .registers 3

    const/4 p1, 0x0

    .line 1
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void
.end method

.method public onKeyDown(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 2
    invoke-static {p2}, Ljoa/zipper/editor/s/a;->a(Landroid/text/Spannable;)V

    .line 3
    invoke-static {p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->resetLockedMeta(Landroid/text/Spannable;)V

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public onKeyOther(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z
    .registers 8

    .line 1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1c

    .line 3
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    :goto_12
    add-int/lit8 v2, v2, -0x1

    if-lez v2, :cond_1c

    .line 4
    invoke-direct {p0, p1, p2, v0, p3}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z

    move-result v3

    or-int/2addr v1, v3

    goto :goto_12

    :cond_1c
    return v1
.end method

.method public onKeyUp(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z
    .registers 5

    const/16 p1, 0x18

    const/4 p2, 0x1

    if-eq p3, p1, :cond_f

    const/16 p1, 0x19

    if-eq p3, p1, :cond_a

    goto :goto_14

    .line 1
    :cond_a
    sget-boolean p1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->c:Z

    if-eqz p1, :cond_14

    return p2

    .line 2
    :cond_f
    sget-boolean p1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->c:Z

    if-eqz p1, :cond_14

    return p2

    :cond_14
    :goto_14
    const/4 p1, 0x0

    return p1
.end method

.method public onTakeFocus(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)V
    .registers 4

    return-void
.end method

.method public onTouchEvent(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z
    .registers 16

    .line 1
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_14

    .line 2
    invoke-static {p1, p2}, Ljoa/zipper/editor/text/Touch;->getInitialScrollX(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)I

    move-result v1

    .line 3
    invoke-static {p1, p2}, Ljoa/zipper/editor/text/Touch;->getInitialScrollY(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)I

    move-result v0

    move v11, v1

    move v1, v0

    move v0, v11

    goto :goto_15

    :cond_14
    const/4 v0, -0x1

    .line 4
    :goto_15
    invoke-static {p1, p2, p3}, Ljoa/zipper/editor/text/Touch;->onTouchEvent(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z

    move-result v3

    .line 5
    invoke-virtual {p1}, Landroid/view/View;->isFocused()Z

    move-result v4

    if-eqz v4, :cond_214

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->didTouchFocusSelect()Z

    move-result v4

    if-nez v4, :cond_214

    .line 6
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/16 v5, 0x12

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-nez v4, :cond_c0

    .line 7
    invoke-static {p2, v2}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v0

    if-eq v0, v2, :cond_3e

    .line 8
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_3e

    :cond_3c
    const/4 v0, 0x0

    goto :goto_3f

    :cond_3e
    :goto_3e
    const/4 v0, 0x1

    .line 9
    :goto_3f
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    sget v4, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b:I

    sub-int/2addr v1, v4

    .line 10
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    .line 11
    invoke-direct {p0, v1, v4, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(IILjoa/zipper/editor/text/TextView;)I

    move-result v1

    const/16 v4, 0x22

    if-eqz v0, :cond_62

    .line 12
    sget-object p3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e:Ljava/lang/Object;

    invoke-interface {p2, p3, v1, v1, v4}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 13
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto/16 :goto_214

    .line 14
    :cond_62
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result v0

    const-class v8, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;

    invoke-interface {p2, v7, v0, v8}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;

    .line 15
    array-length v8, v0

    if-lez v8, :cond_aa

    .line 16
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    aget-object v8, v0, v7

    iget-wide v8, v8, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;->a:J

    sub-long/2addr v5, v8

    .line 17
    invoke-static {}, Landroid/view/ViewConfiguration;->getDoubleTapTimeout()I

    move-result v8

    int-to-long v8, v8

    cmp-long v10, v5, v8

    if-gtz v10, :cond_a0

    .line 18
    invoke-static {p2}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v5

    invoke-static {p2, v1, v5}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljava/lang/CharSequence;II)Z

    move-result v5

    if-eqz v5, :cond_a0

    .line 19
    aget-object v5, v0, v7

    iput-boolean v2, v5, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;->b:Z

    .line 20
    invoke-static {p1, p2}, Ljoa/zipper/editor/s/a;->a(Landroid/view/View;Landroid/text/Spannable;)V

    .line 21
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 22
    sget-object p1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e:Ljava/lang/Object;

    invoke-interface {p2, p1, v1, v1, v4}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 23
    :cond_a0
    aget-object p1, v0, v7

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide p2

    iput-wide p2, p1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;->a:J

    goto/16 :goto_214

    .line 24
    :cond_aa
    new-instance p1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;

    invoke-direct {p1, v6}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;-><init>(Ljoa/zipper/editor/text/ArrowKeyMovementMethod$1;)V

    .line 25
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    iput-wide v0, p1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;->a:J

    .line 26
    iput-boolean v7, p1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;->b:Z

    .line 27
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result p3

    invoke-interface {p2, p1, v7, p3, v5}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_214

    .line 28
    :cond_c0
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/4 v8, 0x2

    if-ne v4, v8, :cond_125

    .line 29
    invoke-static {p2, v2}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v0

    if-eq v0, v2, :cond_d6

    .line 30
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v0

    if-eqz v0, :cond_d4

    goto :goto_d6

    :cond_d4
    const/4 v0, 0x0

    goto :goto_d7

    :cond_d6
    :goto_d6
    const/4 v0, 0x1

    :goto_d7
    if-eqz v0, :cond_214

    if-eqz v3, :cond_214

    .line 31
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->cancelLongPress()V

    .line 32
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    sget v1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b:I

    sub-int/2addr v0, v1

    .line 33
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result p3

    float-to-int p3, p3

    .line 34
    invoke-direct {p0, v0, p3, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(IILjoa/zipper/editor/text/TextView;)I

    move-result p1

    .line 35
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result p3

    const-class v0, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;

    invoke-interface {p2, v7, p3, v0}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;

    .line 36
    array-length v0, p3

    if-lez v0, :cond_121

    aget-object p3, p3, v7

    iget-boolean p3, p3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;->b:Z

    if-eqz p3, :cond_121

    .line 37
    sget-object p3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e:Ljava/lang/Object;

    invoke-interface {p2, p3}, Landroid/text/Spannable;->getSpanStart(Ljava/lang/Object;)I

    move-result p3

    if-lt p1, p3, :cond_115

    .line 38
    invoke-static {p2, p3}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljava/lang/CharSequence;I)I

    move-result p3

    .line 39
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljava/lang/CharSequence;I)I

    move-result p1

    goto :goto_11d

    .line 40
    :cond_115
    invoke-static {p2, p3}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljava/lang/CharSequence;I)I

    move-result p3

    .line 41
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljava/lang/CharSequence;I)I

    move-result p1

    .line 42
    :goto_11d
    invoke-static {p2, p3, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    goto :goto_124

    .line 43
    :cond_121
    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    :goto_124
    return v2

    .line 44
    :cond_125
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-ne v4, v2, :cond_214

    if-ltz v1, :cond_133

    .line 45
    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v3

    if-ne v1, v3, :cond_13b

    :cond_133
    if-ltz v0, :cond_13c

    .line 46
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v1

    if-eq v0, v1, :cond_13c

    :cond_13b
    return v2

    .line 47
    :cond_13c
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    sget v1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b:I

    sub-int/2addr v0, v1

    .line 48
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    .line 49
    invoke-direct {p0, v0, v1, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(IILjoa/zipper/editor/text/TextView;)I

    move-result v0

    .line 50
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result v1

    const-class v3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;

    invoke-interface {p2, v7, v1, v3}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;

    .line 51
    array-length v3, v1

    if-lez v3, :cond_180

    aget-object v3, v1, v7

    iget-boolean v3, v3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;->b:Z

    if-eqz v3, :cond_180

    .line 52
    invoke-static {p2}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v3

    invoke-static {p2}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    if-ne v3, v4, :cond_180

    .line 53
    invoke-static {p1, p2}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    const/4 v3, 0x0

    .line 54
    :goto_170
    array-length v4, v1

    if-ge v3, v4, :cond_17b

    .line 55
    aget-object v4, v1, v3

    invoke-interface {p2, v4}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_170

    .line 56
    :cond_17b
    sget-object v3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e:Ljava/lang/Object;

    invoke-interface {p2, v3}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    .line 57
    :cond_180
    invoke-static {p2, v2}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;I)I

    move-result v3

    if-eq v3, v2, :cond_18f

    .line 58
    invoke-static {p2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v3

    if-eqz v3, :cond_18d

    goto :goto_18f

    :cond_18d
    const/4 v3, 0x0

    goto :goto_190

    :cond_18f
    :goto_18f
    const/4 v3, 0x1

    .line 59
    :goto_190
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result v4

    const-class v8, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$DoubleTapState;

    invoke-interface {p2, v7, v4, v8}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljoa/zipper/editor/text/ArrowKeyMovementMethod$DoubleTapState;

    .line 60
    array-length v8, v4

    if-lez v8, :cond_1c7

    .line 61
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    aget-object v8, v4, v7

    iget-wide v8, v8, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$DoubleTapState;->a:J

    sub-long/2addr v5, v8

    .line 62
    invoke-static {}, Landroid/view/ViewConfiguration;->getDoubleTapTimeout()I

    move-result v8

    int-to-long v8, v8

    cmp-long v10, v5, v8

    if-gtz v10, :cond_1bd

    .line 63
    invoke-static {p2}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v5

    invoke-static {p2, v0, v5}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljava/lang/CharSequence;II)Z

    move-result v5

    if-eqz v5, :cond_1bd

    const/4 v5, 0x1

    goto :goto_1be

    :cond_1bd
    const/4 v5, 0x0

    .line 64
    :goto_1be
    aget-object v4, v4, v7

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    iput-wide v8, v4, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$DoubleTapState;->a:J

    goto :goto_1da

    .line 65
    :cond_1c7
    new-instance v4, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$DoubleTapState;

    invoke-direct {v4, v6}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$DoubleTapState;-><init>(Ljoa/zipper/editor/text/ArrowKeyMovementMethod$1;)V

    .line 66
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    iput-wide v8, v4, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$DoubleTapState;->a:J

    .line 67
    invoke-interface {p2}, Landroid/text/Spannable;->length()I

    move-result p3

    invoke-interface {p2, v4, v7, p3, v5}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    const/4 v5, 0x0

    :goto_1da
    if-eqz v3, :cond_1fc

    .line 68
    sget-object p3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->e:Ljava/lang/Object;

    invoke-interface {p2, p3}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    .line 69
    array-length p3, v1

    if-lez p3, :cond_1ee

    aget-object p3, v1, v7

    iget-boolean p3, p3, Ljoa/zipper/editor/text/ArrowKeyMovementMethod$OnePointFiveTapState;->b:Z

    if-eqz p3, :cond_1ee

    .line 70
    invoke-static {p1, p2}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    goto :goto_20d

    .line 71
    :cond_1ee
    invoke-static {p2}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p1

    if-le p1, v0, :cond_1f8

    .line 72
    invoke-static {p2, v0, v2}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;IZ)V

    goto :goto_20d

    .line 73
    :cond_1f8
    invoke-static {p2, v0, v7}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;IZ)V

    goto :goto_20d

    :cond_1fc
    if-eqz v5, :cond_20a

    .line 74
    invoke-static {p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->b(Ljava/lang/CharSequence;I)I

    move-result p1

    .line 75
    invoke-static {p2, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->a(Ljava/lang/CharSequence;I)I

    move-result p3

    .line 76
    invoke-static {p2, p1, p3}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    goto :goto_20d

    .line 77
    :cond_20a
    invoke-static {p2, v0}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 78
    :goto_20d
    invoke-static {p2}, Ljoa/zipper/editor/s/a;->a(Landroid/text/Spannable;)V

    .line 79
    invoke-static {p2}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->resetLockedMeta(Landroid/text/Spannable;)V

    return v2

    :cond_214
    :goto_214
    return v3
.end method

.method public onTrackballEvent(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method
