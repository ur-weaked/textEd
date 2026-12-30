.class public Ljoa/zipper/editor/text/TextView;
.super Landroid/view/View;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation runtime Landroid/widget/RemoteViews$RemoteView;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;,
        Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;,
        Ljoa/zipper/editor/text/TextView$HandleView;,
        Ljoa/zipper/editor/text/TextView$CursorController;,
        Ljoa/zipper/editor/text/TextView$MenuHandler;,
        Ljoa/zipper/editor/text/TextView$BufferType;,
        Ljoa/zipper/editor/text/TextView$Blink;,
        Ljoa/zipper/editor/text/TextView$CommitSelectionReceiver;,
        Ljoa/zipper/editor/text/TextView$ChangeWatcher;,
        Ljoa/zipper/editor/text/TextView$ErrorPopup;,
        Ljoa/zipper/editor/text/TextView$CharWrapper;,
        Ljoa/zipper/editor/text/TextView$SavedState;,
        Ljoa/zipper/editor/text/TextView$OnEditorActionListener;,
        Ljoa/zipper/editor/text/TextView$InputMethodState;,
        Ljoa/zipper/editor/text/TextView$InputContentType;,
        Ljoa/zipper/editor/text/TextView$Drawables;
    }
.end annotation


# static fields
.field static final r1:Ljava/lang/String;

.field private static s1:I

.field private static final t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

.field private static u1:Landroid/graphics/Rect;

.field private static final v1:Landroid/graphics/RectF;

.field private static final w1:[Landroid/text/InputFilter;

.field private static final x1:Landroid/text/Spanned;


# instance fields
.field private A:Z

.field private A0:I

.field private B:Z

.field private B0:I

.field private C:I

.field private C0:I

.field protected D:Ljoa/zipper/editor/j;

.field private D0:Z

.field E:Ljoa/zipper/editor/text/TextView$InputContentType;

.field private E0:I

.field F:Ljoa/zipper/editor/text/TextView$InputMethodState;

.field private F0:Z

.field G:Landroid/graphics/drawable/Drawable;

.field private G0:Landroid/graphics/Path;

.field H:Landroid/graphics/drawable/Drawable;

.field private H0:Z

.field I:Landroid/graphics/drawable/Drawable;

.field private I0:J

.field private J:Z

.field private J0:Landroid/widget/Scroller;

.field private K:Landroid/text/TextWatcher;

.field private K0:Ljoa/zipper/editor/text/BoringLayout$Metrics;

.field protected L:Ljava/lang/CharSequence;
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field private L0:Ljoa/zipper/editor/text/BoringLayout$Metrics;

.field private M:Ljava/lang/CharSequence;

.field private M0:Ljoa/zipper/editor/text/BoringLayout;

.field private N:Ljoa/zipper/editor/text/TextView$BufferType;

.field private N0:Ljoa/zipper/editor/text/BoringLayout;

.field private O:I

.field private O0:[Landroid/text/InputFilter;

.field private P:Ljava/lang/CharSequence;

.field private P0:Ljoa/zipper/editor/text/FastScroller;

.field private Q:Ljoa/zipper/editor/text/Layout;

.field private Q0:Ljoa/zipper/editor/text/UndoBuffer;

.field private R:Landroid/text/method/KeyListener;

.field private R0:Ljoa/zipper/editor/text/UndoBuffer;

.field private S:Ljoa/zipper/editor/text/MovementMethod;

.field private S0:Landroid/graphics/Paint;

.field private T:Landroid/text/method/TransformationMethod;

.field private T0:Ljava/lang/String;

.field private U:Ljoa/zipper/editor/text/TextView$ChangeWatcher;

.field private U0:I

.field private V:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/text/TextWatcher;",
            ">;"
        }
    .end annotation
.end field

.field private V0:Z

.field private final W:Landroid/text/TextPaint;

.field private W0:I

.field private X0:Ljava/lang/String;

.field private Y0:I

.field private Z0:Ljava/lang/String;

.field final a:[I

.field private a0:Z

.field private a1:Z

.field b:Landroid/graphics/Rect;

.field private final b0:Landroid/graphics/Paint;

.field private b1:Z

.field private c:Landroid/content/res/ColorStateList;

.field private c0:I

.field private c1:I

.field private d:I

.field private d0:Ljoa/zipper/editor/text/Layout;

.field private d1:Landroid/graphics/Paint;

.field private e:Landroid/content/res/ColorStateList;

.field private e0:Ljoa/zipper/editor/text/Layout;

.field private e1:Landroid/graphics/Paint;

.field private f:Landroid/content/res/ColorStateList;

.field private f0:J

.field private f1:Z

.field private g:I

.field private g0:Ljoa/zipper/editor/text/TextView$Blink;

.field private g1:Landroid/graphics/Path;

.field private h:Z

.field private h0:Z

.field private h1:Landroid/graphics/Path;

.field private i:Z

.field private i0:Ljoa/zipper/editor/text/TextView$CursorController;

.field private i1:Landroid/graphics/Path;

.field private j:Z

.field private j0:Ljoa/zipper/editor/text/TextView$CursorController;

.field private j1:[Landroid/graphics/Path;

.field private k:Z

.field private k0:Z

.field private k1:Z

.field private l:Z

.field private l0:Z

.field private l1:Z

.field private m:Landroid/text/Editable$Factory;

.field private m0:Z

.field private m1:Z

.field private n:Landroid/text/Spannable$Factory;

.field private n0:Z

.field private n1:Z

.field private o:F

.field private o0:Z

.field private o1:Z

.field private p:F

.field private p0:I

.field private p1:Z

.field private q:F

.field private q0:Z

.field private q1:Z

.field private r:I

.field private r0:I

.field private s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

.field private s0:Z

.field private t:Ljoa/zipper/editor/text/TextView$Drawables;

.field private t0:F

.field private u:Ljava/lang/CharSequence;

.field private u0:F

.field private v:Z

.field private v0:I

.field private w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

.field private w0:I

.field private x:Z

.field private x0:I

.field private y:Ljoa/zipper/editor/text/TextView$CharWrapper;

.field private y0:I

.field private z:Z

.field private z0:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/text/TextView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljoa/zipper/editor/text/TextView;->r1:Ljava/lang/String;

    const/16 v0, 0x64

    .line 2
    sput v0, Ljoa/zipper/editor/text/TextView;->s1:I

    .line 3
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const-string v1, "H"

    .line 5
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    .line 6
    new-instance v0, Ljoa/zipper/editor/text/BoringLayout$Metrics;

    invoke-direct {v0}, Ljoa/zipper/editor/text/BoringLayout$Metrics;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/TextView;->t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    .line 7
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/TextView;->u1:Landroid/graphics/Rect;

    .line 8
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/TextView;->v1:Landroid/graphics/RectF;

    const/4 v0, 0x0

    new-array v0, v0, [Landroid/text/InputFilter;

    .line 9
    sput-object v0, Ljoa/zipper/editor/text/TextView;->w1:[Landroid/text/InputFilter;

    .line 10
    new-instance v0, Landroid/text/SpannedString;

    const-string v1, ""

    invoke-direct {v0, v1}, Landroid/text/SpannedString;-><init>(Ljava/lang/CharSequence;)V

    sput-object v0, Ljoa/zipper/editor/text/TextView;->x1:Landroid/text/Spanned;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/text/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const v0, 0x1010084

    .line 2
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 49

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    const-string v5, "Failure reading input extras"

    .line 3
    invoke-direct/range {p0 .. p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v6, 0x2

    new-array v0, v6, [I

    .line 4
    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->a:[I

    const/4 v7, 0x0

    .line 5
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->k:Z

    .line 6
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->l:Z

    .line 7
    invoke-static {}, Landroid/text/Editable$Factory;->getInstance()Landroid/text/Editable$Factory;

    move-result-object v0

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->m:Landroid/text/Editable$Factory;

    .line 8
    invoke-static {}, Landroid/text/Spannable$Factory;->getInstance()Landroid/text/Spannable$Factory;

    move-result-object v0

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->n:Landroid/text/Spannable$Factory;

    .line 9
    iput v7, v1, Ljoa/zipper/editor/text/TextView;->r:I

    const/4 v8, 0x0

    .line 10
    iput-object v8, v1, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    .line 11
    iput-object v8, v1, Ljoa/zipper/editor/text/TextView;->y:Ljoa/zipper/editor/text/TextView$CharWrapper;

    .line 12
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->z:Z

    .line 13
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->A:Z

    .line 14
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->B:Z

    const/4 v9, 0x3

    .line 15
    iput v9, v1, Ljoa/zipper/editor/text/TextView;->C:I

    .line 16
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->J:Z

    .line 17
    new-instance v0, Ljoa/zipper/editor/text/TextView$2;

    invoke-direct {v0, v1}, Ljoa/zipper/editor/text/TextView$2;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->K:Landroid/text/TextWatcher;

    .line 18
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->a:Ljoa/zipper/editor/text/TextView$BufferType;

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->N:Ljoa/zipper/editor/text/TextView$BufferType;

    .line 19
    iput v7, v1, Ljoa/zipper/editor/text/TextView;->O:I

    .line 20
    iput-object v8, v1, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    const v0, -0x442201

    .line 21
    iput v0, v1, Ljoa/zipper/editor/text/TextView;->c0:I

    const/4 v10, 0x1

    .line 22
    iput-boolean v10, v1, Ljoa/zipper/editor/text/TextView;->h0:Z

    .line 23
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->n0:Z

    .line 24
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->o0:Z

    const/16 v0, 0x33

    .line 25
    iput v0, v1, Ljoa/zipper/editor/text/TextView;->p0:I

    .line 26
    iput-boolean v10, v1, Ljoa/zipper/editor/text/TextView;->s0:Z

    const/high16 v11, 0x3f800000    # 1.0f

    .line 27
    iput v11, v1, Ljoa/zipper/editor/text/TextView;->t0:F

    const/4 v12, 0x0

    .line 28
    iput v12, v1, Ljoa/zipper/editor/text/TextView;->u0:F

    const v0, 0x7fffffff

    .line 29
    iput v0, v1, Ljoa/zipper/editor/text/TextView;->v0:I

    .line 30
    iput v10, v1, Ljoa/zipper/editor/text/TextView;->w0:I

    .line 31
    iput v7, v1, Ljoa/zipper/editor/text/TextView;->x0:I

    .line 32
    iput v10, v1, Ljoa/zipper/editor/text/TextView;->y0:I

    .line 33
    iput v0, v1, Ljoa/zipper/editor/text/TextView;->z0:I

    .line 34
    iput v6, v1, Ljoa/zipper/editor/text/TextView;->A0:I

    .line 35
    iput v7, v1, Ljoa/zipper/editor/text/TextView;->B0:I

    .line 36
    iput v6, v1, Ljoa/zipper/editor/text/TextView;->C0:I

    const/4 v13, -0x1

    .line 37
    iput v13, v1, Ljoa/zipper/editor/text/TextView;->E0:I

    .line 38
    iput-boolean v10, v1, Ljoa/zipper/editor/text/TextView;->F0:Z

    .line 39
    iput-boolean v10, v1, Ljoa/zipper/editor/text/TextView;->H0:Z

    .line 40
    iput-object v8, v1, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    .line 41
    sget-object v0, Ljoa/zipper/editor/text/TextView;->w1:[Landroid/text/InputFilter;

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->O0:[Landroid/text/InputFilter;

    .line 42
    new-instance v0, Ljoa/zipper/editor/text/UndoBuffer;

    invoke-direct {v0}, Ljoa/zipper/editor/text/UndoBuffer;-><init>()V

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->Q0:Ljoa/zipper/editor/text/UndoBuffer;

    .line 43
    new-instance v0, Ljoa/zipper/editor/text/UndoBuffer;

    invoke-direct {v0}, Ljoa/zipper/editor/text/UndoBuffer;-><init>()V

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->R0:Ljoa/zipper/editor/text/UndoBuffer;

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->S0:Landroid/graphics/Paint;

    .line 45
    iput-object v8, v1, Ljoa/zipper/editor/text/TextView;->T0:Ljava/lang/String;

    .line 46
    iput v7, v1, Ljoa/zipper/editor/text/TextView;->U0:I

    .line 47
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->V0:Z

    .line 48
    iput v7, v1, Ljoa/zipper/editor/text/TextView;->W0:I

    const-string v0, "m"

    .line 49
    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->X0:Ljava/lang/String;

    .line 50
    iput v7, v1, Ljoa/zipper/editor/text/TextView;->Y0:I

    .line 51
    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->Z0:Ljava/lang/String;

    .line 52
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->a1:Z

    .line 53
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->b1:Z

    .line 54
    iput v7, v1, Ljoa/zipper/editor/text/TextView;->c1:I

    .line 55
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->f1:Z

    .line 56
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->g1:Landroid/graphics/Path;

    .line 57
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    .line 58
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->i1:Landroid/graphics/Path;

    new-array v14, v9, [Landroid/graphics/Path;

    aput-object v0, v14, v7

    .line 59
    iget-object v0, v1, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    aput-object v0, v14, v10

    iget-object v0, v1, Ljoa/zipper/editor/text/TextView;->g1:Landroid/graphics/Path;

    aput-object v0, v14, v6

    iput-object v14, v1, Ljoa/zipper/editor/text/TextView;->j1:[Landroid/graphics/Path;

    .line 60
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->k1:Z

    .line 61
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->l1:Z

    .line 62
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->n1:Z

    .line 63
    iput-boolean v10, v1, Ljoa/zipper/editor/text/TextView;->p1:Z

    .line 64
    iput-boolean v7, v1, Ljoa/zipper/editor/text/TextView;->q1:Z

    const-string v0, ""

    .line 65
    iput-object v0, v1, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    .line 66
    new-instance v14, Landroid/text/TextPaint;

    invoke-direct {v14, v10}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v14, v1, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    .line 67
    new-instance v14, Landroid/graphics/Paint;

    invoke-direct {v14, v10}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v14, v1, Ljoa/zipper/editor/text/TextView;->b0:Landroid/graphics/Paint;

    .line 68
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getDefaultMovementMethod()Ljoa/zipper/editor/text/MovementMethod;

    move-result-object v14

    iput-object v14, v1, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    .line 69
    new-instance v14, Landroid/graphics/Paint;

    invoke-direct {v14, v10}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v14, v1, Ljoa/zipper/editor/text/TextView;->d1:Landroid/graphics/Paint;

    .line 70
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v14

    const/high16 v15, 0x40e00000    # 7.0f

    .line 71
    invoke-static {v6, v15, v14}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v14

    float-to-int v14, v14

    .line 72
    iget-object v15, v1, Ljoa/zipper/editor/text/TextView;->d1:Landroid/graphics/Paint;

    int-to-float v14, v14

    invoke-virtual {v15, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 73
    iget-object v14, v1, Ljoa/zipper/editor/text/TextView;->d1:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 74
    iget-object v14, v1, Ljoa/zipper/editor/text/TextView;->d1:Landroid/graphics/Paint;

    invoke-virtual {v14, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 75
    iget-object v14, v1, Ljoa/zipper/editor/text/TextView;->d1:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 76
    new-instance v14, Landroid/graphics/Paint;

    invoke-direct {v14, v10}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v14, v1, Ljoa/zipper/editor/text/TextView;->e1:Landroid/graphics/Paint;

    const/high16 v15, 0x3f400000    # 0.75f

    .line 77
    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 78
    iget-object v14, v1, Ljoa/zipper/editor/text/TextView;->e1:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 79
    iput-object v8, v1, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    .line 80
    sget-object v14, Landroid/R$styleable;->TextView:[I

    .line 81
    invoke-virtual {v2, v3, v14, v4, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v14

    .line 82
    invoke-virtual {v14, v10, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v15

    if-eq v15, v13, :cond_146

    .line 83
    sget-object v6, Landroid/R$styleable;->TextAppearance:[I

    invoke-virtual {v2, v15, v6}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v6

    goto :goto_147

    :cond_146
    move-object v6, v8

    :goto_147
    if-eqz v6, :cond_190

    .line 84
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v15

    move-object/from16 v18, v8

    move-object/from16 v19, v18

    move-object/from16 v20, v19

    const/16 v8, 0xf

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/16 v16, -0x1

    const/16 v17, -0x1

    :goto_15b
    if-ge v9, v15, :cond_18b

    .line 85
    invoke-virtual {v6, v9}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v10

    packed-switch v10, :pswitch_data_a56

    goto :goto_187

    .line 86
    :pswitch_165
    invoke-virtual {v6, v10}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v20

    goto :goto_187

    .line 87
    :pswitch_16a
    invoke-virtual {v6, v10}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v19

    goto :goto_187

    .line 88
    :pswitch_16f
    invoke-virtual {v6, v10, v11}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v11

    goto :goto_187

    .line 89
    :pswitch_174
    invoke-virtual {v6, v10}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v18

    goto :goto_187

    .line 90
    :pswitch_179
    invoke-virtual {v6, v10, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v17

    goto :goto_187

    .line 91
    :pswitch_17e
    invoke-virtual {v6, v10, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v16

    goto :goto_187

    .line 92
    :pswitch_183
    invoke-virtual {v6, v10, v8}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v8

    :goto_187
    add-int/lit8 v9, v9, 0x1

    const/4 v10, 0x1

    goto :goto_15b

    .line 93
    :cond_18b
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    move v15, v8

    goto :goto_19d

    :cond_190
    const/4 v11, 0x0

    const/16 v15, 0xf

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    .line 94
    :goto_19d
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getDefaultEditable()Z

    move-result v6

    .line 95
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v8

    move v9, v6

    move/from16 v10, v16

    move/from16 v21, v17

    move-object/from16 v22, v19

    move-object/from16 v23, v20

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, -0x1

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, -0x1

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, -0x1

    const/16 v43, 0x0

    move-object v6, v0

    :goto_1dd
    if-ge v13, v8, :cond_812

    .line 96
    invoke-virtual {v14, v13}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v0

    if-eqz v0, :cond_7be

    packed-switch v0, :pswitch_data_a68

    move/from16 v44, v8

    :goto_1ea
    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v26, v11

    move/from16 v11, v21

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v21, v10

    move/from16 v5, v31

    goto/16 :goto_7e7

    .line 97
    :pswitch_208
    iget-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-nez v7, :cond_213

    .line 98
    new-instance v7, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v7, v1}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 99
    :cond_213
    iget-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    move/from16 v44, v8

    iget v8, v7, Ljoa/zipper/editor/text/TextView$InputContentType;->d:I

    invoke-virtual {v14, v0, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, v7, Ljoa/zipper/editor/text/TextView$InputContentType;->d:I

    goto :goto_1ea

    :pswitch_220
    move/from16 v44, v8

    .line 100
    iget-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-nez v7, :cond_22d

    .line 101
    new-instance v7, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v7, v1}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 102
    :cond_22d
    iget-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v7, Ljoa/zipper/editor/text/TextView$InputContentType;->c:Ljava/lang/CharSequence;

    goto :goto_1ea

    :pswitch_236
    move/from16 v44, v8

    .line 103
    iget-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-nez v7, :cond_243

    .line 104
    new-instance v7, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v7, v1}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 105
    :cond_243
    iget-object v7, v1, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iget v8, v7, Ljoa/zipper/editor/text/TextView$InputContentType;->a:I

    invoke-virtual {v14, v0, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, v7, Ljoa/zipper/editor/text/TextView$InputContentType;->a:I

    goto :goto_1ea

    :pswitch_24e
    move/from16 v44, v8

    .line 106
    :try_start_250
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setInputExtras(I)V
    :try_end_257
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_250 .. :try_end_257} :catch_25f
    .catch Ljava/io/IOException; {:try_start_250 .. :try_end_257} :catch_258

    goto :goto_1ea

    :catch_258
    move-exception v0

    .line 107
    sget-object v7, Ljoa/zipper/editor/text/TextView;->r1:Ljava/lang/String;

    invoke-static {v7, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1ea

    :catch_25f
    move-exception v0

    .line 108
    sget-object v7, Ljoa/zipper/editor/text/TextView;->r1:Ljava/lang/String;

    invoke-static {v7, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1ea

    :pswitch_266
    move/from16 v44, v8

    .line 109
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    goto/16 :goto_1ea

    :pswitch_271
    move/from16 v44, v8

    .line 110
    iget v7, v1, Ljoa/zipper/editor/text/TextView;->O:I

    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v25

    goto :goto_2a9

    :pswitch_27a
    move/from16 v44, v8

    .line 111
    iget v7, v1, Ljoa/zipper/editor/text/TextView;->C:I

    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMarqueeRepeatLimit(I)V

    goto/16 :goto_1ea

    :pswitch_287
    move/from16 v44, v8

    .line 112
    iget v7, v1, Ljoa/zipper/editor/text/TextView;->t0:F

    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, v1, Ljoa/zipper/editor/text/TextView;->t0:F

    goto/16 :goto_1ea

    :pswitch_293
    move/from16 v44, v8

    .line 113
    iget v7, v1, Ljoa/zipper/editor/text/TextView;->u0:F

    float-to-int v7, v7

    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, v1, Ljoa/zipper/editor/text/TextView;->u0:F

    goto/16 :goto_1ea

    :pswitch_2a1
    move/from16 v44, v8

    move/from16 v7, v33

    .line 114
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v33

    :goto_2a9
    move/from16 v7, v33

    goto :goto_2fd

    :pswitch_2ac
    move/from16 v44, v8

    move/from16 v7, v33

    .line 115
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v36

    goto :goto_2fd

    :pswitch_2b5
    move/from16 v44, v8

    move/from16 v7, v33

    .line 116
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v34

    goto :goto_2fd

    :pswitch_2be
    move/from16 v44, v8

    move/from16 v7, v33

    .line 117
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v37

    goto :goto_2fd

    :pswitch_2c7
    move/from16 v44, v8

    move/from16 v7, v33

    .line 118
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v35

    goto :goto_2fd

    :pswitch_2d0
    move/from16 v44, v8

    move/from16 v7, v33

    const/4 v8, 0x0

    .line 119
    invoke-virtual {v14, v0, v8}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, v1, Ljoa/zipper/editor/text/TextView;->h:Z

    move-object/from16 v33, v5

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v5, v31

    move/from16 v8, v32

    goto/16 :goto_3d1

    :pswitch_2e9
    move/from16 v44, v8

    move/from16 v7, v33

    .line 120
    invoke-virtual {v14, v0, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    move v9, v0

    goto :goto_2fd

    :pswitch_2f3
    move/from16 v44, v8

    move/from16 v8, v32

    move/from16 v7, v33

    .line 121
    invoke-virtual {v14, v0, v8}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v32

    :goto_2fd
    move-object/from16 v33, v5

    goto/16 :goto_801

    :pswitch_301
    move/from16 v44, v8

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 122
    invoke-virtual {v14, v0, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v31

    goto/16 :goto_801

    :pswitch_311
    move/from16 v44, v8

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 123
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v17

    goto/16 :goto_801

    :pswitch_321
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 124
    invoke-virtual {v14, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v30

    goto/16 :goto_801

    :pswitch_333
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 125
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v20

    goto/16 :goto_801

    :pswitch_345
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 126
    invoke-virtual {v14, v0, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v12

    goto/16 :goto_801

    :pswitch_357
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    const/4 v3, 0x0

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 127
    invoke-virtual {v14, v0, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v39

    goto/16 :goto_801

    :pswitch_36a
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    const/4 v3, 0x0

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 128
    invoke-virtual {v14, v0, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v41

    goto/16 :goto_801

    :pswitch_37d
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    const/4 v3, 0x0

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 129
    invoke-virtual {v14, v0, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v40

    goto/16 :goto_801

    :pswitch_390
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    const/4 v3, 0x0

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 130
    invoke-virtual {v14, v0, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v38

    goto/16 :goto_801

    :pswitch_3a3
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    const/4 v3, -0x1

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 131
    invoke-virtual {v14, v0, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v42

    goto/16 :goto_801

    :pswitch_3b6
    move/from16 v44, v8

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    const/4 v3, 0x1

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 132
    invoke-virtual {v14, v0, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    if-nez v0, :cond_3cd

    const/4 v3, 0x0

    .line 133
    invoke-virtual {v1, v3}, Ljoa/zipper/editor/text/TextView;->setIncludeFontPadding(Z)V

    :cond_3cd
    move/from16 v4, v28

    move/from16 v3, v29

    :goto_3d1
    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v7

    goto/16 :goto_6a4

    :pswitch_3db
    move/from16 v44, v8

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 134
    invoke-virtual {v14, v0, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v29

    goto/16 :goto_801

    :pswitch_3ef
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 135
    invoke-virtual {v14, v0, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v28

    goto/16 :goto_801

    :pswitch_405
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v6, v24

    move/from16 v5, v31

    .line 136
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v24

    move-object/from16 v6, v29

    move/from16 v29, v3

    goto/16 :goto_801

    :pswitch_423
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, 0x0

    .line 137
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    if-eqz v0, :cond_570

    const/4 v6, 0x1

    .line 138
    invoke-virtual {v1, v6}, Ljoa/zipper/editor/text/TextView;->setHorizontallyScrolling(Z)V

    goto/16 :goto_570

    :pswitch_444
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, -0x1

    .line 139
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMinEms(I)V

    goto/16 :goto_570

    :pswitch_462
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, -0x1

    .line 140
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setWidth(I)V

    goto/16 :goto_570

    :pswitch_480
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, -0x1

    .line 141
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setEms(I)V

    goto/16 :goto_570

    :pswitch_49e
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, -0x1

    .line 142
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMaxEms(I)V

    goto/16 :goto_570

    :pswitch_4bc
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, -0x1

    .line 143
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMinLines(I)V

    goto/16 :goto_570

    :pswitch_4da
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, -0x1

    .line 144
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setHeight(I)V

    goto/16 :goto_570

    :pswitch_4f8
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, -0x1

    .line 145
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setLines(I)V

    goto/16 :goto_570

    :pswitch_516
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, -0x1

    .line 146
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMaxLines(I)V

    goto :goto_570

    :pswitch_533
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/4 v6, 0x1

    .line 147
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    if-nez v0, :cond_570

    const/4 v6, 0x0

    .line 148
    invoke-virtual {v1, v6}, Ljoa/zipper/editor/text/TextView;->setCursorVisible(Z)V

    goto :goto_570

    :pswitch_553
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/high16 v6, 0x3f800000    # 1.0f

    .line 149
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setTextScaleX(F)V

    :cond_570
    :goto_570
    move/from16 v24, v7

    move/from16 v7, v26

    move/from16 v6, v27

    goto/16 :goto_6a6

    :pswitch_578
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v5, v31

    const/high16 v6, 0x3f800000    # 1.0f

    .line 150
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v43

    goto/16 :goto_74b

    :pswitch_594
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v33, v5

    move/from16 v28, v24

    move/from16 v5, v31

    .line 151
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    move-object v6, v0

    goto/16 :goto_7ff

    :pswitch_5af
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move/from16 v7, v33

    move-object/from16 v33, v5

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v5, v31

    .line 152
    invoke-virtual {v14, v0, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v27

    goto/16 :goto_74b

    :pswitch_5cb
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    const/4 v7, -0x1

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 153
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMinHeight(I)V

    goto/16 :goto_6a4

    :pswitch_5eb
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    const/4 v7, -0x1

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 154
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMinWidth(I)V

    goto/16 :goto_6a4

    :pswitch_60b
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    const/4 v7, -0x1

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 155
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMaxHeight(I)V

    goto/16 :goto_6a4

    :pswitch_62b
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    const/4 v7, -0x1

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 156
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setMaxWidth(I)V

    goto/16 :goto_6a4

    :pswitch_64b
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    const/4 v7, 0x1

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 157
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, v1, Ljoa/zipper/editor/text/TextView;->s0:Z

    goto :goto_6a4

    :pswitch_669
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 158
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, v1, Ljoa/zipper/editor/text/TextView;->r0:I

    goto :goto_6a4

    :pswitch_686
    move/from16 v44, v8

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    const/4 v7, -0x1

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 159
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setGravity(I)V

    :goto_6a4
    move/from16 v7, v26

    :goto_6a6
    move/from16 v26, v11

    move/from16 v11, v21

    move/from16 v21, v10

    goto/16 :goto_7e7

    :pswitch_6ae
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 160
    invoke-virtual {v14, v0, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v26

    goto/16 :goto_747

    :pswitch_6cc
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 161
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    move-object/from16 v23, v0

    goto/16 :goto_747

    :pswitch_6ec
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 162
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    move-object/from16 v22, v0

    goto :goto_747

    :pswitch_70b
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 163
    invoke-virtual {v14, v0, v11}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    move v11, v0

    goto :goto_747

    :pswitch_729
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 164
    invoke-virtual {v14, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    move-object/from16 v18, v0

    :goto_747
    move/from16 v7, v24

    move/from16 v24, v28

    :goto_74b
    move-object/from16 v6, v29

    move/from16 v29, v3

    goto/16 :goto_7ff

    :pswitch_751
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v26, v11

    move/from16 v11, v21

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 165
    invoke-virtual {v14, v0, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    move/from16 v21, v0

    goto :goto_7b7

    :pswitch_774
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v26, v11

    move/from16 v11, v21

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 166
    invoke-virtual {v14, v0, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    move v10, v0

    goto :goto_7b7

    :pswitch_796
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v26, v11

    move/from16 v11, v21

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v5, v31

    .line 167
    invoke-virtual {v14, v0, v15}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    move v15, v0

    :goto_7b7
    move/from16 v11, v26

    move-object/from16 v6, v29

    move/from16 v29, v3

    goto :goto_7f9

    :cond_7be
    move/from16 v44, v8

    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v26, v11

    move/from16 v11, v21

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move-object/from16 v33, v5

    move/from16 v21, v10

    move/from16 v5, v31

    .line 168
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isEnabled()Z

    move-result v10

    invoke-virtual {v14, v0, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    :goto_7e7
    move/from16 v30, v2

    move/from16 v31, v5

    move/from16 v27, v6

    move/from16 v32, v8

    move/from16 v10, v21

    move-object/from16 v6, v29

    move/from16 v29, v3

    move/from16 v21, v11

    move/from16 v11, v26

    :goto_7f9
    move/from16 v26, v7

    move/from16 v7, v24

    move/from16 v24, v28

    :goto_7ff
    move/from16 v28, v4

    :goto_801
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, v33

    move/from16 v8, v44

    move/from16 v33, v7

    const/4 v7, 0x0

    goto/16 :goto_1dd

    :cond_812
    move/from16 v7, v26

    move/from16 v4, v28

    move/from16 v3, v29

    move/from16 v2, v30

    move/from16 v5, v31

    move/from16 v8, v32

    move-object/from16 v29, v6

    move/from16 v26, v11

    move/from16 v11, v21

    move/from16 v28, v24

    move/from16 v6, v27

    move/from16 v24, v33

    move/from16 v21, v10

    .line 169
    invoke-virtual {v14}, Landroid/content/res/TypedArray;->recycle()V

    .line 170
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->c:Ljoa/zipper/editor/text/TextView$BufferType;

    move/from16 v10, v25

    and-int/lit16 v13, v10, 0xfff

    const/16 v14, 0x81

    if-ne v13, v14, :cond_83b

    const/16 v28, 0x1

    :cond_83b
    if-eqz v17, :cond_874

    .line 171
    :try_start_83d
    invoke-interface/range {v17 .. v17}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2
    :try_end_845
    .catch Ljava/lang/ClassNotFoundException; {:try_start_83d .. :try_end_845} :catch_86d

    .line 172
    :try_start_845
    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/text/method/KeyListener;

    iput-object v2, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;
    :try_end_84d
    .catch Ljava/lang/InstantiationException; {:try_start_845 .. :try_end_84d} :catch_866
    .catch Ljava/lang/IllegalAccessException; {:try_start_845 .. :try_end_84d} :catch_85f

    if-eqz v10, :cond_850

    goto :goto_856

    .line 173
    :cond_850
    :try_start_850
    invoke-interface {v2}, Landroid/text/method/KeyListener;->getInputType()I

    move-result v25

    move/from16 v10, v25

    :goto_856
    iput v10, v1, Ljoa/zipper/editor/text/TextView;->O:I
    :try_end_858
    .catch Ljava/lang/IncompatibleClassChangeError; {:try_start_850 .. :try_end_858} :catch_85a

    goto/16 :goto_922

    :catch_85a
    const/4 v2, 0x1

    .line 174
    iput v2, v1, Ljoa/zipper/editor/text/TextView;->O:I

    goto/16 :goto_922

    :catch_85f
    move-exception v0

    .line 175
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :catch_866
    move-exception v0

    .line 176
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :catch_86d
    move-exception v0

    .line 177
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_874
    if-eqz v20, :cond_888

    .line 178
    invoke-interface/range {v20 .. v20}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/method/DigitsKeyListener;->getInstance(Ljava/lang/String;)Landroid/text/method/DigitsKeyListener;

    move-result-object v2

    iput-object v2, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v10, :cond_883

    goto :goto_884

    :cond_883
    const/4 v10, 0x1

    .line 179
    :goto_884
    iput v10, v1, Ljoa/zipper/editor/text/TextView;->O:I

    goto/16 :goto_922

    :cond_888
    const v14, 0x20001

    if-eqz v10, :cond_89d

    const/4 v13, 0x1

    .line 180
    invoke-direct {v1, v10, v13}, Ljoa/zipper/editor/text/TextView;->a(IZ)V

    const v2, 0x2000f

    and-int/2addr v2, v10

    if-eq v2, v14, :cond_899

    const/4 v2, 0x1

    goto :goto_89a

    :cond_899
    const/4 v2, 0x0

    :goto_89a
    move v4, v2

    goto/16 :goto_922

    :cond_89d
    if-eqz v2, :cond_8aa

    .line 181
    invoke-static {}, Landroid/text/method/DialerKeyListener;->getInstance()Landroid/text/method/DialerKeyListener;

    move-result-object v2

    iput-object v2, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    const/4 v2, 0x3

    .line 182
    iput v2, v1, Ljoa/zipper/editor/text/TextView;->O:I

    goto/16 :goto_922

    :cond_8aa
    if-eqz v12, :cond_8ce

    and-int/lit8 v2, v12, 0x2

    if-eqz v2, :cond_8b2

    const/4 v5, 0x1

    goto :goto_8b3

    :cond_8b2
    const/4 v5, 0x0

    :goto_8b3
    const/4 v6, 0x4

    and-int/lit8 v8, v12, 0x4

    if-eqz v8, :cond_8ba

    const/4 v6, 0x1

    goto :goto_8bb

    :cond_8ba
    const/4 v6, 0x0

    .line 183
    :goto_8bb
    invoke-static {v5, v6}, Landroid/text/method/DigitsKeyListener;->getInstance(ZZ)Landroid/text/method/DigitsKeyListener;

    move-result-object v5

    iput-object v5, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v2, :cond_8c6

    const/16 v2, 0x1002

    goto :goto_8c7

    :cond_8c6
    const/4 v2, 0x2

    :goto_8c7
    if-eqz v8, :cond_8cb

    or-int/lit16 v2, v2, 0x2000

    .line 184
    :cond_8cb
    iput v2, v1, Ljoa/zipper/editor/text/TextView;->O:I

    goto :goto_922

    :cond_8ce
    if-nez v8, :cond_8fc

    const/4 v2, -0x1

    if-eq v5, v2, :cond_8d4

    goto :goto_8fc

    :cond_8d4
    if-eqz v9, :cond_8e7

    .line 185
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v2

    iput-object v2, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    const/4 v2, 0x1

    .line 186
    iput v2, v1, Ljoa/zipper/editor/text/TextView;->O:I

    if-nez v4, :cond_922

    const/high16 v5, 0x20000

    or-int/2addr v5, v2

    .line 187
    iput v5, v1, Ljoa/zipper/editor/text/TextView;->O:I

    goto :goto_922

    :cond_8e7
    const/4 v2, 0x1

    const/4 v5, 0x0

    .line 188
    iput-object v5, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v6, :cond_8f9

    if-eq v6, v2, :cond_8f6

    const/4 v2, 0x2

    if-eq v6, v2, :cond_8f3

    goto :goto_922

    .line 189
    :cond_8f3
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->c:Ljoa/zipper/editor/text/TextView$BufferType;

    goto :goto_922

    .line 190
    :cond_8f6
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->b:Ljoa/zipper/editor/text/TextView$BufferType;

    goto :goto_922

    .line 191
    :cond_8f9
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->a:Ljoa/zipper/editor/text/TextView$BufferType;

    goto :goto_922

    :cond_8fc
    :goto_8fc
    if-nez v4, :cond_8ff

    goto :goto_900

    :cond_8ff
    const/4 v14, 0x1

    :goto_900
    const/4 v2, 0x1

    if-eq v5, v2, :cond_916

    const/4 v2, 0x2

    if-eq v5, v2, :cond_911

    const/4 v2, 0x3

    if-eq v5, v2, :cond_90c

    .line 192
    sget-object v2, Landroid/text/method/TextKeyListener$Capitalize;->NONE:Landroid/text/method/TextKeyListener$Capitalize;

    goto :goto_91a

    .line 193
    :cond_90c
    sget-object v2, Landroid/text/method/TextKeyListener$Capitalize;->CHARACTERS:Landroid/text/method/TextKeyListener$Capitalize;

    or-int/lit16 v14, v14, 0x1000

    goto :goto_91a

    .line 194
    :cond_911
    sget-object v2, Landroid/text/method/TextKeyListener$Capitalize;->WORDS:Landroid/text/method/TextKeyListener$Capitalize;

    or-int/lit16 v14, v14, 0x2000

    goto :goto_91a

    .line 195
    :cond_916
    sget-object v2, Landroid/text/method/TextKeyListener$Capitalize;->SENTENCES:Landroid/text/method/TextKeyListener$Capitalize;

    or-int/lit16 v14, v14, 0x4000

    .line 196
    :goto_91a
    invoke-static {v8, v2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getInstance(ZLandroid/text/method/TextKeyListener$Capitalize;)Landroid/text/method/TextKeyListener;

    move-result-object v2

    iput-object v2, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    .line 197
    iput v14, v1, Ljoa/zipper/editor/text/TextView;->O:I

    :cond_922
    :goto_922
    if-eqz v28, :cond_932

    .line 198
    iget v2, v1, Ljoa/zipper/editor/text/TextView;->O:I

    and-int/lit8 v5, v2, 0xf

    const/4 v6, 0x1

    if-ne v5, v6, :cond_933

    and-int/lit16 v2, v2, -0xff1

    or-int/lit16 v2, v2, 0x80

    .line 199
    iput v2, v1, Ljoa/zipper/editor/text/TextView;->O:I

    goto :goto_933

    :cond_932
    const/4 v6, 0x1

    :cond_933
    :goto_933
    if-eqz v3, :cond_93d

    .line 200
    iput-boolean v6, v1, Ljoa/zipper/editor/text/TextView;->o0:Z

    .line 201
    sget-object v2, Ljoa/zipper/editor/text/TextView$BufferType;->a:Ljoa/zipper/editor/text/TextView$BufferType;

    if-ne v0, v2, :cond_93d

    .line 202
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->b:Ljoa/zipper/editor/text/TextView$BufferType;

    :cond_93d
    move-object/from16 v2, v34

    move-object/from16 v3, v35

    move-object/from16 v5, v36

    move-object/from16 v6, v37

    .line 203
    invoke-virtual {v1, v2, v3, v5, v6}, Ljoa/zipper/editor/text/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    move/from16 v2, v24

    .line 204
    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setCompoundDrawablePadding(I)V

    if-eqz v4, :cond_959

    .line 205
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->setSingleLine()V

    .line 206
    iget-object v2, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-nez v2, :cond_959

    if-gez v7, :cond_959

    const/4 v7, 0x3

    :cond_959
    const/4 v2, 0x1

    if-eq v7, v2, :cond_97c

    const/4 v3, 0x2

    if-eq v7, v3, :cond_975

    const/4 v3, 0x3

    if-eq v7, v3, :cond_96f

    const/4 v4, 0x4

    if-eq v7, v4, :cond_966

    goto :goto_982

    .line 207
    :cond_966
    invoke-virtual {v1, v2}, Landroid/view/View;->setHorizontalFadingEdgeEnabled(Z)V

    .line 208
    sget-object v2, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setEllipsize(Ljoa/zipper/editor/text/TextUtils$TruncateAt;)V

    goto :goto_982

    .line 209
    :cond_96f
    sget-object v2, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->c:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setEllipsize(Ljoa/zipper/editor/text/TextUtils$TruncateAt;)V

    goto :goto_982

    :cond_975
    const/4 v3, 0x3

    .line 210
    sget-object v2, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->b:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setEllipsize(Ljoa/zipper/editor/text/TextUtils$TruncateAt;)V

    goto :goto_982

    :cond_97c
    const/4 v3, 0x3

    .line 211
    sget-object v2, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->a:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setEllipsize(Ljoa/zipper/editor/text/TextUtils$TruncateAt;)V

    :goto_982
    if-eqz v18, :cond_985

    goto :goto_98b

    :cond_985
    const/high16 v2, -0x1000000

    .line 212
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v18

    :goto_98b
    move-object/from16 v2, v18

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    move-object/from16 v2, v22

    .line 213
    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setHintTextColor(Landroid/content/res/ColorStateList;)V

    move-object/from16 v2, v23

    .line 214
    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setLinkTextColor(Landroid/content/res/ColorStateList;)V

    if-eqz v26, :cond_9a1

    move/from16 v2, v26

    .line 215
    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setHighlightColor(I)V

    :cond_9a1
    int-to-float v2, v15

    .line 216
    invoke-direct {v1, v2}, Ljoa/zipper/editor/text/TextView;->setRawTextSize(F)V

    if-eqz v28, :cond_9b0

    .line 217
    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :goto_9ae
    const/4 v9, 0x3

    goto :goto_9bb

    .line 218
    :cond_9b0
    iget v2, v1, Ljoa/zipper/editor/text/TextView;->O:I

    and-int/lit16 v2, v2, 0xfff

    const/16 v4, 0x81

    if-ne v2, v4, :cond_9b9

    goto :goto_9ae

    :cond_9b9
    move/from16 v9, v21

    .line 219
    :goto_9bb
    invoke-direct {v1, v9, v11}, Ljoa/zipper/editor/text/TextView;->d(II)V

    move/from16 v7, v38

    if-eqz v7, :cond_9cb

    move/from16 v12, v39

    move/from16 v2, v40

    move/from16 v3, v41

    .line 220
    invoke-virtual {v1, v12, v2, v3, v7}, Ljoa/zipper/editor/text/TextView;->setShadowLayer(FFFI)V

    :cond_9cb
    move/from16 v13, v42

    if-ltz v13, :cond_9de

    const/4 v2, 0x1

    new-array v3, v2, [Landroid/text/InputFilter;

    .line 221
    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v2, v13}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-virtual {v1, v3}, Ljoa/zipper/editor/text/TextView;->setFilters([Landroid/text/InputFilter;)V

    goto :goto_9e3

    .line 222
    :cond_9de
    sget-object v2, Ljoa/zipper/editor/text/TextView;->w1:[Landroid/text/InputFilter;

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setFilters([Landroid/text/InputFilter;)V

    :goto_9e3
    move-object/from16 v6, v29

    .line 223
    invoke-virtual {v1, v6, v0}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    move-object/from16 v2, v43

    if-eqz v2, :cond_9ef

    .line 224
    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 225
    :cond_9ef
    sget-object v0, Landroid/R$styleable;->View:[I

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v0, v4, v5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 226
    iget-object v2, v1, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-nez v2, :cond_a07

    iget-object v2, v1, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v2, :cond_a05

    goto :goto_a07

    :cond_a05
    const/4 v7, 0x0

    goto :goto_a08

    :cond_a07
    :goto_a07
    const/4 v7, 0x1

    .line 227
    :goto_a08
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v2

    move v3, v7

    move v4, v3

    move v5, v4

    const/4 v7, 0x0

    :goto_a10
    if-ge v7, v2, :cond_a34

    .line 228
    invoke-virtual {v0, v7}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v6

    const/16 v8, 0x13

    if-eq v6, v8, :cond_a2d

    const/16 v8, 0x1e

    if-eq v6, v8, :cond_a28

    const/16 v8, 0x1f

    if-eq v6, v8, :cond_a23

    goto :goto_a31

    .line 229
    :cond_a23
    invoke-virtual {v0, v6, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    goto :goto_a31

    .line 230
    :cond_a28
    invoke-virtual {v0, v6, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    goto :goto_a31

    .line 231
    :cond_a2d
    invoke-virtual {v0, v6, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    :goto_a31
    add-int/lit8 v7, v7, 0x1

    goto :goto_a10

    .line 232
    :cond_a34
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 233
    invoke-virtual {v1, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 234
    invoke-virtual {v1, v4}, Landroid/view/View;->setClickable(Z)V

    .line 235
    invoke-virtual {v1, v5}, Landroid/view/View;->setLongClickable(Z)V

    .line 236
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->E()V

    const/4 v2, 0x1

    .line 237
    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/TextView;->enableUndo(Z)V

    .line 238
    iget-object v0, v1, Ljoa/zipper/editor/text/TextView;->S0:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    new-instance v0, Ljoa/zipper/editor/text/TextView$1;

    invoke-direct {v0, v1}, Ljoa/zipper/editor/text/TextView$1;-><init>(Ljoa/zipper/editor/text/TextView;)V

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void

    :pswitch_data_a56
    .packed-switch 0x0
        :pswitch_183
        :pswitch_17e
        :pswitch_179
        :pswitch_174
        :pswitch_16f
        :pswitch_16a
        :pswitch_165
    .end packed-switch

    :pswitch_data_a68
    .packed-switch 0x2
        :pswitch_796
        :pswitch_774
        :pswitch_751
        :pswitch_729
        :pswitch_70b
        :pswitch_6ec
        :pswitch_6cc
        :pswitch_6ae
        :pswitch_686
        :pswitch_669
        :pswitch_64b
        :pswitch_62b
        :pswitch_60b
        :pswitch_5eb
        :pswitch_5cb
        :pswitch_5af
        :pswitch_594
        :pswitch_578
        :pswitch_553
        :pswitch_533
        :pswitch_516
        :pswitch_4f8
        :pswitch_4da
        :pswitch_4bc
        :pswitch_49e
        :pswitch_480
        :pswitch_462
        :pswitch_444
        :pswitch_423
        :pswitch_405
        :pswitch_3ef
        :pswitch_3db
        :pswitch_3b6
        :pswitch_3a3
        :pswitch_390
        :pswitch_37d
        :pswitch_36a
        :pswitch_357
        :pswitch_345
        :pswitch_333
        :pswitch_321
        :pswitch_311
        :pswitch_301
        :pswitch_2f3
        :pswitch_2e9
        :pswitch_2d0
        :pswitch_2c7
        :pswitch_2be
        :pswitch_2b5
        :pswitch_2ac
        :pswitch_2a1
        :pswitch_293
        :pswitch_287
        :pswitch_27a
        :pswitch_271
        :pswitch_266
        :pswitch_24e
        :pswitch_236
        :pswitch_220
        :pswitch_208
    .end packed-switch
.end method

.method private A()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Editable;

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->onCheckIsTextEditor()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method private B()V
    .registers 6

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    .line 3
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 4
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v2

    .line 5
    :goto_11
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-ge v1, v3, :cond_28

    .line 6
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v3, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_25

    const/4 v3, 0x1

    goto :goto_29

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_28
    const/4 v3, 0x0

    :goto_29
    const v4, 0x1020020

    if-eqz v3, :cond_45

    if-eq v0, v1, :cond_3b

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0, v2, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 8
    invoke-virtual {p0, v4}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    goto :goto_4f

    .line 9
    :cond_3b
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Editable;

    add-int/lit8 v2, v0, 0x1

    invoke-interface {v1, v0, v2}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    goto :goto_4f

    .line 10
    :cond_45
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0, v2, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 11
    invoke-virtual {p0, v4}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    :goto_4f
    return-void
.end method

.method private C()V
    .registers 6

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->h0:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Editable;

    if-eqz v0, :cond_2c

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_2c

    .line 2
    :cond_11
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    if-nez v0, :cond_1c

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/TextView$Blink;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$Blink;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    .line 4
    :cond_1c
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    invoke-virtual {v0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    iget-wide v1, p0, Ljoa/zipper/editor/text/TextView;->f0:J

    const-wide/16 v3, 0x1f4

    add-long/2addr v1, v3

    invoke-virtual {v0, v0, v1, v2}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    return-void

    .line 6
    :cond_2c
    :goto_2c
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    if-eqz v0, :cond_33

    .line 7
    invoke-virtual {v0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_33
    return-void
.end method

.method private D()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    instance-of v1, v0, Ljoa/zipper/editor/text/BoringLayout;

    if-eqz v1, :cond_e

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->M0:Ljoa/zipper/editor/text/BoringLayout;

    if-nez v1, :cond_e

    .line 2
    check-cast v0, Ljoa/zipper/editor/text/BoringLayout;

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->M0:Ljoa/zipper/editor/text/BoringLayout;

    .line 3
    :cond_e
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    instance-of v1, v0, Ljoa/zipper/editor/text/BoringLayout;

    if-eqz v1, :cond_1c

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->N0:Ljoa/zipper/editor/text/BoringLayout;

    if-nez v1, :cond_1c

    .line 4
    check-cast v0, Ljoa/zipper/editor/text/BoringLayout;

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->N0:Ljoa/zipper/editor/text/BoringLayout;

    :cond_1c
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    return-void
.end method

.method private E()V
    .registers 5

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 2
    instance-of v1, v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1c

    .line 3
    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 4
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v1, 0x3e8

    if-lt v0, v1, :cond_1a

    const/16 v1, 0x7cf

    if-le v0, v1, :cond_1c

    :cond_1a
    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    if-eqz v0, :cond_29

    .line 5
    iget-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->h0:Z

    if-eqz v1, :cond_29

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v1, :cond_29

    const/4 v1, 0x1

    goto :goto_2a

    :cond_29
    const/4 v1, 0x0

    :goto_2a
    iput-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->k0:Z

    if-eqz v0, :cond_39

    .line 6
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->J()Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v0, :cond_39

    goto :goto_3a

    :cond_39
    const/4 v2, 0x0

    :goto_3a
    iput-boolean v2, p0, Ljoa/zipper/editor/text/TextView;->l0:Z

    .line 7
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->k0:Z

    const/4 v1, 0x0

    if-nez v0, :cond_43

    .line 8
    iput-object v1, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    .line 9
    :cond_43
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->l0:Z

    if-nez v0, :cond_4c

    .line 10
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    .line 11
    iput-object v1, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    :cond_4c
    return-void
.end method

.method private F()V
    .registers 4

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 2
    :cond_7
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->r:I

    const/4 v2, 0x1

    if-nez v1, :cond_12

    .line 3
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 4
    iput v2, p0, Ljoa/zipper/editor/text/TextView;->r:I

    goto :goto_17

    :cond_12
    const/4 v0, 0x2

    if-ne v1, v0, :cond_17

    .line 5
    iput v2, p0, Ljoa/zipper/editor/text/TextView;->r:I

    :cond_17
    :goto_17
    return-void
.end method

.method private G()Z
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 2
    :cond_6
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->D0:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_c

    return v2

    .line 3
    :cond_c
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    and-int/lit8 v3, v0, 0xf

    if-ne v3, v2, :cond_1d

    and-int/lit16 v0, v0, 0xff0

    const/16 v3, 0x20

    if-eq v0, v3, :cond_1c

    const/16 v3, 0x30

    if-ne v0, v3, :cond_1d

    :cond_1c
    return v2

    :cond_1d
    return v1
.end method

.method private H()V
    .registers 8

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_a

    .line 2
    iput-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->x:Z

    return-void

    .line 3
    :cond_a
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    if-nez v0, :cond_48

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c005d

    const/4 v3, 0x0

    .line 5
    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/text/TextView;

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 7
    new-instance v3, Ljoa/zipper/editor/text/TextView$ErrorPopup;

    const/high16 v4, 0x43480000    # 200.0f

    mul-float v4, v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    float-to-int v4, v4

    const/high16 v6, 0x42480000    # 50.0f

    mul-float v2, v2, v6

    add-float/2addr v2, v5

    float-to-int v2, v2

    invoke-direct {v3, v0, v4, v2}, Ljoa/zipper/editor/text/TextView$ErrorPopup;-><init>(Ljoa/zipper/editor/text/TextView;II)V

    iput-object v3, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    const/4 v0, 0x0

    .line 8
    invoke-virtual {v3, v0}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 10
    :cond_48
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/text/TextView;

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    invoke-direct {p0, v1, v2, v0}, Ljoa/zipper/editor/text/TextView;->a(Landroid/widget/PopupWindow;Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView;)V

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->getErrorX()I

    move-result v1

    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->getErrorY()I

    move-result v2

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isAboveAnchor()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView$ErrorPopup;->a(Z)V

    return-void
.end method

.method private I()V
    .registers 4

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->n0:Z

    if-nez v0, :cond_f

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    if-eq v1, v2, :cond_f

    const/4 v0, 0x1

    :cond_f
    if-eqz v0, :cond_29

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->x()V

    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->n0:Z

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    invoke-static {v0, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    :cond_29
    return-void
.end method

.method private J()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Spannable;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v0, :cond_12

    .line 2
    invoke-interface {v0}, Ljoa/zipper/editor/text/MovementMethod;->canSelectArbitrarily()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method private K()V
    .registers 7

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->c:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    .line 2
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->d:I

    const/4 v3, 0x1

    if-eq v0, v1, :cond_14

    .line 3
    iput v0, p0, Ljoa/zipper/editor/text/TextView;->d:I

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 4
    :goto_15
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->f:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_2a

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v4

    invoke-virtual {v1, v4, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    .line 6
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v5, v4, Landroid/text/TextPaint;->linkColor:I

    if-eq v1, v5, :cond_2a

    .line 7
    iput v1, v4, Landroid/text/TextPaint;->linkColor:I

    const/4 v0, 0x1

    .line 8
    :cond_2a
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->e:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_45

    .line 9
    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v4

    invoke-virtual {v1, v4, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    .line 10
    iget v2, p0, Ljoa/zipper/editor/text/TextView;->g:I

    if-eq v1, v2, :cond_45

    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_45

    .line 11
    iput v1, p0, Ljoa/zipper/editor/text/TextView;->g:I

    goto :goto_46

    :cond_45
    move v3, v0

    :goto_46
    if-eqz v3, :cond_4b

    .line 12
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_4b
    return-void
.end method

.method private L()I
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v0

    iget v1, p0, Landroid/view/View;->mScrollX:I

    sub-int/2addr v0, v1

    return v0
.end method

.method private M()I
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v0

    iget v1, p0, Landroid/view/View;->mScrollY:I

    sub-int/2addr v0, v1

    .line 2
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v1, v1, 0x70

    const/16 v2, 0x30

    if-eq v1, v2, :cond_15

    const/4 v1, 0x0

    .line 3
    invoke-direct {p0, v1}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result v1

    add-int/2addr v0, v1

    :cond_15
    return v0
.end method

.method private a(F)F
    .registers 4

    .line 329
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    const/4 v0, 0x0

    .line 330
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 331
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 332
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p1, v0

    return p1
.end method

.method private a(IF)I
    .registers 4

    .line 333
    invoke-direct {p0, p2}, Ljoa/zipper/editor/text/TextView;->a(F)F

    move-result p2

    .line 334
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1
.end method

.method private a(ILandroid/view/KeyEvent;Landroid/view/KeyEvent;)I
    .registers 11

    .line 93
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-eq p1, v0, :cond_47

    const/16 v0, 0x17

    if-eq p1, v0, :cond_40

    const/16 v0, 0x42

    if-eq p1, v0, :cond_17

    goto :goto_4f

    .line 94
    :cond_17
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v0

    and-int/2addr v0, v2

    if-nez v0, :cond_4f

    .line 95
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-eqz v0, :cond_31

    .line 96
    iget-object v0, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->f:Ljoa/zipper/editor/text/TextView$OnEditorActionListener;

    if-eqz v0, :cond_31

    .line 97
    invoke-interface {v0, p0, v1, p2}, Ljoa/zipper/editor/text/TextView$OnEditorActionListener;->onEditorAction(Ljoa/zipper/editor/text/TextView;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 98
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iput-boolean v3, p1, Ljoa/zipper/editor/text/TextView$InputContentType;->g:Z

    return v4

    .line 99
    :cond_31
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_3f

    .line 100
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->G()Z

    move-result v0

    if-eqz v0, :cond_4f

    :cond_3f
    return v4

    .line 101
    :cond_40
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->G()Z

    move-result v0

    if-eqz v0, :cond_4f

    return v1

    .line 102
    :cond_47
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->n0:Z

    if-eqz v0, :cond_4f

    .line 103
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    return v4

    .line 104
    :cond_4f
    :goto_4f
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v0, :cond_a7

    .line 105
    iput-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->v:Z

    const/4 v0, 0x0

    if-eqz p3, :cond_83

    .line 106
    :try_start_58
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->beginBatchEdit()V

    .line 107
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    iget-object v6, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v6, Landroid/text/Editable;

    invoke-interface {v5, p0, v6, p3}, Landroid/text/method/KeyListener;->onKeyOther(Landroid/view/View;Landroid/text/Editable;Landroid/view/KeyEvent;)Z

    move-result v5

    .line 108
    iget-object v6, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    if-eqz v6, :cond_70

    iget-boolean v6, p0, Ljoa/zipper/editor/text/TextView;->v:Z

    if-nez v6, :cond_70

    .line 109
    invoke-virtual {p0, v0, v0}, Ljoa/zipper/editor/text/TextView;->setError(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V
    :try_end_70
    .catch Ljava/lang/AbstractMethodError; {:try_start_58 .. :try_end_70} :catch_80
    .catchall {:try_start_58 .. :try_end_70} :catchall_7b

    :cond_70
    if-eqz v5, :cond_76

    .line 110
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    return v4

    :cond_76
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    const/4 v5, 0x0

    goto :goto_84

    :catchall_7b
    move-exception p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    .line 111
    throw p1

    .line 112
    :catch_80
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    :cond_83
    const/4 v5, 0x1

    :goto_84
    if-eqz v5, :cond_a7

    .line 113
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->beginBatchEdit()V

    .line 114
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    iget-object v6, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v6, Landroid/text/Editable;

    invoke-interface {v5, p0, v6, p1, p2}, Landroid/text/method/KeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result v5

    if-eqz v5, :cond_a4

    .line 115
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    .line 116
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    if-eqz p1, :cond_a3

    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->v:Z

    if-nez p1, :cond_a3

    .line 117
    invoke-virtual {p0, v0, v0}, Ljoa/zipper/editor/text/TextView;->setError(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V

    :cond_a3
    return v3

    .line 118
    :cond_a4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->endBatchEdit()V

    .line 119
    :cond_a7
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v0, :cond_ce

    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v5, :cond_ce

    if-eqz p3, :cond_bf

    .line 120
    :try_start_b1
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v5, Landroid/text/Spannable;

    invoke-interface {v0, p0, v5, p3}, Ljoa/zipper/editor/text/MovementMethod;->onKeyOther(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z

    move-result p3
    :try_end_b9
    .catch Ljava/lang/AbstractMethodError; {:try_start_b1 .. :try_end_b9} :catch_be

    if-eqz p3, :cond_bc

    return v4

    :cond_bc
    const/4 v3, 0x0

    goto :goto_bf

    :catch_be
    nop

    :cond_bf
    :goto_bf
    if-eqz v3, :cond_ce

    .line 121
    iget-object p3, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-interface {p3, p0, v0, p1, p2}, Ljoa/zipper/editor/text/MovementMethod;->onKeyDown(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_ce

    return v2

    :cond_ce
    return v1
.end method

.method private static a(Ljoa/zipper/editor/text/Layout;)I
    .registers 7

    .line 226
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    .line 227
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    add-int/lit8 v4, v0, -0x1

    if-ge v3, v4, :cond_21

    .line 228
    invoke-virtual {p0, v3}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-interface {v1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    if-eq v4, v5, :cond_1e

    const/4 p0, -0x1

    return p0

    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_21
    const/4 v1, 0x0

    :goto_22
    if-ge v2, v0, :cond_2f

    .line 229
    invoke-virtual {p0, v2}, Ljoa/zipper/editor/text/Layout;->getLineWidth(I)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 230
    :cond_2f
    invoke-static {v1}, Landroid/util/FloatMath;->ceil(F)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private a(Ljoa/zipper/editor/text/Layout;Z)I
    .registers 9

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    .line 231
    :cond_4
    invoke-virtual {p1}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    .line 232
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v2

    add-int/2addr v1, v2

    .line 233
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v2

    .line 234
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v3, :cond_25

    .line 235
    iget v4, v3, Ljoa/zipper/editor/text/TextView$Drawables;->l:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 236
    iget v4, v3, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_25
    add-int/2addr v2, v1

    .line 237
    iget v4, p0, Ljoa/zipper/editor/text/TextView;->w0:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_4d

    if-eqz p2, :cond_53

    .line 238
    iget p2, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    if-le v0, p2, :cond_53

    .line 239
    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result p2

    .line 240
    invoke-virtual {p1}, Ljoa/zipper/editor/text/Layout;->getBottomPadding()I

    move-result p1

    add-int/2addr p2, p1

    if-eqz v3, :cond_48

    .line 241
    iget p1, v3, Ljoa/zipper/editor/text/TextView$Drawables;->l:I

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 242
    iget p2, v3, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    :cond_48
    add-int v2, p2, v1

    .line 243
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    goto :goto_53

    .line 244
    :cond_4d
    iget p1, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 245
    :cond_53
    :goto_53
    iget p1, p0, Ljoa/zipper/editor/text/TextView;->y0:I

    if-ne p1, v5, :cond_66

    .line 246
    iget p1, p0, Ljoa/zipper/editor/text/TextView;->x0:I

    if-ge v0, p1, :cond_6c

    .line 247
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLineHeight()I

    move-result p1

    iget p2, p0, Ljoa/zipper/editor/text/TextView;->x0:I

    sub-int/2addr p2, v0

    mul-int p1, p1, p2

    add-int/2addr v2, p1

    goto :goto_6c

    .line 248
    :cond_66
    iget p1, p0, Ljoa/zipper/editor/text/TextView;->x0:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 249
    :cond_6c
    :goto_6c
    invoke-virtual {p0}, Landroid/view/View;->getSuggestedMinimumHeight()I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private a(Z)I
    .registers 5

    .line 84
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v0, v0, 0x70

    .line 85
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez p1, :cond_15

    .line 86
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_15

    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_15

    move-object v1, p1

    :cond_15
    const/16 p1, 0x50

    if-eq v0, p1, :cond_49

    .line 87
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-ne v1, p1, :cond_2b

    .line 88
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v2

    sub-int/2addr p1, v2

    .line 89
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v2

    goto :goto_38

    .line 90
    :cond_2b
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v2

    sub-int/2addr p1, v2

    .line 91
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v2

    :goto_38
    sub-int/2addr p1, v2

    .line 92
    invoke-virtual {v1}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v1

    if-ge v1, p1, :cond_49

    const/16 v2, 0x30

    if-ne v0, v2, :cond_45

    sub-int/2addr p1, v1

    goto :goto_4a

    :cond_45
    sub-int/2addr p1, v1

    shr-int/lit8 p1, p1, 0x1

    goto :goto_4a

    :cond_49
    const/4 p1, 0x0

    :goto_4a
    return p1
.end method

.method static synthetic a(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/UndoBuffer;
    .registers 1

    .line 2
    iget-object p0, p0, Ljoa/zipper/editor/text/TextView;->Q0:Ljoa/zipper/editor/text/UndoBuffer;

    return-object p0
.end method

.method private a(I)V
    .registers 8

    const-string v0, "\'"

    const-string v1, "\""

    const-string v2, ")"

    const-string v3, "("

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch p1, :pswitch_data_98

    :pswitch_d
    move-object p1, v2

    move-object v0, v3

    goto :goto_3a

    .line 346
    :pswitch_10
    invoke-direct {p0, v5, v4}, Ljoa/zipper/editor/text/TextView;->b(ZZ)Ljava/lang/String;

    move-result-object v0

    .line 347
    invoke-direct {p0, v5, v5}, Ljoa/zipper/editor/text/TextView;->b(ZZ)Ljava/lang/String;

    move-result-object p1

    goto :goto_3a

    .line 348
    :pswitch_19
    invoke-direct {p0, v4, v4}, Ljoa/zipper/editor/text/TextView;->b(ZZ)Ljava/lang/String;

    move-result-object v0

    .line 349
    invoke-direct {p0, v4, v5}, Ljoa/zipper/editor/text/TextView;->b(ZZ)Ljava/lang/String;

    move-result-object p1

    goto :goto_3a

    :pswitch_22
    move-object p1, v0

    goto :goto_3a

    :pswitch_24
    move-object p1, v1

    move-object v0, p1

    goto :goto_3a

    :pswitch_27
    const-string v0, "/* "

    const-string p1, " */"

    goto :goto_3a

    :pswitch_2c
    const-string v0, "< "

    const-string p1, " />"

    goto :goto_3a

    :pswitch_31
    const-string v0, "["

    const-string p1, "]"

    goto :goto_3a

    :pswitch_36
    const-string v0, "{"

    const-string p1, "}"

    .line 350
    :goto_3a
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    .line 351
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    .line 352
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    .line 353
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 354
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ne v3, v1, :cond_7c

    .line 355
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v2, Landroid/text/Editable;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, v3, v1, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 356
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v1, p1

    .line 357
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p1, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    goto :goto_96

    .line 358
    :cond_7c
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v2, Landroid/text/Editable;

    invoke-interface {v2, v3, v3, v0}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 359
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v1, v0

    .line 360
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Editable;

    invoke-interface {v0, v1, v1, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 361
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p1, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    :goto_96
    return-void

    nop

    :pswitch_data_98
    .packed-switch 0x2b
        :pswitch_d
        :pswitch_36
        :pswitch_31
        :pswitch_2c
        :pswitch_27
        :pswitch_24
        :pswitch_22
        :pswitch_19
        :pswitch_10
    .end packed-switch
.end method

.method private a(IZ)V
    .registers 7

    and-int/lit8 v0, p1, 0xf

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_29

    const v0, 0x8000

    and-int/2addr v0, p1

    if-eqz v0, :cond_d

    const/4 v1, 0x1

    :cond_d
    and-int/lit16 v0, p1, 0x1000

    if-eqz v0, :cond_14

    .line 56
    sget-object v0, Landroid/text/method/TextKeyListener$Capitalize;->CHARACTERS:Landroid/text/method/TextKeyListener$Capitalize;

    goto :goto_24

    :cond_14
    and-int/lit16 v0, p1, 0x2000

    if-eqz v0, :cond_1b

    .line 57
    sget-object v0, Landroid/text/method/TextKeyListener$Capitalize;->WORDS:Landroid/text/method/TextKeyListener$Capitalize;

    goto :goto_24

    :cond_1b
    and-int/lit16 v0, p1, 0x4000

    if-eqz v0, :cond_22

    .line 58
    sget-object v0, Landroid/text/method/TextKeyListener$Capitalize;->SENTENCES:Landroid/text/method/TextKeyListener$Capitalize;

    goto :goto_24

    .line 59
    :cond_22
    sget-object v0, Landroid/text/method/TextKeyListener$Capitalize;->NONE:Landroid/text/method/TextKeyListener$Capitalize;

    .line 60
    :goto_24
    invoke-static {v1, v0}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getInstance(ZLandroid/text/method/TextKeyListener$Capitalize;)Landroid/text/method/TextKeyListener;

    move-result-object v0

    goto :goto_65

    :cond_29
    const/4 v3, 0x2

    if-ne v0, v3, :cond_3d

    and-int/lit16 v0, p1, 0x1000

    if-eqz v0, :cond_32

    const/4 v0, 0x1

    goto :goto_33

    :cond_32
    const/4 v0, 0x0

    :goto_33
    and-int/lit16 v3, p1, 0x2000

    if-eqz v3, :cond_38

    const/4 v1, 0x1

    .line 61
    :cond_38
    invoke-static {v0, v1}, Landroid/text/method/DigitsKeyListener;->getInstance(ZZ)Landroid/text/method/DigitsKeyListener;

    move-result-object v0

    goto :goto_65

    :cond_3d
    const/4 v1, 0x4

    if-ne v0, v1, :cond_59

    and-int/lit16 v0, p1, 0xff0

    const/16 v1, 0x10

    if-eq v0, v1, :cond_54

    const/16 v1, 0x20

    if-eq v0, v1, :cond_4f

    .line 62
    invoke-static {}, Landroid/text/method/DateTimeKeyListener;->getInstance()Landroid/text/method/DateTimeKeyListener;

    move-result-object v0

    goto :goto_65

    .line 63
    :cond_4f
    invoke-static {}, Landroid/text/method/TimeKeyListener;->getInstance()Landroid/text/method/TimeKeyListener;

    move-result-object v0

    goto :goto_65

    .line 64
    :cond_54
    invoke-static {}, Landroid/text/method/DateKeyListener;->getInstance()Landroid/text/method/DateKeyListener;

    move-result-object v0

    goto :goto_65

    :cond_59
    const/4 v1, 0x3

    if-ne v0, v1, :cond_61

    .line 65
    invoke-static {}, Landroid/text/method/DialerKeyListener;->getInstance()Landroid/text/method/DialerKeyListener;

    move-result-object v0

    goto :goto_65

    .line 66
    :cond_61
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v0

    .line 67
    :goto_65
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setRawInputType(I)V

    if-eqz p2, :cond_6d

    .line 68
    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    goto :goto_70

    .line 69
    :cond_6d
    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/TextView;->setKeyListenerOnly(Landroid/text/method/KeyListener;)V

    :goto_70
    return-void
.end method

.method private a(Landroid/graphics/Rect;)V
    .registers 4

    .line 253
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->L()I

    move-result v0

    .line 254
    iget v1, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->left:I

    .line 255
    iget v1, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->right:I

    .line 256
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->M()I

    move-result v0

    .line 257
    iget v1, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->top:I

    .line 258
    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method private a(Landroid/graphics/Rect;I)V
    .registers 5

    .line 250
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView;->a(Landroid/graphics/Rect;)V

    if-nez p2, :cond_e

    .line 251
    iget v0, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 252
    :cond_e
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p2, v0, :cond_21

    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v0

    add-int/2addr p2, v0

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    :cond_21
    return-void
.end method

.method private a(Landroid/text/Editable;[Landroid/text/InputFilter;)V
    .registers 6

    .line 78
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    instance-of v0, v0, Landroid/text/InputFilter;

    if-eqz v0, :cond_1b

    .line 79
    array-length v0, p2

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Landroid/text/InputFilter;

    .line 80
    array-length v1, p2

    const/4 v2, 0x0

    invoke-static {p2, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 81
    array-length p2, p2

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    check-cast v1, Landroid/text/InputFilter;

    aput-object v1, v0, p2

    .line 82
    invoke-interface {p1, v0}, Landroid/text/Editable;->setFilters([Landroid/text/InputFilter;)V

    goto :goto_1e

    .line 83
    :cond_1b
    invoke-interface {p1, p2}, Landroid/text/Editable;->setFilters([Landroid/text/InputFilter;)V

    :goto_1e
    return-void
.end method

.method static a(Landroid/text/Spannable;II)V
    .registers 4

    .line 153
    const-class v0, Landroid/text/ParcelableSpan;

    invoke-interface {p0, p1, p2, v0}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    .line 154
    array-length p2, p1

    :goto_7
    if-lez p2, :cond_11

    add-int/lit8 p2, p2, -0x1

    .line 155
    aget-object v0, p1, p2

    invoke-interface {p0, v0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    goto :goto_7

    :cond_11
    return-void
.end method

.method private a(Landroid/widget/PopupWindow;Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView;)V
    .registers 15

    .line 70
    invoke-virtual {p3}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p3}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    .line 71
    invoke-virtual {p3}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    invoke-virtual {p3}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    add-int/2addr v1, v2

    .line 72
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    if-gez v2, :cond_1e

    const/16 v2, 0xc8

    const/16 v6, 0xc8

    goto :goto_1f

    :cond_1e
    move v6, v2

    .line 73
    :goto_1f
    new-instance v2, Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {p3}, Ljoa/zipper/editor/text/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    sget-object v7, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v3, v2

    move-object v4, p2

    invoke-direct/range {v3 .. v10}, Ljoa/zipper/editor/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZ)V

    const/4 p2, 0x0

    const/4 p3, 0x0

    .line 74
    :goto_32
    invoke-virtual {v2}, Ljoa/zipper/editor/text/StaticLayout;->getLineCount()I

    move-result v3

    if-ge p3, v3, :cond_43

    .line 75
    invoke-virtual {v2, p3}, Ljoa/zipper/editor/text/Layout;->getLineWidth(I)F

    move-result v3

    invoke-static {p2, v3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    add-int/lit8 p3, p3, 0x1

    goto :goto_32

    :cond_43
    float-to-double p2, p2

    .line 76
    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p2

    double-to-int p2, p2

    add-int/2addr v0, p2

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 77
    invoke-virtual {v2}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result p2

    add-int/2addr v1, p2

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    return-void
.end method

.method private a(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;ZI)V
    .registers 20

    move-object v0, p0

    move-object/from16 v1, p2

    const-string v2, ""

    if-nez p1, :cond_9

    move-object v3, v2

    goto :goto_b

    :cond_9
    move-object/from16 v3, p1

    .line 8
    :goto_b
    iget-boolean v4, v0, Ljoa/zipper/editor/text/TextView;->a0:Z

    if-nez v4, :cond_16

    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextScaleX(F)V

    .line 9
    :cond_16
    instance-of v4, v3, Landroid/text/Spanned;

    const/4 v5, 0x1

    if-eqz v4, :cond_2e

    move-object v4, v3

    check-cast v4, Landroid/text/Spanned;

    sget-object v6, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    .line 10
    invoke-interface {v4, v6}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    if-ltz v4, :cond_2e

    .line 11
    invoke-virtual {p0, v5}, Landroid/view/View;->setHorizontalFadingEdgeEnabled(Z)V

    .line 12
    sget-object v4, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v4}, Ljoa/zipper/editor/text/TextView;->setEllipsize(Ljoa/zipper/editor/text/TextUtils$TruncateAt;)V

    .line 13
    :cond_2e
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->O0:[Landroid/text/InputFilter;

    array-length v4, v4

    const/4 v6, 0x0

    const/4 v14, 0x0

    :goto_33
    if-ge v14, v4, :cond_4d

    .line 14
    iget-object v7, v0, Ljoa/zipper/editor/text/TextView;->O0:[Landroid/text/InputFilter;

    aget-object v7, v7, v14

    const/4 v9, 0x0

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v10

    sget-object v11, Ljoa/zipper/editor/text/TextView;->x1:Landroid/text/Spanned;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v8, v3

    invoke-interface/range {v7 .. v13}, Landroid/text/InputFilter;->filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    move-result-object v7

    if-eqz v7, :cond_4a

    move-object v3, v7

    :cond_4a
    add-int/lit8 v14, v14, 0x1

    goto :goto_33

    :cond_4d
    if-eqz p3, :cond_68

    .line 15
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    if-eqz v4, :cond_61

    .line 16
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 17
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v7

    invoke-direct {p0, v4, v6, v2, v7}, Ljoa/zipper/editor/text/TextView;->d(Ljava/lang/CharSequence;III)V

    goto :goto_6a

    .line 18
    :cond_61
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-direct {p0, v2, v6, v6, v4}, Ljoa/zipper/editor/text/TextView;->d(Ljava/lang/CharSequence;III)V

    :cond_68
    move/from16 v2, p4

    .line 19
    :goto_6a
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    if-eqz v4, :cond_75

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-eqz v4, :cond_75

    goto :goto_76

    :cond_75
    const/4 v5, 0x0

    .line 20
    :goto_76
    sget-object v4, Ljoa/zipper/editor/text/TextView$BufferType;->c:Ljoa/zipper/editor/text/TextView$BufferType;

    if-eq v1, v4, :cond_9a

    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-nez v4, :cond_9a

    if-eqz v5, :cond_81

    goto :goto_9a

    .line 21
    :cond_81
    sget-object v4, Ljoa/zipper/editor/text/TextView$BufferType;->b:Ljoa/zipper/editor/text/TextView$BufferType;

    if-eq v1, v4, :cond_93

    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v4, :cond_8a

    goto :goto_93

    .line 22
    :cond_8a
    instance-of v4, v3, Ljoa/zipper/editor/text/TextView$CharWrapper;

    if-nez v4, :cond_b6

    .line 23
    invoke-static {v3}, Ljoa/zipper/editor/text/TextUtils;->stringOrSpannedString(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    goto :goto_b6

    .line 24
    :cond_93
    :goto_93
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->n:Landroid/text/Spannable$Factory;

    invoke-virtual {v4, v3}, Landroid/text/Spannable$Factory;->newSpannable(Ljava/lang/CharSequence;)Landroid/text/Spannable;

    move-result-object v3

    goto :goto_b6

    .line 25
    :cond_9a
    :goto_9a
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->m:Landroid/text/Editable$Factory;

    invoke-virtual {v4, v3}, Landroid/text/Editable$Factory;->newEditable(Ljava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object v3

    .line 26
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->O0:[Landroid/text/InputFilter;

    invoke-direct {p0, v3, v4}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Editable;[Landroid/text/InputFilter;)V

    .line 27
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v7, "input_method"

    invoke-virtual {v4, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v4, :cond_b6

    .line 28
    invoke-virtual {v4, p0}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 29
    :cond_b6
    :goto_b6
    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->N:Ljoa/zipper/editor/text/TextView$BufferType;

    .line 30
    iput-object v3, v0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    .line 31
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    if-nez v1, :cond_c1

    .line 32
    iput-object v3, v0, Ljoa/zipper/editor/text/TextView;->M:Ljava/lang/CharSequence;

    goto :goto_c7

    .line 33
    :cond_c1
    invoke-interface {v1, v3, p0}, Landroid/text/method/TransformationMethod;->getTransformation(Ljava/lang/CharSequence;Landroid/view/View;)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->M:Ljava/lang/CharSequence;

    .line 34
    :goto_c7
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 35
    instance-of v4, v3, Landroid/text/Spannable;

    if-eqz v4, :cond_119

    .line 36
    move-object v4, v3

    check-cast v4, Landroid/text/Spannable;

    .line 37
    invoke-interface {v4}, Landroid/text/Spannable;->length()I

    move-result v7

    const-class v8, Ljoa/zipper/editor/text/TextView$ChangeWatcher;

    invoke-interface {v4, v6, v7, v8}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljoa/zipper/editor/text/TextView$ChangeWatcher;

    .line 38
    array-length v8, v7

    const/4 v9, 0x0

    :goto_e0
    if-ge v9, v8, :cond_ea

    .line 39
    aget-object v10, v7, v9

    invoke-interface {v4, v10}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_e0

    .line 40
    :cond_ea
    iget-object v7, v0, Ljoa/zipper/editor/text/TextView;->U:Ljoa/zipper/editor/text/TextView$ChangeWatcher;

    if-nez v7, :cond_f6

    .line 41
    new-instance v7, Ljoa/zipper/editor/text/TextView$ChangeWatcher;

    const/4 v8, 0x0

    invoke-direct {v7, p0, v8}, Ljoa/zipper/editor/text/TextView$ChangeWatcher;-><init>(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/TextView$1;)V

    iput-object v7, v0, Ljoa/zipper/editor/text/TextView;->U:Ljoa/zipper/editor/text/TextView$ChangeWatcher;

    .line 42
    :cond_f6
    iget-object v7, v0, Ljoa/zipper/editor/text/TextView;->U:Ljoa/zipper/editor/text/TextView$ChangeWatcher;

    sget v8, Ljoa/zipper/editor/text/TextView;->s1:I

    shl-int/lit8 v8, v8, 0x10

    const/16 v9, 0x12

    or-int/2addr v8, v9

    invoke-interface {v4, v7, v6, v1, v8}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 43
    iget-object v7, v0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v7, :cond_109

    .line 44
    invoke-interface {v4, v7, v6, v1, v9}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 45
    :cond_109
    iget-object v7, v0, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    if-eqz v7, :cond_110

    .line 46
    invoke-interface {v4, v7, v6, v1, v9}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 47
    :cond_110
    iget-object v7, v0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v7, :cond_119

    .line 48
    invoke-interface {v7, p0, v4}, Ljoa/zipper/editor/text/MovementMethod;->initialize(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)V

    .line 49
    iput-boolean v6, v0, Ljoa/zipper/editor/text/TextView;->z:Z

    .line 50
    :cond_119
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v4, :cond_120

    .line 51
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->r()V

    .line 52
    :cond_120
    invoke-virtual {p0, v3, v6, v2, v1}, Ljoa/zipper/editor/text/TextView;->c(Ljava/lang/CharSequence;III)V

    .line 53
    invoke-virtual {p0, v3, v6, v2, v1}, Ljoa/zipper/editor/text/TextView;->b(Ljava/lang/CharSequence;III)V

    if-eqz v5, :cond_12d

    .line 54
    check-cast v3, Landroid/text/Editable;

    invoke-virtual {p0, v3}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Editable;)V

    .line 55
    :cond_12d
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->E()V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/text/TextView;Landroid/graphics/Rect;)V
    .registers 2

    .line 3
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView;->a(Landroid/graphics/Rect;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/text/TextView;Ljava/lang/CharSequence;III)V
    .registers 5

    .line 5
    invoke-direct {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/TextView;->d(Ljava/lang/CharSequence;III)V

    return-void
.end method

.method private a(ZZ)V
    .registers 3

    .line 259
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->D0:Z

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    .line 260
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setLines(I)V

    .line 261
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setHorizontallyScrolling(Z)V

    if-eqz p2, :cond_25

    .line 262
    invoke-static {}, Landroid/text/method/SingleLineTransformationMethod;->getInstance()Landroid/text/method/SingleLineTransformationMethod;

    move-result-object p1

    .line 263
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_25

    :cond_15
    const p1, 0x7fffffff

    .line 264
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setMaxLines(I)V

    const/4 p1, 0x0

    .line 265
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setHorizontallyScrolling(Z)V

    if-eqz p2, :cond_25

    const/4 p1, 0x0

    .line 266
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :cond_25
    :goto_25
    return-void
.end method

.method private a(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_1e

    if-nez p2, :cond_6

    goto :goto_1e

    .line 6
    :cond_6
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-eq v1, v2, :cond_11

    return v0

    .line 7
    :cond_11
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1e
    :goto_1e
    return v0
.end method

.method static synthetic a(Ljoa/zipper/editor/text/TextView;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/text/TextView;->a(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Ljoa/zipper/editor/text/TextView;Z)Z
    .registers 2

    .line 4
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->a1:Z

    return p1
.end method

.method private b(F)I
    .registers 4

    .line 27
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    const/4 v0, 0x0

    .line 28
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 29
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 30
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p1, v0

    .line 31
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result p1

    return p1
.end method

.method private b(II)I
    .registers 5

    .line 32
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingLeft()I

    move-result v0

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    .line 33
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 34
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 35
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    add-int/2addr p2, v0

    .line 36
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1
.end method

.method private b(Z)I
    .registers 5

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v0, v0, 0x70

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez p1, :cond_15

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_15

    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_15

    move-object v1, p1

    :cond_15
    const/16 p1, 0x30

    if-eq v0, p1, :cond_49

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-ne v1, p1, :cond_2b

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v2

    sub-int/2addr p1, v2

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v2

    goto :goto_38

    .line 8
    :cond_2b
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v2

    sub-int/2addr p1, v2

    .line 9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v2

    :goto_38
    sub-int/2addr p1, v2

    .line 10
    invoke-virtual {v1}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v1

    if-ge v1, p1, :cond_49

    const/16 v2, 0x50

    if-ne v0, v2, :cond_45

    sub-int/2addr p1, v1

    goto :goto_4a

    :cond_45
    sub-int/2addr p1, v1

    shr-int/lit8 p1, p1, 0x1

    goto :goto_4a

    :cond_49
    const/4 p1, 0x0

    :goto_4a
    return p1
.end method

.method private b(ZZ)Ljava/lang/String;
    .registers 5

    .line 38
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p1, :cond_e

    const p1, 0x7f0e011c

    goto :goto_11

    :cond_e
    const p1, 0x7f0e005e

    :goto_11
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_23

    const/4 p2, 0x0

    goto :goto_24

    :cond_23
    const/4 p2, 0x2

    :goto_24
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static synthetic b(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/Layout;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    return-object p0
.end method

.method private b(III)V
    .registers 7

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez v0, :cond_8

    .line 12
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_6f

    :cond_8
    if-gez p1, :cond_e

    if-gez p2, :cond_e

    if-ltz p3, :cond_6f

    .line 13
    :cond_e
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 14
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 15
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {p2, v0}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result p2

    .line 16
    iget-object p3, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {p3, p2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result p3

    if-lez p2, :cond_35

    .line 17
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    add-int/lit8 v2, p2, -0x1

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/Layout;->getLineDescent(I)I

    move-result v1

    sub-int/2addr p3, v1

    :cond_35
    if-ne v0, p1, :cond_38

    goto :goto_3e

    .line 18
    :cond_38
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {p2, p1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result p2

    .line 19
    :goto_3e
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    const/4 v0, 0x1

    add-int/2addr p2, v0

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result p1

    .line 20
    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result p2

    .line 21
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v0

    iget v1, p0, Landroid/view/View;->mScrollX:I

    add-int/2addr v0, v1

    add-int/2addr p3, p2

    .line 22
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v1

    add-int/2addr p3, v1

    .line 23
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    .line 24
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    add-int/2addr p1, p2

    .line 25
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result p2

    add-int/2addr p1, p2

    .line 26
    invoke-virtual {p0, v0, p3, v1, p1}, Landroid/view/View;->invalidate(IIII)V

    :cond_6f
    :goto_6f
    return-void
.end method

.method private b(I)Z
    .registers 3

    and-int/lit16 p1, p1, 0xfff

    const/16 v0, 0x81

    if-ne p1, v0, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method private c(II)V
    .registers 7

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 6
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-ne v0, v1, :cond_54

    .line 7
    iget-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->o0:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1c

    if-nez p1, :cond_1c

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    .line 8
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ne p2, v1, :cond_1c

    const/4 v1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    :goto_1d
    if-lt v0, p1, :cond_35

    if-ge v0, p2, :cond_35

    if-nez v1, :cond_35

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0, p1, p2}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 10
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->startTextSelectionMode()V

    .line 11
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object p1

    invoke-interface {p1}, Ljoa/zipper/editor/text/TextView$CursorController;->show()V

    goto :goto_54

    .line 12
    :cond_35
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    .line 13
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->o0:Z

    if-eqz p1, :cond_41

    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->A:Z

    if-eqz p1, :cond_41

    goto :goto_42

    :cond_41
    const/4 v2, 0x0

    .line 14
    :goto_42
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->b()Z

    move-result p1

    if-eqz p1, :cond_54

    if-nez v2, :cond_54

    .line 15
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getInsertionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object p1

    invoke-interface {p1}, Ljoa/zipper/editor/text/TextView$CursorController;->show()V

    .line 16
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->x()V

    :cond_54
    :goto_54
    return-void
.end method

.method static synthetic c(Ljoa/zipper/editor/text/TextView;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->z()V

    return-void
.end method

.method private c(I)Z
    .registers 3

    and-int/lit16 p1, p1, 0xfff

    const/16 v0, 0x91

    if-ne p1, v0, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method static synthetic d(Ljoa/zipper/editor/text/TextView;)Landroid/content/Context;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private d(II)V
    .registers 4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_11

    const/4 v0, 0x2

    if-eq p1, v0, :cond_e

    const/4 v0, 0x3

    if-eq p1, v0, :cond_b

    const/4 p1, 0x0

    goto :goto_13

    .line 2
    :cond_b
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    goto :goto_13

    .line 3
    :cond_e
    sget-object p1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    goto :goto_13

    .line 4
    :cond_11
    sget-object p1, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    .line 5
    :goto_13
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void
.end method

.method private d(Ljava/lang/CharSequence;III)V
    .registers 9

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    if-eqz v0, :cond_17

    .line 7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_17

    .line 8
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/text/TextWatcher;

    invoke-interface {v3, p1, p2, p3, p4}, Landroid/text/TextWatcher;->beforeTextChanged(Ljava/lang/CharSequence;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_17
    return-void
.end method

.method static synthetic e(Ljoa/zipper/editor/text/TextView;)Landroid/content/Context;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic f(Ljoa/zipper/editor/text/TextView;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/view/View;->mScrollX:I

    return p0
.end method

.method static synthetic g(Ljoa/zipper/editor/text/TextView;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/view/View;->mScrollY:I

    return p0
.end method

.method private getDesiredHeight()I
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    const/4 v1, 0x1

    .line 2
    invoke-direct {p0, v0, v1}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/Layout;Z)I

    move-result v0

    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-eqz v3, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    .line 3
    :goto_f
    invoke-direct {p0, v2, v1}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/Layout;Z)I

    move-result v1

    .line 4
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private getErrorX()I
    .registers 5

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-virtual {v3}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    if-eqz v1, :cond_21

    iget v1, v1, Ljoa/zipper/editor/text/TextView$Drawables;->i:I

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v2, v1

    const/high16 v1, 0x41c80000    # 25.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    add-int/2addr v2, v0

    return v2
.end method

.method private getErrorY()I
    .registers 6

    .line 1
    iget v0, p0, Landroid/view/View;->mBottom:I

    iget v1, p0, Landroid/view/View;->mTop:I

    sub-int/2addr v0, v1

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v1, :cond_1b

    iget v4, v1, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    :goto_1c
    sub-int/2addr v0, v4

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v2, v0

    if-eqz v1, :cond_24

    .line 5
    iget v3, v1, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    :cond_24
    add-int/2addr v2, v3

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    sub-int/2addr v2, v0

    add-int/lit8 v2, v2, -0x2

    return v2
.end method

.method private getLastTapPosition()I
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v0, :cond_44

    .line 2
    check-cast v0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;

    .line 3
    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->getMinTouchOffset()I

    move-result v0

    if-ltz v0, :cond_44

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-le v0, v1, :cond_43

    .line 5
    sget-object v1, Ljoa/zipper/editor/text/TextView;->r1:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid tap focus position ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " vs "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    .line 6
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    :cond_43
    return v0

    :cond_44
    const/4 v0, -0x1

    return v0
.end method

.method public static getTextColor(Landroid/content/Context;Landroid/content/res/TypedArray;I)I
    .registers 3

    .line 1
    invoke-static {p0, p1}, Ljoa/zipper/editor/text/TextView;->getTextColors(Landroid/content/Context;Landroid/content/res/TypedArray;)Landroid/content/res/ColorStateList;

    move-result-object p0

    if-nez p0, :cond_7

    return p2

    .line 2
    :cond_7
    invoke-virtual {p0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p0

    return p0
.end method

.method public static getTextColors(Landroid/content/Context;Landroid/content/res/TypedArray;)Landroid/content/res/ColorStateList;
    .registers 5

    const/4 v0, 0x5

    .line 2
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-nez v0, :cond_1d

    const/4 v1, 0x1

    const/4 v2, -0x1

    .line 3
    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    if-eq p1, v2, :cond_1d

    .line 4
    sget-object v0, Landroid/R$styleable;->TextAppearance:[I

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 p1, 0x3

    .line 5
    invoke-virtual {p0, p1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 6
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1d
    return-object v0
.end method

.method static synthetic h(Ljoa/zipper/editor/text/TextView;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/text/TextView;->c1:I

    return p0
.end method

.method static synthetic h()Landroid/graphics/Rect;
    .registers 1

    .line 2
    sget-object v0, Ljoa/zipper/editor/text/TextView;->u1:Landroid/graphics/Rect;

    return-object v0
.end method

.method static synthetic i(Ljoa/zipper/editor/text/TextView;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/view/View;->mScrollX:I

    return p0
.end method

.method private i()V
    .registers 9

    .line 2
    iget v0, p0, Landroid/view/View;->mRight:I

    iget v1, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_15

    const/4 v0, 0x0

    const/4 v6, 0x0

    goto :goto_16

    :cond_15
    move v6, v0

    .line 3
    :goto_16
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->q0:Z

    if-eqz v0, :cond_1f

    const/high16 v0, 0x10000

    const/high16 v2, 0x10000

    goto :goto_20

    :cond_1f
    move v2, v6

    .line 4
    :goto_20
    sget-object v5, Ljoa/zipper/editor/text/TextView;->t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    const/4 v7, 0x0

    move-object v1, p0

    move v3, v6

    move-object v4, v5

    invoke-virtual/range {v1 .. v7}, Ljoa/zipper/editor/text/TextView;->a(IILjoa/zipper/editor/text/BoringLayout$Metrics;Ljoa/zipper/editor/text/BoringLayout$Metrics;IZ)V

    return-void
.end method

.method static synthetic j(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/text/UndoBuffer;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/text/TextView;->R0:Ljoa/zipper/editor/text/UndoBuffer;

    return-object p0
.end method

.method private j()Z
    .registers 11

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v0, v0, 0x70

    const/4 v1, 0x1

    const/16 v2, 0x50

    const/4 v3, 0x0

    if-ne v0, v2, :cond_12

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    sub-int/2addr v0, v1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 4
    :goto_13
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v4, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphAlignment(I)Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object v4

    .line 5
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v5, v0}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v5

    .line 6
    iget v6, p0, Landroid/view/View;->mRight:I

    iget v7, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v6, v7

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v7

    sub-int/2addr v6, v7

    .line 7
    iget v7, p0, Landroid/view/View;->mBottom:I

    iget v8, p0, Landroid/view/View;->mTop:I

    sub-int/2addr v7, v8

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v8

    sub-int/2addr v7, v8

    .line 8
    iget-object v8, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v8}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v8

    .line 9
    sget-object v9, Ljoa/zipper/editor/text/Layout$Alignment;->c:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne v4, v9, :cond_6a

    .line 10
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v4, v0}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v4

    invoke-static {v4}, Landroid/util/FloatMath;->floor(F)F

    move-result v4

    float-to-int v4, v4

    .line 11
    iget-object v9, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v9, v0}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v0

    invoke-static {v0}, Landroid/util/FloatMath;->ceil(F)F

    move-result v0

    float-to-int v0, v0

    sub-int v9, v0, v4

    if-ge v9, v6, :cond_67

    add-int/2addr v0, v4

    .line 12
    div-int/lit8 v0, v0, 0x2

    div-int/lit8 v6, v6, 0x2

    goto :goto_9f

    :cond_67
    if-gez v5, :cond_a1

    goto :goto_9f

    .line 13
    :cond_6a
    sget-object v9, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    if-ne v4, v9, :cond_86

    if-gez v5, :cond_7b

    .line 14
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v4, v0}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v0

    invoke-static {v0}, Landroid/util/FloatMath;->ceil(F)F

    move-result v0

    goto :goto_9e

    .line 15
    :cond_7b
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v4, v0}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v0

    invoke-static {v0}, Landroid/util/FloatMath;->floor(F)F

    move-result v0

    goto :goto_92

    :cond_86
    if-gez v5, :cond_94

    .line 16
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v4, v0}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v0

    invoke-static {v0}, Landroid/util/FloatMath;->floor(F)F

    move-result v0

    :goto_92
    float-to-int v4, v0

    goto :goto_a1

    .line 17
    :cond_94
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v4, v0}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v0

    invoke-static {v0}, Landroid/util/FloatMath;->ceil(F)F

    move-result v0

    :goto_9e
    float-to-int v0, v0

    :goto_9f
    sub-int v4, v0, v6

    :cond_a1
    :goto_a1
    if-ge v8, v7, :cond_a5

    :cond_a3
    const/4 v8, 0x0

    goto :goto_ac

    .line 18
    :cond_a5
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v0, v0, 0x70

    if-ne v0, v2, :cond_a3

    sub-int/2addr v8, v7

    .line 19
    :goto_ac
    iget v0, p0, Landroid/view/View;->mScrollX:I

    if-ne v4, v0, :cond_b6

    iget v0, p0, Landroid/view/View;->mScrollY:I

    if-eq v8, v0, :cond_b5

    goto :goto_b6

    :cond_b5
    return v3

    .line 20
    :cond_b6
    :goto_b6
    invoke-virtual {p0, v4, v8}, Landroid/view/View;->scrollTo(II)V

    return v1
.end method

.method static synthetic k(Ljoa/zipper/editor/text/TextView;)I
    .registers 1

    .line 1
    iget p0, p0, Landroid/view/View;->mScrollY:I

    return p0
.end method

.method private k()Z
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_10

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->hasSelection()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic l(Ljoa/zipper/editor/text/TextView;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->w()V

    return-void
.end method

.method private l()Z
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1a

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->hasSelection()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Editable;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method private m()Z
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Editable;

    if-eqz v0, :cond_20

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v0, :cond_20

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    if-ltz v0, :cond_20

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v0

    if-ltz v0, :cond_20

    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    .line 5
    invoke-static {v0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->hasText(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    return v0
.end method

.method static synthetic m(Ljoa/zipper/editor/text/TextView;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/text/TextView;->a1:Z

    return p0
.end method

.method private n()Z
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/UndoBuffer;->canUndo()Z

    move-result v0

    return v0
.end method

.method static synthetic n(Ljoa/zipper/editor/text/TextView;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/text/TextView;->o0:Z

    return p0
.end method

.method private o()Z
    .registers 3

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Spannable;

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v0, :cond_18

    .line 3
    invoke-interface {v0}, Ljoa/zipper/editor/text/MovementMethod;->canSelectArbitrarily()Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    return v0

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic o(Ljoa/zipper/editor/text/TextView;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/text/TextView;->A:Z

    return p0
.end method

.method private p()Z
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->c()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private q()Z
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->Q0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/UndoBuffer;->canUndo()Z

    move-result v0

    return v0
.end method

.method private r()V
    .registers 11

    .line 1
    iget-object v0, p0, Landroid/view/View;->mLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_13

    iget v0, p0, Ljoa/zipper/editor/text/TextView;->A0:I

    iget v2, p0, Ljoa/zipper/editor/text/TextView;->C0:I

    if-ne v0, v2, :cond_8c

    iget v0, p0, Ljoa/zipper/editor/text/TextView;->z0:I

    iget v2, p0, Ljoa/zipper/editor/text/TextView;->B0:I

    if-ne v0, v2, :cond_8c

    :cond_13
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-eqz v0, :cond_8c

    :cond_1b
    iget v0, p0, Landroid/view/View;->mRight:I

    iget v2, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v0, v2

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v2

    sub-int/2addr v0, v2

    if-lez v0, :cond_8c

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v0

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v2}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v4

    .line 5
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-nez v2, :cond_3f

    const/4 v2, 0x0

    const/4 v5, 0x0

    goto :goto_44

    :cond_3f
    invoke-virtual {v2}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v2

    move v5, v2

    .line 6
    :goto_44
    sget-object v7, Ljoa/zipper/editor/text/TextView;->t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    iget v2, p0, Landroid/view/View;->mRight:I

    iget v3, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v2, v3

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v3

    sub-int v8, v2, v3

    const/4 v9, 0x0

    move-object v3, p0

    move-object v6, v7

    .line 8
    invoke-virtual/range {v3 .. v9}, Ljoa/zipper/editor/text/TextView;->a(IILjoa/zipper/editor/text/BoringLayout$Metrics;Ljoa/zipper/editor/text/BoringLayout$Metrics;IZ)V

    .line 9
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    sget-object v3, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-eq v2, v3, :cond_85

    .line 10
    iget-object v2, p0, Landroid/view/View;->mLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, v1, :cond_6f

    const/4 v1, -0x1

    if-eq v2, v1, :cond_6f

    .line 11
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    .line 12
    :cond_6f
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v1

    if-ne v1, v0, :cond_85

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-eqz v1, :cond_81

    .line 13
    invoke-virtual {v1}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v1

    if-ne v1, v0, :cond_85

    .line 14
    :cond_81
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    .line 15
    :cond_85
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 16
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_95

    .line 17
    :cond_8c
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 18
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 19
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_95
    return-void
.end method

.method private s()V
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_34

    .line 2
    iget-object v0, p0, Landroid/view/View;->mLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v3, -0x2

    if-ne v0, v3, :cond_11

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    const/4 v2, 0x1

    .line 4
    :cond_11
    iget-object v0, p0, Landroid/view/View;->mLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v0, v3, :cond_22

    .line 5
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->getDesiredHeight()I

    move-result v0

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    if-eq v0, v3, :cond_32

    goto :goto_35

    :cond_22
    const/4 v3, -0x1

    if-ne v0, v3, :cond_32

    .line 7
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->E0:I

    if-ltz v0, :cond_32

    .line 8
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->getDesiredHeight()I

    move-result v0

    .line 9
    iget v3, p0, Ljoa/zipper/editor/text/TextView;->E0:I

    if-eq v0, v3, :cond_32

    goto :goto_35

    :cond_32
    move v1, v2

    goto :goto_35

    :cond_34
    const/4 v1, 0x0

    :goto_35
    if-eqz v1, :cond_3a

    .line 10
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_3a
    return-void
.end method

.method private setKeyListenerOnly(Landroid/text/method/KeyListener;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz p1, :cond_d

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, p1, Landroid/text/Editable;

    if-nez v0, :cond_d

    .line 3
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    :cond_d
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Editable;

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->O0:[Landroid/text/InputFilter;

    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Editable;[Landroid/text/InputFilter;)V

    return-void
.end method

.method private setRawTextSize(F)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_1c

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_1c

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1c
    return-void
.end method

.method private t()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-nez v0, :cond_14

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v0, :cond_9

    goto :goto_14

    :cond_9
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 3
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 4
    invoke-virtual {p0, v0}, Landroid/view/View;->setLongClickable(Z)V

    goto :goto_1e

    :cond_14
    :goto_14
    const/4 v0, 0x1

    .line 5
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 6
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 7
    invoke-virtual {p0, v0}, Landroid/view/View;->setLongClickable(Z)V

    :goto_1e
    return-void
.end method

.method private u()V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->hasSelection()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->n0:Z

    if-nez v0, :cond_10

    .line 2
    :cond_a
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->w()V

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->x()V

    :cond_10
    return-void
.end method

.method private v()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    if-eqz v0, :cond_f

    .line 2
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_f
    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->x:Z

    return-void
.end method

.method private w()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->hide()V

    :cond_7
    return-void
.end method

.method private x()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->hide()V

    :cond_7
    return-void
.end method

.method private y()V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v0

    .line 2
    invoke-direct {p0, v0, v0, v0}, Ljoa/zipper/editor/text/TextView;->b(III)V

    return-void
.end method

.method private z()V
    .registers 8

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->H0:Z

    if-eqz v0, :cond_8

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->y()V

    goto :goto_6b

    .line 3
    :cond_8
    sget-object v0, Ljoa/zipper/editor/text/TextView;->v1:Landroid/graphics/RectF;

    monitor-enter v0

    .line 4
    :try_start_b
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getStrokeWidth()F

    move-result v1

    invoke-static {v1}, Landroid/util/FloatMath;->ceil(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v3, v1, v2

    if-gez v3, :cond_1d

    const/high16 v1, 0x3f800000    # 1.0f

    :cond_1d
    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 5
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    sget-object v3, Ljoa/zipper/editor/text/TextView;->v1:Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 6
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v2

    iget v3, p0, Ljoa/zipper/editor/text/TextView;->c1:I

    add-int/2addr v2, v3

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v3

    const/4 v4, 0x1

    invoke-direct {p0, v4}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v2, v2

    .line 8
    sget-object v4, Ljoa/zipper/editor/text/TextView;->v1:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v2

    sub-float/2addr v4, v1

    invoke-static {v4}, Landroid/util/FloatMath;->floor(F)F

    move-result v4

    float-to-int v4, v4

    int-to-float v3, v3

    sget-object v5, Ljoa/zipper/editor/text/TextView;->v1:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v3

    sub-float/2addr v5, v1

    .line 9
    invoke-static {v5}, Landroid/util/FloatMath;->floor(F)F

    move-result v5

    float-to-int v5, v5

    sget-object v6, Ljoa/zipper/editor/text/TextView;->v1:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v6

    add-float/2addr v2, v1

    .line 10
    invoke-static {v2}, Landroid/util/FloatMath;->ceil(F)F

    move-result v2

    float-to-int v2, v2

    sget-object v6, Ljoa/zipper/editor/text/TextView;->v1:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v3, v6

    add-float/2addr v3, v1

    .line 11
    invoke-static {v3}, Landroid/util/FloatMath;->ceil(F)F

    move-result v1

    float-to-int v1, v1

    .line 12
    invoke-virtual {p0, v4, v5, v2, v1}, Landroid/view/View;->invalidate(IIII)V

    .line 13
    monitor-exit v0

    :goto_6b
    return-void

    :catchall_6c
    move-exception v1

    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_b .. :try_end_6e} :catchall_6c

    throw v1
.end method


# virtual methods
.method a(III)I
    .registers 9

    .line 335
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p1, -0x1

    return p1

    .line 336
    :cond_8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v1

    sub-int/2addr p2, v1

    const/4 v1, 0x0

    .line 337
    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 338
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 339
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    add-int/2addr p2, v1

    .line 340
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v1

    .line 341
    invoke-virtual {v0, p3}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result p3

    .line 342
    invoke-virtual {v0, p3}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v2

    .line 343
    invoke-virtual {v0, p3}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v0

    sub-int v3, v0, v2

    .line 344
    div-int/lit8 v3, v3, 0x8

    add-int/lit8 v4, p3, 0x1

    if-ne v1, v4, :cond_46

    sub-int v0, p2, v0

    if-lt v0, v3, :cond_4d

    :cond_46
    add-int/lit8 v0, p3, -0x1

    if-ne v1, v0, :cond_4e

    sub-int/2addr v2, p2

    if-ge v2, v3, :cond_4e

    :cond_4d
    move v1, p3

    .line 345
    :cond_4e
    invoke-direct {p0, v1, p1}, Ljoa/zipper/editor/text/TextView;->b(II)I

    move-result p1

    return p1
.end method

.method a()V
    .registers 3

    .line 156
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    if-eqz v0, :cond_e

    .line 157
    iget v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-eqz v1, :cond_e

    const/4 v1, 0x0

    .line 158
    iput v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    .line 159
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView$InputMethodState;)V

    :cond_e
    return-void
.end method

.method protected a(II)V
    .registers 3

    return-void
.end method

.method protected a(IILjoa/zipper/editor/text/BoringLayout$Metrics;Ljoa/zipper/editor/text/BoringLayout$Metrics;IZ)V
    .registers 40

    move-object/from16 v15, p0

    const/4 v14, 0x1

    .line 166
    iput-boolean v14, v15, Ljoa/zipper/editor/text/TextView;->H0:Z

    const/16 v16, 0x0

    if-gez p1, :cond_c

    const/16 v17, 0x0

    goto :goto_e

    :cond_c
    move/from16 v17, p1

    :goto_e
    if-gez p2, :cond_13

    const/16 v18, 0x0

    goto :goto_15

    :cond_13
    move/from16 v18, p2

    .line 167
    :goto_15
    iget v0, v15, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v0, v0, 0x7

    if-eq v0, v14, :cond_24

    const/4 v1, 0x5

    if-eq v0, v1, :cond_21

    .line 168
    sget-object v0, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    goto :goto_26

    .line 169
    :cond_21
    sget-object v0, Ljoa/zipper/editor/text/Layout$Alignment;->b:Ljoa/zipper/editor/text/Layout$Alignment;

    goto :goto_26

    .line 170
    :cond_24
    sget-object v0, Ljoa/zipper/editor/text/Layout$Alignment;->c:Ljoa/zipper/editor/text/Layout$Alignment;

    :goto_26
    move-object/from16 v24, v0

    .line 171
    iget-object v0, v15, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-eqz v0, :cond_2e

    iget-object v0, v15, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    .line 172
    :cond_2e
    iget-object v0, v15, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Spannable;

    const/4 v13, 0x0

    if-eqz v0, :cond_132

    .line 173
    iput-boolean v14, v15, Ljoa/zipper/editor/text/TextView;->B:Z

    .line 174
    new-instance v10, Ljoa/zipper/editor/text/DynamicLayout;

    iget-object v2, v15, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v5, v15, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v6, v15, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v7, v15, Ljoa/zipper/editor/text/TextView;->F0:Z

    iget-boolean v8, v15, Ljoa/zipper/editor/text/TextView;->b1:Z

    const/4 v9, 0x0

    const-string v1, ""

    move-object v0, v10

    move/from16 v3, v18

    move-object/from16 v4, v24

    invoke-direct/range {v0 .. v9}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZLjoa/zipper/editor/u/a;)V

    iput-object v10, v15, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    .line 175
    iget-object v0, v15, Ljoa/zipper/editor/text/TextView;->e0:Ljoa/zipper/editor/text/Layout;

    if-eqz v0, :cond_5b

    instance-of v1, v0, Ljoa/zipper/editor/text/DynamicLayout;

    if-eqz v1, :cond_5b

    .line 176
    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->dispose()V

    .line 177
    :cond_5b
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 178
    new-instance v12, Ljoa/zipper/editor/text/DynamicLayout;

    iget-object v1, v15, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    iget-object v2, v15, Ljoa/zipper/editor/text/TextView;->M:Ljava/lang/CharSequence;

    iget-object v3, v15, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v6, v15, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v7, v15, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v8, v15, Ljoa/zipper/editor/text/TextView;->F0:Z

    iget-object v4, v15, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-nez v4, :cond_75

    iget-object v4, v15, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    move-object v9, v4

    goto :goto_76

    :cond_75
    move-object v9, v13

    :goto_76
    iget-boolean v11, v15, Ljoa/zipper/editor/text/TextView;->f1:Z

    iget-boolean v10, v15, Ljoa/zipper/editor/text/TextView;->b1:Z

    new-instance v5, Ljoa/zipper/editor/text/d;

    invoke-direct {v5, v15, v0}, Ljoa/zipper/editor/text/d;-><init>(Ljoa/zipper/editor/text/TextView;I)V

    move-object v0, v12

    move/from16 v4, v17

    move-object/from16 v19, v5

    move-object/from16 v5, v24

    move/from16 v20, v10

    move/from16 v10, p5

    move-object v15, v12

    move-object/from16 v12, p0

    move-object/from16 p1, v15

    move-object v15, v13

    move/from16 v13, v20

    const/16 v20, 0x1

    move-object/from16 v14, v19

    invoke-direct/range {v0 .. v14}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;IZLjoa/zipper/editor/text/TextView;ZLjoa/zipper/editor/u/a;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->e0:Ljoa/zipper/editor/text/Layout;

    .line 179
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->g1:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 180
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    const-string v2, "\u3000"

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 181
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v2

    neg-float v2, v2

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->ascent()F

    move-result v3

    sub-float/2addr v2, v3

    .line 182
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->g1:Landroid/graphics/Path;

    const/high16 v4, 0x40000000    # 2.0f

    neg-float v5, v2

    const/high16 v2, 0x40000000    # 2.0f

    sub-float v6, v1, v2

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 183
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 184
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    const-string v3, "m"

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 185
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->descent()F

    move-result v3

    neg-float v3, v3

    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->ascent()F

    move-result v4

    sub-float/2addr v3, v4

    .line 186
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    const/high16 v5, 0x40800000    # 4.0f

    div-float v6, v1, v5

    neg-float v3, v3

    invoke-virtual {v4, v6, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 187
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    const/4 v4, 0x0

    invoke-virtual {v3, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 188
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    const/high16 v7, -0x40800000    # -1.0f

    invoke-virtual {v3, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 189
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    neg-float v8, v1

    div-float/2addr v8, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v8, v5

    invoke-virtual {v3, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 190
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    invoke-virtual {v3, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 191
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->h1:Landroid/graphics/Path;

    div-float/2addr v1, v2

    sub-float/2addr v1, v5

    invoke-virtual {v3, v1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 192
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->i1:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 193
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->ascent()F

    move-result v1

    neg-float v1, v1

    div-float/2addr v1, v2

    .line 194
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->i1:Landroid/graphics/Path;

    neg-float v6, v1

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 195
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->i1:Landroid/graphics/Path;

    div-float/2addr v1, v2

    add-float/2addr v1, v5

    div-float/2addr v6, v2

    invoke-virtual {v3, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 196
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->i1:Landroid/graphics/Path;

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_136

    :cond_132
    move-object v0, v15

    const/16 v20, 0x1

    move-object v15, v13

    .line 197
    :goto_136
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-eqz v1, :cond_13c

    const/4 v14, 0x1

    goto :goto_13d

    :cond_13c
    const/4 v14, 0x0

    .line 198
    :goto_13d
    iput-object v15, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    .line 199
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    if-eqz v1, :cond_27b

    if-eqz v14, :cond_148

    move/from16 v4, v17

    goto :goto_14a

    :cond_148
    move/from16 v4, v18

    .line 200
    :goto_14a
    sget-object v1, Ljoa/zipper/editor/text/TextView;->t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    move-object/from16 v2, p4

    if-ne v2, v1, :cond_160

    .line 201
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->L0:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    invoke-static {v1, v2, v3}, Ljoa/zipper/editor/text/BoringLayout;->isBoring(Ljava/lang/CharSequence;Landroid/text/TextPaint;Ljoa/zipper/editor/text/BoringLayout$Metrics;)Ljoa/zipper/editor/text/BoringLayout$Metrics;

    move-result-object v1

    if-eqz v1, :cond_15e

    .line 202
    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->L0:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    :cond_15e
    move-object v8, v1

    goto :goto_161

    :cond_160
    move-object v8, v2

    :goto_161
    if-eqz v8, :cond_22e

    .line 203
    iget v1, v8, Ljoa/zipper/editor/text/BoringLayout$Metrics;->a:I

    if-gt v1, v4, :cond_1a1

    if-eqz v14, :cond_16d

    move/from16 v11, p5

    if-gt v1, v11, :cond_1a3

    .line 204
    :cond_16d
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->N0:Ljoa/zipper/editor/text/BoringLayout;

    if-eqz v1, :cond_184

    .line 205
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v6, v0, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v7, v0, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v9, v0, Ljoa/zipper/editor/text/TextView;->F0:Z

    move-object/from16 v5, v24

    .line 206
    invoke-virtual/range {v1 .. v9}, Ljoa/zipper/editor/text/BoringLayout;->replaceOrMake(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;Z)Ljoa/zipper/editor/text/BoringLayout;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    goto :goto_199

    .line 207
    :cond_184
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v5, v0, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v6, v0, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v9, v0, Ljoa/zipper/editor/text/TextView;->F0:Z

    move v3, v4

    move-object/from16 v4, v24

    move-object v7, v8

    move v8, v9

    invoke-static/range {v1 .. v8}, Ljoa/zipper/editor/text/BoringLayout;->make(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;Z)Ljoa/zipper/editor/text/BoringLayout;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    .line 208
    :goto_199
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    check-cast v1, Ljoa/zipper/editor/text/BoringLayout;

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->N0:Ljoa/zipper/editor/text/BoringLayout;

    goto/16 :goto_27b

    :cond_1a1
    move/from16 v11, p5

    :cond_1a3
    if-eqz v14, :cond_1e1

    .line 209
    iget v1, v8, Ljoa/zipper/editor/text/BoringLayout$Metrics;->a:I

    if-gt v1, v4, :cond_1e1

    .line 210
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->N0:Ljoa/zipper/editor/text/BoringLayout;

    if-eqz v1, :cond_1c5

    .line 211
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v6, v0, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v7, v0, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v9, v0, Ljoa/zipper/editor/text/TextView;->F0:Z

    iget-object v10, v0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    move-object/from16 v5, v24

    move/from16 v11, p5

    .line 212
    invoke-virtual/range {v1 .. v11}, Ljoa/zipper/editor/text/BoringLayout;->replaceOrMake(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZLjoa/zipper/editor/text/TextUtils$TruncateAt;I)Ljoa/zipper/editor/text/BoringLayout;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    goto/16 :goto_27b

    .line 213
    :cond_1c5
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v5, v0, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v6, v0, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v9, v0, Ljoa/zipper/editor/text/TextView;->F0:Z

    iget-object v10, v0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    move v3, v4

    move-object/from16 v4, v24

    move-object v7, v8

    move v8, v9

    move-object v9, v10

    move/from16 v10, p5

    invoke-static/range {v1 .. v10}, Ljoa/zipper/editor/text/BoringLayout;->make(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFLjoa/zipper/editor/text/BoringLayout$Metrics;ZLjoa/zipper/editor/text/TextUtils$TruncateAt;I)Ljoa/zipper/editor/text/BoringLayout;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    goto/16 :goto_27b

    :cond_1e1
    if-eqz v14, :cond_216

    .line 214
    new-instance v1, Ljoa/zipper/editor/text/DynamicLayout;

    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v5, v0, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v6, v0, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v7, v0, Ljoa/zipper/editor/text/TextView;->F0:Z

    iget-object v8, v0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    iget-boolean v9, v0, Ljoa/zipper/editor/text/TextView;->f1:Z

    iget-boolean v10, v0, Ljoa/zipper/editor/text/TextView;->b1:Z

    const/16 v32, 0x0

    move-object/from16 v19, v1

    move-object/from16 v20, v2

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    move/from16 v23, v4

    move/from16 v25, v5

    move/from16 v26, v6

    move/from16 v27, v7

    move-object/from16 v28, v8

    move/from16 v29, p5

    move/from16 v30, v9

    move/from16 v31, v10

    invoke-direct/range {v19 .. v32}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;IZZLjoa/zipper/editor/u/a;)V

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    goto/16 :goto_27b

    .line 215
    :cond_216
    new-instance v11, Ljoa/zipper/editor/text/DynamicLayout;

    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v6, v0, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v7, v0, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v8, v0, Ljoa/zipper/editor/text/TextView;->F0:Z

    iget-boolean v9, v0, Ljoa/zipper/editor/text/TextView;->b1:Z

    const/4 v10, 0x0

    move-object v1, v11

    move-object/from16 v5, v24

    invoke-direct/range {v1 .. v10}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZLjoa/zipper/editor/u/a;)V

    iput-object v11, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    goto :goto_27b

    :cond_22e
    move/from16 v11, p5

    if-eqz v14, :cond_264

    .line 216
    new-instance v1, Ljoa/zipper/editor/text/DynamicLayout;

    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v5, v0, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v6, v0, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v7, v0, Ljoa/zipper/editor/text/TextView;->F0:Z

    iget-object v8, v0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    iget-boolean v9, v0, Ljoa/zipper/editor/text/TextView;->f1:Z

    iget-boolean v10, v0, Ljoa/zipper/editor/text/TextView;->b1:Z

    const/16 v32, 0x0

    move-object/from16 v19, v1

    move-object/from16 v20, v2

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    move/from16 v23, v4

    move/from16 v25, v5

    move/from16 v26, v6

    move/from16 v27, v7

    move-object/from16 v28, v8

    move/from16 v29, p5

    move/from16 v30, v9

    move/from16 v31, v10

    invoke-direct/range {v19 .. v32}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;IZZLjoa/zipper/editor/u/a;)V

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    goto :goto_27b

    .line 217
    :cond_264
    new-instance v11, Ljoa/zipper/editor/text/DynamicLayout;

    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget v6, v0, Ljoa/zipper/editor/text/TextView;->t0:F

    iget v7, v0, Ljoa/zipper/editor/text/TextView;->u0:F

    iget-boolean v8, v0, Ljoa/zipper/editor/text/TextView;->F0:Z

    iget-boolean v9, v0, Ljoa/zipper/editor/text/TextView;->b1:Z

    const/4 v10, 0x0

    move-object v1, v11

    move-object/from16 v5, v24

    invoke-direct/range {v1 .. v10}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZLjoa/zipper/editor/u/a;)V

    iput-object v11, v0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    :cond_27b
    :goto_27b
    if-eqz p6, :cond_280

    .line 218
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->F()V

    .line 219
    :cond_280
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->E()V

    return-void
.end method

.method public synthetic a(ILjoa/zipper/editor/text/DynamicLayout;)V
    .registers 4

    const/4 v0, 0x0

    .line 220
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->B:Z

    .line 221
    iput-object p2, p0, Ljoa/zipper/editor/text/TextView;->e0:Ljoa/zipper/editor/text/Layout;

    .line 222
    iput-object p2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    .line 223
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    if-lez p1, :cond_15

    .line 224
    move-object p2, p0

    check-cast p2, Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p2, p1}, Ljoa/zipper/editor/text/EditText;->setSelection(I)V

    .line 225
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->centerCursor()Z

    :cond_15
    return-void
.end method

.method a(Landroid/text/Editable;)V
    .registers 6

    .line 267
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    if-eqz v0, :cond_17

    .line 268
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_17

    .line 269
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/text/TextWatcher;

    invoke-interface {v3, p1}, Landroid/text/TextWatcher;->afterTextChanged(Landroid/text/Editable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_17
    return-void
.end method

.method a(Landroid/text/Spanned;Ljava/lang/Object;IIII)V
    .registers 13

    .line 283
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    .line 284
    sget-object v1, Ljoa/zipper/editor/text/Selection;->b:Ljava/lang/Object;

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne p2, v1, :cond_32

    .line 285
    iput-boolean v3, p0, Ljoa/zipper/editor/text/TextView;->H0:Z

    .line 286
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-nez v1, :cond_12

    .line 287
    iput-boolean v3, p0, Ljoa/zipper/editor/text/TextView;->z:Z

    :cond_12
    if-gez p3, :cond_16

    if-ltz p4, :cond_2f

    .line 288
    :cond_16
    invoke-static {p1}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-direct {p0, v1, p3, p4}, Ljoa/zipper/editor/text/TextView;->b(III)V

    .line 289
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->F()V

    .line 290
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 291
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Ljoa/zipper/editor/text/TextView;->f0:J

    .line 292
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->C()V

    :cond_2f
    move v4, p4

    const/4 v1, 0x1

    goto :goto_34

    :cond_32
    const/4 v1, 0x0

    const/4 v4, -0x1

    .line 293
    :goto_34
    sget-object v5, Ljoa/zipper/editor/text/Selection;->a:Ljava/lang/Object;

    if-ne p2, v5, :cond_4f

    .line 294
    iput-boolean v3, p0, Ljoa/zipper/editor/text/TextView;->H0:Z

    .line 295
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-nez v1, :cond_42

    .line 296
    iput-boolean v3, p0, Ljoa/zipper/editor/text/TextView;->z:Z

    :cond_42
    if-gez p3, :cond_46

    if-ltz p4, :cond_4d

    .line 297
    :cond_46
    invoke-static {p1}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    .line 298
    invoke-direct {p0, v1, p3, p4}, Ljoa/zipper/editor/text/TextView;->b(III)V

    :cond_4d
    move v2, p4

    const/4 v1, 0x1

    :cond_4f
    if-eqz v1, :cond_68

    .line 299
    invoke-interface {p1, p2}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v1

    and-int/lit16 v1, v1, 0x200

    if-nez v1, :cond_68

    if-gez v2, :cond_5f

    .line 300
    invoke-static {p1}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v2

    :cond_5f
    if-gez v4, :cond_65

    .line 301
    invoke-static {p1}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    .line 302
    :cond_65
    invoke-virtual {p0, v2, v4}, Ljoa/zipper/editor/text/TextView;->a(II)V

    .line 303
    :cond_68
    instance-of v1, p2, Ljoa/zipper/editor/text/style/UpdateAppearance;

    if-nez v1, :cond_70

    instance-of v1, p2, Ljoa/zipper/editor/text/style/ParagraphStyle;

    if-eqz v1, :cond_82

    :cond_70
    if-eqz v0, :cond_7a

    .line 304
    iget v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-nez v1, :cond_77

    goto :goto_7a

    .line 305
    :cond_77
    iput-boolean v3, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    goto :goto_82

    .line 306
    :cond_7a
    :goto_7a
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 307
    iput-boolean v3, p0, Ljoa/zipper/editor/text/TextView;->H0:Z

    .line 308
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->s()V

    .line 309
    :cond_82
    :goto_82
    invoke-static {p1, p2}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a7

    .line 310
    iput-boolean v3, p0, Ljoa/zipper/editor/text/TextView;->H0:Z

    if-eqz v0, :cond_94

    .line 311
    invoke-static {p1, p2}, Ljoa/zipper/editor/s/a;->b(Ljava/lang/CharSequence;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_94

    .line 312
    iput-boolean v3, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->h:Z

    .line 313
    :cond_94
    invoke-static {p1}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p1

    if-ltz p1, :cond_a7

    if-eqz v0, :cond_a4

    .line 314
    iget p1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-nez p1, :cond_a1

    goto :goto_a4

    .line 315
    :cond_a1
    iput-boolean v3, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->g:Z

    goto :goto_a7

    .line 316
    :cond_a4
    :goto_a4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->y()V

    .line 317
    :cond_a7
    :goto_a7
    instance-of p1, p2, Landroid/text/ParcelableSpan;

    if-eqz p1, :cond_d4

    if-eqz v0, :cond_d4

    .line 318
    iget-object p1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->d:Landroid/view/inputmethod/ExtractedTextRequest;

    if-eqz p1, :cond_d4

    .line 319
    iget p1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-eqz p1, :cond_d2

    if-ltz p3, :cond_c3

    .line 320
    iget p1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    if-le p1, p3, :cond_bd

    .line 321
    iput p3, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    .line 322
    :cond_bd
    iget p1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    if-le p1, p5, :cond_c3

    .line 323
    iput p5, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    :cond_c3
    if-ltz p4, :cond_d4

    .line 324
    iget p1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    if-le p1, p4, :cond_cb

    .line 325
    iput p4, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    .line 326
    :cond_cb
    iget p1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    if-le p1, p6, :cond_d4

    .line 327
    iput p6, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    goto :goto_d4

    .line 328
    :cond_d2
    iput-boolean v3, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    :cond_d4
    :goto_d4
    return-void
.end method

.method a(Ljava/lang/CharSequence;III)V
    .registers 8

    .line 270
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    if-eqz v0, :cond_8

    .line 271
    iget v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-nez v1, :cond_b

    .line 272
    :cond_8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->f()V

    :cond_b
    if-eqz v0, :cond_2e

    const/4 v1, 0x1

    .line 273
    iput-boolean v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    .line 274
    iget v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    if-gez v1, :cond_1b

    .line 275
    iput p2, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    add-int v1, p2, p3

    .line 276
    iput v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->k:I

    goto :goto_27

    :cond_1b
    if-le v1, p2, :cond_1f

    .line 277
    iput p2, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    .line 278
    :cond_1f
    iget v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->k:I

    add-int v2, p2, p3

    if-ge v1, v2, :cond_27

    iput v2, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->k:I

    .line 279
    :cond_27
    :goto_27
    iget v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->l:I

    sub-int v2, p4, p3

    add-int/2addr v1, v2

    iput v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->l:I

    .line 280
    :cond_2e
    invoke-virtual {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/TextView;->c(Ljava/lang/CharSequence;III)V

    .line 281
    invoke-virtual {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/TextView;->b(Ljava/lang/CharSequence;III)V

    if-eq p3, p4, :cond_39

    .line 282
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->u()V

    :cond_39
    return-void
.end method

.method a(Ljoa/zipper/editor/text/TextView$InputMethodState;)V
    .registers 3

    .line 160
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->onEndBatchEdit()V

    .line 161
    iget-boolean v0, p1, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    if-nez v0, :cond_14

    iget-boolean v0, p1, Ljoa/zipper/editor/text/TextView$InputMethodState;->h:Z

    if-eqz v0, :cond_c

    goto :goto_14

    .line 162
    :cond_c
    iget-boolean p1, p1, Ljoa/zipper/editor/text/TextView$InputMethodState;->g:Z

    if-eqz p1, :cond_1a

    .line 163
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->y()V

    goto :goto_1a

    .line 164
    :cond_14
    :goto_14
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->f()V

    .line 165
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->e()Z

    :cond_1a
    :goto_1a
    return-void
.end method

.method a(Landroid/view/inputmethod/ExtractedTextRequest;IIILandroid/view/inputmethod/ExtractedText;)Z
    .registers 15

    .line 122
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_b2

    const/4 v2, -0x2

    const/4 v3, 0x1

    const-string v4, ""

    if-eq p2, v2, :cond_84

    .line 123
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-gez p2, :cond_19

    const/4 p2, -0x1

    .line 124
    iput p2, p5, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    iput p2, p5, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    move p3, v2

    const/4 p2, 0x0

    goto :goto_51

    .line 125
    :cond_19
    instance-of v5, v0, Landroid/text/Spanned;

    if-eqz v5, :cond_3e

    .line 126
    move-object v5, v0

    check-cast v5, Landroid/text/Spanned;

    .line 127
    const-class v6, Landroid/text/ParcelableSpan;

    invoke-interface {v5, p2, p3, v6}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v6

    .line 128
    array-length v7, v6

    :cond_27
    :goto_27
    if-lez v7, :cond_3e

    add-int/lit8 v7, v7, -0x1

    .line 129
    aget-object v8, v6, v7

    invoke-interface {v5, v8}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v8

    if-ge v8, p2, :cond_34

    move p2, v8

    .line 130
    :cond_34
    aget-object v8, v6, v7

    invoke-interface {v5, v8}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v8

    if-le v8, p3, :cond_27

    move p3, v8

    goto :goto_27

    .line 131
    :cond_3e
    iput p2, p5, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    .line 132
    iput p3, p5, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    add-int/2addr p3, p4

    if-le p2, v2, :cond_47

    move p2, v2

    goto :goto_4a

    :cond_47
    if-gez p2, :cond_4a

    const/4 p2, 0x0

    :cond_4a
    :goto_4a
    if-le p3, v2, :cond_4e

    move p3, v2

    goto :goto_51

    :cond_4e
    if-gez p3, :cond_51

    const/4 p3, 0x0

    .line 133
    :cond_51
    :goto_51
    iget p1, p1, Landroid/view/inputmethod/ExtractedTextRequest;->flags:I

    and-int/2addr p1, v3

    if-eqz p1, :cond_6d

    .line 134
    sget-boolean p1, Ljoa/zipper/editor/Main;->C0:Z

    if-eqz p1, :cond_6a

    if-nez p2, :cond_63

    if-ne p3, v2, :cond_63

    .line 135
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    iput-object p1, p5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    goto :goto_8a

    .line 136
    :cond_63
    invoke-interface {v0, p2, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    goto :goto_8a

    .line 137
    :cond_6a
    iput-object v4, p5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    goto :goto_8a

    .line 138
    :cond_6d
    sget-boolean p1, Ljoa/zipper/editor/Main;->C0:Z

    if-eqz p1, :cond_81

    if-nez p2, :cond_7a

    if-ne p3, v2, :cond_7a

    .line 139
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    iput-object p1, p5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    goto :goto_8a

    .line 140
    :cond_7a
    invoke-static {v0, p2, p3}, Ljoa/zipper/editor/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    goto :goto_8a

    .line 141
    :cond_81
    iput-object v4, p5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    goto :goto_8a

    .line 142
    :cond_84
    iput v1, p5, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    .line 143
    iput v1, p5, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    .line 144
    iput-object v4, p5, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 145
    :goto_8a
    iput v1, p5, Landroid/view/inputmethod/ExtractedText;->flags:I

    .line 146
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-static {p1}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result p1

    if-eqz p1, :cond_9a

    .line 147
    iget p1, p5, Landroid/view/inputmethod/ExtractedText;->flags:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p5, Landroid/view/inputmethod/ExtractedText;->flags:I

    .line 148
    :cond_9a
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->D0:Z

    if-eqz p1, :cond_a3

    .line 149
    iget p1, p5, Landroid/view/inputmethod/ExtractedText;->flags:I

    or-int/2addr p1, v3

    iput p1, p5, Landroid/view/inputmethod/ExtractedText;->flags:I

    .line 150
    :cond_a3
    iput v1, p5, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    .line 151
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result p1

    iput p1, p5, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 152
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result p1

    iput p1, p5, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    return v3

    :cond_b2
    return v1
.end method

.method public addTextChangedListener(Landroid/text/TextWatcher;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    .line 3
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final append(Ljava/lang/CharSequence;)V
    .registers 4

    .line 1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Ljoa/zipper/editor/text/TextView;->append(Ljava/lang/CharSequence;II)V

    return-void
.end method

.method public append(Ljava/lang/CharSequence;II)V
    .registers 6

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Editable;

    if-nez v1, :cond_b

    .line 3
    sget-object v1, Ljoa/zipper/editor/text/TextView$BufferType;->c:Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-virtual {p0, v0, v1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    .line 4
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Editable;

    invoke-interface {v0, p1, p2, p3}, Landroid/text/Editable;->append(Ljava/lang/CharSequence;II)Landroid/text/Editable;

    return-void
.end method

.method protected b(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method b()Z
    .registers 2

    .line 37
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->k0:Z

    return v0
.end method

.method public beginBatchEdit()V
    .registers 4

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->m0:Z

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    if-eqz v1, :cond_2c

    .line 3
    iget v2, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    add-int/2addr v2, v0

    iput v2, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-ne v2, v0, :cond_2c

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->g:Z

    .line 5
    iput v0, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->l:I

    .line 6
    iget-boolean v2, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    if-eqz v2, :cond_22

    .line 7
    iput v0, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iput v0, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->k:I

    goto :goto_29

    :cond_22
    const/4 v2, -0x1

    .line 9
    iput v2, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    .line 10
    iput v2, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->k:I

    .line 11
    iput-boolean v0, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    .line 12
    :goto_29
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->onBeginBatchEdit()V

    :cond_2c
    return-void
.end method

.method public bringPointIntoView(I)Z
    .registers 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 1
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v2, v1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v2

    .line 2
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v3, v1}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    float-to-int v1, v1

    iget v3, v0, Ljoa/zipper/editor/text/TextView;->c1:I

    add-int/2addr v1, v3

    .line 3
    iget-object v3, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v3, v2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v3

    .line 4
    iget-object v4, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v4, v5}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v4

    .line 5
    iget-object v5, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v5, v2}, Ljoa/zipper/editor/text/Layout;->getLineLeft(I)F

    move-result v5

    invoke-static {v5}, Landroid/util/FloatMath;->floor(F)F

    move-result v5

    float-to-int v5, v5

    .line 6
    iget-object v6, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v6, v2}, Ljoa/zipper/editor/text/Layout;->getLineRight(I)F

    move-result v6

    iget v7, v0, Ljoa/zipper/editor/text/TextView;->c1:I

    int-to-float v7, v7

    add-float/2addr v6, v7

    invoke-static {v6}, Landroid/util/FloatMath;->ceil(F)F

    move-result v6

    float-to-int v6, v6

    .line 7
    iget-object v7, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v7}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v7

    .line 8
    iget-boolean v8, v0, Ljoa/zipper/editor/text/TextView;->p1:Z

    if-eqz v8, :cond_4e

    .line 9
    iget-object v8, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    const/4 v9, 0x7

    invoke-virtual {v8, v9}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v8

    add-int/2addr v7, v8

    .line 10
    :cond_4e
    sget-object v8, Ljoa/zipper/editor/text/TextView$4;->a:[I

    iget-object v9, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v9, v2}, Ljoa/zipper/editor/text/Layout;->getParagraphAlignment(I)Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    aget v8, v8, v9

    const/4 v9, 0x2

    const/4 v11, 0x1

    if-eq v8, v11, :cond_66

    if-eq v8, v9, :cond_64

    const/4 v8, 0x0

    goto :goto_67

    :cond_64
    const/4 v8, -0x1

    goto :goto_67

    :cond_66
    const/4 v8, 0x1

    .line 11
    :goto_67
    iget-object v12, v0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v12, v2}, Ljoa/zipper/editor/text/Layout;->getParagraphDirection(I)I

    move-result v12

    mul-int v8, v8, v12

    .line 12
    iget v12, v0, Landroid/view/View;->mRight:I

    iget v13, v0, Landroid/view/View;->mLeft:I

    sub-int/2addr v12, v13

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v13

    sub-int/2addr v12, v13

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v13

    sub-int/2addr v12, v13

    .line 13
    iget v13, v0, Landroid/view/View;->mBottom:I

    iget v14, v0, Landroid/view/View;->mTop:I

    sub-int/2addr v13, v14

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v14

    sub-int/2addr v13, v14

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v14

    sub-int/2addr v13, v14

    sub-int v14, v4, v3

    .line 14
    div-int/2addr v14, v9

    .line 15
    div-int/lit8 v15, v13, 0x4

    if-le v14, v15, :cond_95

    goto :goto_96

    :cond_95
    move v15, v14

    .line 16
    :goto_96
    div-int/lit8 v11, v12, 0x4

    if-le v14, v11, :cond_9b

    move v14, v11

    .line 17
    :cond_9b
    iget v11, v0, Landroid/view/View;->mScrollX:I

    .line 18
    iget v9, v0, Landroid/view/View;->mScrollY:I

    sub-int v10, v3, v9

    if-ge v10, v15, :cond_a5

    sub-int v9, v3, v15

    :cond_a5
    sub-int v10, v4, v9

    sub-int v15, v13, v15

    if-le v10, v15, :cond_ad

    sub-int v9, v4, v15

    :cond_ad
    sub-int v10, v7, v9

    if-ge v10, v13, :cond_b3

    sub-int v9, v7, v13

    :cond_b3
    const/4 v7, 0x0

    rsub-int/lit8 v10, v9, 0x0

    if-lez v10, :cond_b9

    const/4 v9, 0x0

    :cond_b9
    if-eqz v8, :cond_c9

    sub-int v10, v1, v11

    if-ge v10, v14, :cond_c1

    sub-int v11, v1, v14

    :cond_c1
    sub-int v10, v1, v11

    sub-int v13, v12, v14

    if-le v10, v13, :cond_c9

    sub-int v11, v1, v13

    :cond_c9
    if-gez v8, :cond_d8

    sub-int v8, v5, v11

    if-lez v8, :cond_d0

    goto :goto_d1

    :cond_d0
    move v5, v11

    :goto_d1
    sub-int v8, v6, v5

    if-ge v8, v12, :cond_111

    :goto_d5
    sub-int v5, v6, v12

    goto :goto_111

    :cond_d8
    if-lez v8, :cond_e7

    sub-int v8, v6, v11

    if-ge v8, v12, :cond_e0

    sub-int v11, v6, v12

    :cond_e0
    sub-int v6, v5, v11

    if-lez v6, :cond_e5

    goto :goto_111

    :cond_e5
    move v5, v11

    goto :goto_111

    :cond_e7
    sub-int v8, v6, v5

    if-gt v8, v12, :cond_f0

    sub-int/2addr v12, v8

    const/4 v6, 0x2

    .line 19
    div-int/2addr v12, v6

    sub-int/2addr v5, v12

    goto :goto_111

    :cond_f0
    sub-int v8, v6, v14

    if-le v1, v8, :cond_f5

    goto :goto_d5

    :cond_f5
    add-int v8, v5, v14

    if-ge v1, v8, :cond_fa

    goto :goto_111

    :cond_fa
    if-le v5, v11, :cond_fd

    goto :goto_111

    :cond_fd
    add-int v5, v11, v12

    if-ge v6, v5, :cond_102

    goto :goto_d5

    :cond_102
    sub-int v5, v1, v11

    if-ge v5, v14, :cond_109

    sub-int v5, v1, v14

    goto :goto_10a

    :cond_109
    move v5, v11

    :goto_10a
    sub-int v6, v1, v5

    sub-int/2addr v12, v14

    if-le v6, v12, :cond_111

    sub-int v5, v1, v12

    .line 20
    :cond_111
    :goto_111
    iget v6, v0, Landroid/view/View;->mScrollX:I

    if-ne v5, v6, :cond_11c

    iget v6, v0, Landroid/view/View;->mScrollY:I

    if-eq v9, v6, :cond_11a

    goto :goto_11c

    :cond_11a
    const/4 v10, 0x0

    goto :goto_157

    .line 21
    :cond_11c
    :goto_11c
    iget-object v6, v0, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    if-nez v6, :cond_124

    .line 22
    invoke-virtual {v0, v5, v9}, Landroid/view/View;->scrollTo(II)V

    goto :goto_156

    .line 23
    :cond_124
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v6

    iget-wide v10, v0, Ljoa/zipper/editor/text/TextView;->I0:J

    sub-long/2addr v6, v10

    .line 24
    iget v8, v0, Landroid/view/View;->mScrollX:I

    sub-int/2addr v5, v8

    .line 25
    iget v10, v0, Landroid/view/View;->mScrollY:I

    sub-int/2addr v9, v10

    const-wide/16 v11, 0xfa

    cmp-long v13, v6, v11

    if-lez v13, :cond_140

    .line 26
    iget-object v6, v0, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    invoke-virtual {v6, v8, v10, v5, v9}, Landroid/widget/Scroller;->startScroll(IIII)V

    .line 27
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    goto :goto_150

    .line 28
    :cond_140
    iget-object v6, v0, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    invoke-virtual {v6}, Landroid/widget/Scroller;->isFinished()Z

    move-result v6

    if-nez v6, :cond_14d

    .line 29
    iget-object v6, v0, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    invoke-virtual {v6}, Landroid/widget/Scroller;->abortAnimation()V

    .line 30
    :cond_14d
    invoke-virtual {v0, v5, v9}, Landroid/view/View;->scrollBy(II)V

    .line 31
    :goto_150
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v5

    iput-wide v5, v0, Ljoa/zipper/editor/text/TextView;->I0:J

    :goto_156
    const/4 v10, 0x1

    .line 32
    :goto_157
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isFocused()Z

    move-result v5

    if-eqz v5, :cond_176

    .line 33
    new-instance v5, Landroid/graphics/Rect;

    add-int/lit8 v6, v1, 0x1

    invoke-direct {v5, v1, v3, v6, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 34
    invoke-direct {v0, v5, v2}, Ljoa/zipper/editor/text/TextView;->a(Landroid/graphics/Rect;I)V

    .line 35
    iget v1, v0, Landroid/view/View;->mScrollX:I

    iget v2, v0, Landroid/view/View;->mScrollY:I

    invoke-virtual {v5, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 36
    invoke-virtual {v0, v5}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_176

    const/4 v11, 0x1

    goto :goto_177

    :cond_176
    move v11, v10

    :goto_177
    return v11
.end method

.method c(Ljava/lang/CharSequence;III)V
    .registers 9

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    if-eqz v0, :cond_17

    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_17

    .line 4
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/text/TextWatcher;

    invoke-interface {v3, p1, p2, p3, p4}, Landroid/text/TextWatcher;->onTextChanged(Ljava/lang/CharSequence;III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_17
    return-void
.end method

.method c()Z
    .registers 2

    .line 17
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->l0:Z

    return v0
.end method

.method public cancelLongPress()V
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/view/View;->cancelLongPress()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->l:Z

    return-void
.end method

.method public centerCursor()Z
    .registers 7

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 2
    :cond_6
    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_e

    return v2

    .line 3
    :cond_e
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v0

    .line 4
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-static {v3}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v3

    .line 5
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v4, v3}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v3

    .line 6
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v4, v3}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v3

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getVisibleHeight()I

    move-result v4

    mul-int/lit8 v5, v4, 0x14

    .line 8
    div-int/lit8 v5, v5, 0x64

    sub-int/2addr v3, v5

    sub-int/2addr v0, v4

    if-lt v3, v0, :cond_33

    move v3, v0

    :cond_33
    if-gez v3, :cond_36

    const/4 v3, 0x0

    .line 9
    :cond_36
    invoke-virtual {p0, v1, v3}, Landroid/view/View;->scrollTo(II)V

    return v2
.end method

.method public clearComposingText()V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Spannable;

    if-eqz v1, :cond_b

    .line 2
    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0}, Landroid/view/inputmethod/BaseInputConnection;->removeComposingSpans(Landroid/text/Spannable;)V

    :cond_b
    return-void
.end method

.method public clearSpan(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 3

    .line 1
    instance-of v0, p1, Ljoa/zipper/editor/text/SpannableStringBuilder;

    if-eqz v0, :cond_a

    .line 2
    move-object v0, p1

    check-cast v0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    .line 3
    invoke-virtual {v0}, Ljoa/zipper/editor/text/SpannableStringBuilder;->clearSpans()V

    :cond_a
    return-object p1
.end method

.method protected computeHorizontalScrollExtent()I
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/view/View;->computeHorizontalScrollExtent()I

    move-result v0

    return v0
.end method

.method protected computeHorizontalScrollRange()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v0, :cond_9

    .line 2
    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v0

    return v0

    .line 3
    :cond_9
    invoke-super {p0}, Landroid/view/View;->computeHorizontalScrollRange()I

    move-result v0

    return v0
.end method

.method public computeScroll()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    if-eqz v0, :cond_1d

    .line 2
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    iput v0, p0, Landroid/view/View;->mScrollX:I

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v0

    iput v0, p0, Landroid/view/View;->mScrollY:I

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_1d
    return-void
.end method

.method protected computeVerticalScrollExtent()I
    .registers 3

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method protected computeVerticalScrollRange()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v0, :cond_9

    .line 2
    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v0

    return v0

    .line 3
    :cond_9
    invoke-super {p0}, Landroid/view/View;->computeVerticalScrollRange()I

    move-result v0

    return v0
.end method

.method d()Z
    .registers 2

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    if-eqz v0, :cond_c

    .line 10
    iget v0, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0

    .line 11
    :cond_c
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->m0:Z

    return v0
.end method

.method public didTouchFocusSelect()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->A:Z

    return v0
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .registers 6

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 2
    :cond_8
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/TextView;->b(I)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 4
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getHint()Ljava/lang/CharSequence;

    move-result-object v0

    .line 6
    :cond_1e
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3d

    .line 7
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/16 v3, 0x1f4

    if-le v2, v3, :cond_32

    const/16 v2, 0x1f5

    .line 8
    invoke-interface {v0, v1, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    .line 9
    :cond_32
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 10
    :cond_3a
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setPassword(Z)V

    :cond_3d
    :goto_3d
    return v1
.end method

.method public doCommand(I)Z
    .registers 5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_e6

    const/4 v1, 0x2

    if-eq p1, v1, :cond_d7

    const/4 v1, 0x3

    if-eq p1, v1, :cond_c8

    const/4 v1, 0x4

    if-eq p1, v1, :cond_b9

    const/4 v1, 0x5

    if-eq p1, v1, :cond_aa

    const/16 v1, 0xf

    if-eq p1, v1, :cond_9b

    const/16 v1, 0x38

    if-eq p1, v1, :cond_97

    const/16 v1, 0x25

    if-eq p1, v1, :cond_90

    const/16 v1, 0x26

    if-eq p1, v1, :cond_8c

    packed-switch p1, :pswitch_data_f6

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_10e

    return v1

    .line 1
    :pswitch_27
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->p()Z

    move-result p1

    if-eqz p1, :cond_54

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    if-eq p1, v2, :cond_38

    const/4 v1, 0x1

    :cond_38
    if-eqz v1, :cond_42

    const p1, 0x7f090038

    .line 3
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    .line 4
    :cond_42
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p1}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p1

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Spannable;

    invoke-static {v1, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->selectWord(Landroid/text/Spannable;I)V

    .line 6
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->startTextSelectionMode()V

    :cond_54
    return v0

    .line 7
    :pswitch_55
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->p()Z

    move-result p1

    if-eqz p1, :cond_77

    .line 8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result p1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    if-eq p1, v2, :cond_66

    const/4 v1, 0x1

    :cond_66
    if-eqz v1, :cond_70

    const p1, 0x1020029

    .line 9
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    .line 10
    :cond_70
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p0, p1}, Ljoa/zipper/editor/s/a;->a(Landroid/view/View;Landroid/text/Spannable;)V

    :cond_77
    return v0

    .line 11
    :pswitch_78
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView;->a(I)V

    return v0

    .line 12
    :pswitch_7c
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    instance-of v2, v1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;

    if-eqz v2, :cond_8b

    .line 13
    check-cast v1, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;

    .line 14
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v2, Landroid/text/Spannable;

    invoke-virtual {v1, p0, v2, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->doFunction(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)Z

    :cond_8b
    return v0

    .line 15
    :cond_8c
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->showIme(Z)V

    return v0

    .line 16
    :cond_90
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->q0:Z

    xor-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setHorizontallyScrolling(Z)V

    return v0

    .line 17
    :cond_97
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->B()V

    return v0

    .line 18
    :cond_9b
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->n()Z

    move-result p1

    if-eqz p1, :cond_a9

    const p1, 0x7f0900fa

    .line 19
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    :cond_a9
    return v0

    .line 20
    :cond_aa
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->m()Z

    move-result p1

    if-eqz p1, :cond_b8

    const p1, 0x1020022

    .line 21
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    :cond_b8
    return v0

    .line 22
    :cond_b9
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->l()Z

    move-result p1

    if-eqz p1, :cond_c7

    const p1, 0x1020020

    .line 23
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    :cond_c7
    return v0

    .line 24
    :cond_c8
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->k()Z

    move-result p1

    if-eqz p1, :cond_d6

    const p1, 0x1020021

    .line 25
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    :cond_d6
    return v0

    .line 26
    :cond_d7
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->q()Z

    move-result p1

    if-eqz p1, :cond_e5

    const p1, 0x7f090174

    .line 27
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    :cond_e5
    return v0

    .line 28
    :cond_e6
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->p()Z

    move-result p1

    if-eqz p1, :cond_f4

    const p1, 0x102001f

    .line 29
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    :cond_f4
    return v0

    nop

    :pswitch_data_f6
    .packed-switch 0x13
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
    .end packed-switch

    :pswitch_data_10e
    .packed-switch 0x2b
        :pswitch_78
        :pswitch_78
        :pswitch_78
        :pswitch_78
        :pswitch_78
        :pswitch_78
        :pswitch_78
        :pswitch_78
        :pswitch_78
        :pswitch_55
        :pswitch_27
    .end packed-switch
.end method

.method protected drawableStateChanged()V
    .registers 4

    .line 1
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->c:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-nez v0, :cond_21

    :cond_d
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->e:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_17

    .line 3
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-nez v0, :cond_21

    :cond_17
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->f:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_24

    .line 4
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 5
    :cond_21
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->K()V

    .line 6
    :cond_24
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v0, :cond_68

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v1

    .line 8
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_3b

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 9
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 10
    :cond_3b
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_4a

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 11
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 12
    :cond_4a
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_59

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v2

    if-eqz v2, :cond_59

    .line 13
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 14
    :cond_59
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_68

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v2

    if-eqz v2, :cond_68

    .line 15
    iget-object v0, v0, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_68
    return-void
.end method

.method e()Z
    .registers 12

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    const/4 v1, 0x0

    if-eqz v0, :cond_5c

    .line 3
    iget-boolean v2, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    if-nez v2, :cond_d

    .line 4
    iget-boolean v3, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->h:Z

    if-eqz v3, :cond_5c

    .line 5
    :cond_d
    iput-boolean v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    .line 6
    iput-boolean v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->h:Z

    .line 7
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    iget-object v3, v3, Ljoa/zipper/editor/text/TextView$InputMethodState;->d:Landroid/view/inputmethod/ExtractedTextRequest;

    if-eqz v3, :cond_5c

    .line 8
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "input_method"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v10, :cond_5c

    .line 9
    iget v4, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    if-gez v4, :cond_2f

    if-nez v2, :cond_2f

    const/4 v2, -0x2

    .line 10
    iput v2, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    .line 11
    :cond_2f
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    if-eqz v2, :cond_5c

    .line 12
    iget v4, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    if-ltz v4, :cond_5c

    iget v4, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->k:I

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-gt v4, v2, :cond_5c

    iget v6, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->j:I

    iget v7, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->k:I

    if-gt v6, v7, :cond_5c

    .line 13
    iget v8, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->l:I

    iget-object v9, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->e:Landroid/view/inputmethod/ExtractedText;

    move-object v4, p0

    move-object v5, v3

    invoke-virtual/range {v4 .. v9}, Ljoa/zipper/editor/text/TextView;->a(Landroid/view/inputmethod/ExtractedTextRequest;IIILandroid/view/inputmethod/ExtractedText;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 14
    iget v0, v3, Landroid/view/inputmethod/ExtractedTextRequest;->token:I

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    iget-object v1, v1, Ljoa/zipper/editor/text/TextView$InputMethodState;->e:Landroid/view/inputmethod/ExtractedText;

    invoke-virtual {v10, p0, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->updateExtractedText(Landroid/view/View;ILandroid/view/inputmethod/ExtractedText;)V

    const/4 v0, 0x1

    return v0

    :cond_5c
    return v1
.end method

.method public enableBlinkCursor(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->o1:Z

    return-void
.end method

.method public enableUnderline(Z)V
    .registers 3

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->V0:Z

    if-eq v0, p1, :cond_19

    .line 2
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->V0:Z

    if-eqz p1, :cond_10

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->S0:Landroid/graphics/Paint;

    iget v0, p0, Ljoa/zipper/editor/text/TextView;->U0:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_16

    .line 4
    :cond_10
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->S0:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 5
    :goto_16
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_19
    return-void
.end method

.method public enableUndo(Z)V
    .registers 3

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->l1:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 2
    :cond_5
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->Q0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    if-eqz p1, :cond_17

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->K:Landroid/text/TextWatcher;

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    goto :goto_1c

    .line 5
    :cond_17
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->K:Landroid/text/TextWatcher;

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 6
    :goto_1c
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->l1:Z

    return-void
.end method

.method public endBatchEdit()V
    .registers 3

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->m0:Z

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    if-eqz v0, :cond_12

    .line 3
    iget v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-nez v1, :cond_12

    .line 4
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/TextView$InputMethodState;)V

    :cond_12
    return-void
.end method

.method public extractText(Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)Z
    .registers 9

    const/4 v2, -0x1

    const/4 v3, -0x1

    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v5, p2

    .line 1
    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/TextView;->a(Landroid/view/inputmethod/ExtractedTextRequest;IIILandroid/view/inputmethod/ExtractedText;)Z

    move-result p1

    return p1
.end method

.method f()V
    .registers 4

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    if-gez v0, :cond_11

    .line 4
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v1, v1, 0x70

    const/16 v2, 0x50

    if-ne v1, v2, :cond_14

    .line 5
    :cond_11
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->F()V

    :cond_14
    if-ltz v0, :cond_28

    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->H0:Z

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljoa/zipper/editor/text/TextView;->f0:J

    .line 9
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->C()V

    .line 10
    :cond_28
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->s()V

    return-void
.end method

.method protected g()V
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v0, :cond_f

    .line 3
    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->updatePosition()V

    .line 5
    :cond_f
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v0, :cond_1e

    .line 6
    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->updatePosition()V

    :cond_1e
    return-void
.end method

.method public final getAutoLinkMask()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->r0:I

    return v0
.end method

.method public getBaseline()I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez v0, :cond_9

    .line 2
    invoke-super {p0}, Landroid/view/View;->getBaseline()I

    move-result v0

    return v0

    .line 3
    :cond_9
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v0, v0, 0x70

    const/16 v1, 0x30

    const/4 v2, 0x0

    if-eq v0, v1, :cond_18

    const/4 v0, 0x1

    .line 4
    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result v0

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 5
    :goto_19
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v1

    add-int/2addr v1, v0

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0, v2}, Ljoa/zipper/editor/text/Layout;->getLineBaseline(I)I

    move-result v0

    add-int/2addr v1, v0

    return v1
.end method

.method protected getBottomPaddingOffset()I
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->q:F

    iget v1, p0, Ljoa/zipper/editor/text/TextView;->o:F

    add-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getCompoundDrawablePadding()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v0, :cond_7

    .line 2
    iget v0, v0, Ljoa/zipper/editor/text/TextView$Drawables;->n:I

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public getCompoundDrawables()[Landroid/graphics/drawable/Drawable;
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x4

    if-eqz v0, :cond_1c

    new-array v5, v5, [Landroid/graphics/drawable/Drawable;

    .line 2
    iget-object v6, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    aput-object v6, v5, v4

    iget-object v4, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    aput-object v4, v5, v3

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    aput-object v3, v5, v2

    iget-object v0, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    aput-object v0, v5, v1

    return-object v5

    :cond_1c
    new-array v0, v5, [Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x0

    aput-object v5, v0, v4

    aput-object v5, v0, v3

    aput-object v5, v0, v2

    aput-object v5, v0, v1

    return-object v0
.end method

.method public getCompoundPaddingBottom()I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v0, :cond_12

    .line 2
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_9

    goto :goto_12

    .line 3
    :cond_9
    iget v1, p0, Landroid/view/View;->mPaddingBottom:I

    iget v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->n:I

    add-int/2addr v1, v2

    iget v0, v0, Ljoa/zipper/editor/text/TextView$Drawables;->g:I

    add-int/2addr v1, v0

    return v1

    .line 4
    :cond_12
    :goto_12
    iget v0, p0, Landroid/view/View;->mPaddingBottom:I

    return v0
.end method

.method public getCompoundPaddingLeft()I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v0, :cond_12

    .line 2
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_9

    goto :goto_12

    .line 3
    :cond_9
    iget v1, p0, Landroid/view/View;->mPaddingLeft:I

    iget v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->n:I

    add-int/2addr v1, v2

    iget v0, v0, Ljoa/zipper/editor/text/TextView$Drawables;->h:I

    add-int/2addr v1, v0

    return v1

    .line 4
    :cond_12
    :goto_12
    iget v0, p0, Landroid/view/View;->mPaddingLeft:I

    return v0
.end method

.method public getCompoundPaddingRight()I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v0, :cond_12

    .line 2
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_9

    goto :goto_12

    .line 3
    :cond_9
    iget v1, p0, Landroid/view/View;->mPaddingRight:I

    iget v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->n:I

    add-int/2addr v1, v2

    iget v0, v0, Ljoa/zipper/editor/text/TextView$Drawables;->i:I

    add-int/2addr v1, v0

    return v1

    .line 4
    :cond_12
    :goto_12
    iget v0, p0, Landroid/view/View;->mPaddingRight:I

    return v0
.end method

.method public getCompoundPaddingTop()I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v0, :cond_12

    .line 2
    iget-object v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_9

    goto :goto_12

    .line 3
    :cond_9
    iget v1, p0, Landroid/view/View;->mPaddingTop:I

    iget v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->n:I

    add-int/2addr v1, v2

    iget v0, v0, Ljoa/zipper/editor/text/TextView$Drawables;->f:I

    add-int/2addr v1, v0

    return v1

    .line 4
    :cond_12
    :goto_12
    iget v0, p0, Landroid/view/View;->mPaddingTop:I

    return v0
.end method

.method public final getCurrentHintTextColor()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->e:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_7

    iget v0, p0, Ljoa/zipper/editor/text/TextView;->g:I

    goto :goto_9

    :cond_7
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->d:I

    :goto_9
    return v0
.end method

.method public final getCurrentTextColor()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->d:I

    return v0
.end method

.method protected getDefaultEditable()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected getDefaultMovementMethod()Ljoa/zipper/editor/text/MovementMethod;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getEditableText()Landroid/text/Editable;
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Editable;

    if-eqz v1, :cond_9

    check-cast v0, Landroid/text/Editable;

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return-object v0
.end method

.method public getEllipsize()Ljoa/zipper/editor/text/TextUtils$TruncateAt;
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    return-object v0
.end method

.method public getError()Ljava/lang/CharSequence;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getExtendedPaddingBottom()I
    .registers 6

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->w0:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v0

    return v0

    .line 3
    :cond_a
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    iget v1, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    if-gt v0, v1, :cond_19

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v0

    return v0

    .line 5
    :cond_19
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v0

    .line 6
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v1

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    sub-int/2addr v2, v0

    sub-int/2addr v2, v1

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    iget v3, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    invoke-virtual {v0, v3}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v0

    if-lt v0, v2, :cond_32

    return v1

    .line 9
    :cond_32
    iget v3, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v3, v3, 0x70

    const/16 v4, 0x30

    if-ne v3, v4, :cond_3d

    add-int/2addr v1, v2

    sub-int/2addr v1, v0

    return v1

    :cond_3d
    const/16 v4, 0x50

    if-ne v3, v4, :cond_42

    return v1

    :cond_42
    sub-int/2addr v2, v0

    .line 10
    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    return v1
.end method

.method public getExtendedPaddingTop()I
    .registers 6

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->w0:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v0

    return v0

    .line 3
    :cond_a
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    iget v1, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    if-gt v0, v1, :cond_19

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v0

    return v0

    .line 5
    :cond_19
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v0

    .line 6
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v1

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    sub-int/2addr v2, v0

    sub-int/2addr v2, v1

    .line 8
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    iget v3, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    invoke-virtual {v1, v3}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v1

    if-lt v1, v2, :cond_32

    return v0

    .line 9
    :cond_32
    iget v3, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v3, v3, 0x70

    const/16 v4, 0x30

    if-ne v3, v4, :cond_3b

    return v0

    :cond_3b
    const/16 v4, 0x50

    if-ne v3, v4, :cond_42

    add-int/2addr v0, v2

    sub-int/2addr v0, v1

    return v0

    :cond_42
    sub-int/2addr v2, v1

    .line 10
    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    return v0
.end method

.method public getFilters()[Landroid/text/InputFilter;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->O0:[Landroid/text/InputFilter;

    return-object v0
.end method

.method public getFocusedRect(Landroid/graphics/Rect;)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez v0, :cond_8

    .line 2
    invoke-super {p0, p1}, Landroid/view/View;->getFocusedRect(Landroid/graphics/Rect;)V

    return-void

    .line 3
    :cond_8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v0

    if-gez v0, :cond_12

    .line 4
    invoke-super {p0, p1}, Landroid/view/View;->getFocusedRect(Landroid/graphics/Rect;)V

    return-void

    .line 5
    :cond_12
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v1

    .line 6
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v2, v1}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v2

    iput v2, p1, Landroid/graphics/Rect;->top:I

    .line 7
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v2, v1}, Ljoa/zipper/editor/text/Layout;->getLineBottom(I)I

    move-result v1

    iput v1, p1, Landroid/graphics/Rect;->bottom:I

    .line 8
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/Layout;->getPrimaryHorizontal(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    add-int/lit8 v0, v0, 0x1

    .line 9
    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 10
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v0

    .line 11
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v1

    .line 12
    iget v2, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v2, v2, 0x70

    const/16 v3, 0x30

    if-eq v2, v3, :cond_4b

    const/4 v2, 0x0

    .line 13
    invoke-direct {p0, v2}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result v2

    add-int/2addr v1, v2

    .line 14
    :cond_4b
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    return-void
.end method

.method public getFreezesText()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->h:Z

    return v0
.end method

.method public getGravity()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    return v0
.end method

.method public getHint()Ljava/lang/CharSequence;
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$CapturedViewProperty;
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final getHintTextColors()Landroid/content/res/ColorStateList;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->e:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getImeActionId()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-eqz v0, :cond_7

    iget v0, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->d:I

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public getImeActionLabel()Ljava/lang/CharSequence;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-eqz v0, :cond_7

    iget-object v0, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->c:Ljava/lang/CharSequence;

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return-object v0
.end method

.method public getImeOptions()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-eqz v0, :cond_7

    iget v0, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->a:I

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public getInputExtras(Z)Landroid/os/Bundle;
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    const/4 v1, 0x0

    if-nez v0, :cond_f

    if-nez p1, :cond_8

    return-object v1

    .line 2
    :cond_8
    new-instance v0, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 3
    :cond_f
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->e:Landroid/os/Bundle;

    if-nez v2, :cond_1f

    if-nez p1, :cond_18

    return-object v1

    .line 4
    :cond_18
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    iput-object p1, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->e:Landroid/os/Bundle;

    .line 5
    :cond_1f
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iget-object p1, p1, Ljoa/zipper/editor/text/TextView$InputContentType;->e:Landroid/os/Bundle;

    return-object p1
.end method

.method public getInputType()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    return v0
.end method

.method getInsertionController()Ljoa/zipper/editor/text/TextView$CursorController;
    .registers 3

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->k0:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 2
    :cond_6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-nez v0, :cond_1c

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InsertionPointCursorController;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    .line 6
    :cond_1c
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    return-object v0
.end method

.method public final getJotaMovementMethod()Ljoa/zipper/editor/text/MovementMethod;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    return-object v0
.end method

.method public final getKeyListener()Landroid/text/method/KeyListener;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    return-object v0
.end method

.method public final getLayout()Ljoa/zipper/editor/text/Layout;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    return-object v0
.end method

.method protected getLeftFadingEdgeStrength()F
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/view/View;->getLeftFadingEdgeStrength()F

    move-result v0

    return v0
.end method

.method protected getLeftPaddingOffset()I
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v0

    iget v1, p0, Landroid/view/View;->mPaddingLeft:I

    sub-int/2addr v0, v1

    iget v1, p0, Ljoa/zipper/editor/text/TextView;->p:F

    iget v2, p0, Ljoa/zipper/editor/text/TextView;->o:F

    sub-float/2addr v1, v2

    const/4 v2, 0x0

    .line 2
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-int v1, v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getLineBounds(ILandroid/graphics/Rect;)I
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez v0, :cond_b

    const/4 p1, 0x0

    if-eqz p2, :cond_a

    .line 2
    invoke-virtual {p2, p1, p1, p1, p1}, Landroid/graphics/Rect;->set(IIII)V

    :cond_a
    return p1

    .line 3
    :cond_b
    invoke-virtual {v0, p1, p2}, Ljoa/zipper/editor/text/Layout;->getLineBounds(ILandroid/graphics/Rect;)I

    move-result p1

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v0

    .line 5
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v1, v1, 0x70

    const/16 v2, 0x30

    if-eq v1, v2, :cond_21

    const/4 v1, 0x1

    .line 6
    invoke-direct {p0, v1}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result v1

    add-int/2addr v0, v1

    :cond_21
    if-eqz p2, :cond_2a

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v1

    invoke-virtual {p2, v1, v0}, Landroid/graphics/Rect;->offset(II)V

    :cond_2a
    add-int/2addr p1, v0

    return p1
.end method

.method public getLineCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public getLineHeight()I
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Ljoa/zipper/editor/text/TextView;->t0:F

    mul-float v0, v0, v1

    iget v1, p0, Ljoa/zipper/editor/text/TextView;->u0:F

    add-float/2addr v0, v1

    invoke-static {v0}, Lcom/android/internal/util/FastMath;->round(F)I

    move-result v0

    return v0
.end method

.method public final getLinkTextColors()Landroid/content/res/ColorStateList;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->f:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public final getLinksClickable()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->s0:Z

    return v0
.end method

.method public getOffset(II)I
    .registers 5

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p1, -0x1

    return p1

    .line 2
    :cond_8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingTop()I

    move-result v0

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    .line 3
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getTotalPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    add-int/2addr p2, v0

    .line 6
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result p2

    .line 7
    invoke-direct {p0, p2, p1}, Ljoa/zipper/editor/text/TextView;->b(II)I

    move-result p1

    return p1
.end method

.method public getOffsetForPosition(FF)I
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p1, -0x1

    return p1

    .line 2
    :cond_8
    invoke-direct {p0, p2}, Ljoa/zipper/editor/text/TextView;->b(F)I

    move-result p2

    .line 3
    invoke-direct {p0, p2, p1}, Ljoa/zipper/editor/text/TextView;->a(IF)I

    move-result p1

    return p1
.end method

.method public getPaint()Landroid/text/TextPaint;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    return-object v0
.end method

.method public getPaintFlags()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFlags()I

    move-result v0

    return v0
.end method

.method public getPrivateImeOptions()Ljava/lang/String;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-eqz v0, :cond_7

    iget-object v0, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->b:Ljava/lang/String;

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return-object v0
.end method

.method protected getRightFadingEdgeStrength()F
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/view/View;->getRightFadingEdgeStrength()F

    move-result v0

    return v0
.end method

.method protected getRightPaddingOffset()I
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v0

    iget v1, p0, Landroid/view/View;->mPaddingRight:I

    sub-int/2addr v0, v1

    neg-int v0, v0

    iget v1, p0, Ljoa/zipper/editor/text/TextView;->p:F

    iget v2, p0, Ljoa/zipper/editor/text/TextView;->o:F

    add-float/2addr v1, v2

    const/4 v2, 0x0

    .line 2
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-int v1, v1

    add-int/2addr v0, v1

    return v0
.end method

.method getSelectionController()Ljoa/zipper/editor/text/TextView$CursorController;
    .registers 3

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->l0:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 2
    :cond_6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-nez v0, :cond_1c

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    .line 6
    :cond_1c
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    return-object v0
.end method

.method public getSelectionEnd()I
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    return v0
.end method

.method public getSelectionStart()I
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    return v0
.end method

.method public getText()Ljava/lang/CharSequence;
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$CapturedViewProperty;
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final getTextColors()Landroid/content/res/ColorStateList;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->c:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTextScaleX()F
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextScaleX()F

    move-result v0

    return v0
.end method

.method public getTextSize()F
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    return v0
.end method

.method protected getTopPaddingOffset()I
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->q:F

    iget v1, p0, Ljoa/zipper/editor/text/TextView;->o:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getTotalPaddingBottom()I
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ljoa/zipper/editor/text/TextView;->a(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getTotalPaddingLeft()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v0

    return v0
.end method

.method public getTotalPaddingRight()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v0

    return v0
.end method

.method public getTotalPaddingTop()I
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final getTransformationMethod()Landroid/text/method/TransformationMethod;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    return-object v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method public getUrls()[Ljoa/zipper/editor/text/style/URLSpan;
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Spanned;

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    .line 2
    move-object v1, v0

    check-cast v1, Landroid/text/Spanned;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v3, Ljoa/zipper/editor/text/style/URLSpan;

    invoke-interface {v1, v2, v0, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/style/URLSpan;

    return-object v0

    :cond_17
    new-array v0, v2, [Ljoa/zipper/editor/text/style/URLSpan;

    return-object v0
.end method

.method public getVisibleHeight()I
    .registers 3

    .line 1
    iget v0, p0, Landroid/view/View;->mBottom:I

    iget v1, p0, Landroid/view/View;->mTop:I

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public hasSelection()Z
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-ltz v0, :cond_e

    if-eq v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 9

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 2
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 3
    iget v1, p0, Landroid/view/View;->mScrollX:I

    .line 4
    iget v2, p0, Landroid/view/View;->mScrollY:I

    .line 5
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v3, :cond_98

    .line 6
    iget-object v4, v3, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    if-ne p1, v4, :cond_30

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result p1

    .line 8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v4

    .line 9
    iget v5, p0, Landroid/view/View;->mBottom:I

    iget v6, p0, Landroid/view/View;->mTop:I

    sub-int/2addr v5, v6

    sub-int/2addr v5, v4

    sub-int/2addr v5, p1

    .line 10
    iget v4, p0, Landroid/view/View;->mPaddingLeft:I

    add-int/2addr v1, v4

    .line 11
    iget v3, v3, Ljoa/zipper/editor/text/TextView$Drawables;->l:I

    sub-int/2addr v5, v3

    div-int/lit8 v5, v5, 0x2

    :goto_2d
    add-int/2addr p1, v5

    :goto_2e
    add-int/2addr v2, p1

    goto :goto_98

    .line 12
    :cond_30
    iget-object v4, v3, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    if-ne p1, v4, :cond_55

    .line 13
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result p1

    .line 14
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v4

    .line 15
    iget v5, p0, Landroid/view/View;->mBottom:I

    iget v6, p0, Landroid/view/View;->mTop:I

    sub-int/2addr v5, v6

    sub-int/2addr v5, v4

    sub-int/2addr v5, p1

    .line 16
    iget v4, p0, Landroid/view/View;->mRight:I

    iget v6, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v4, v6

    iget v6, p0, Landroid/view/View;->mPaddingRight:I

    sub-int/2addr v4, v6

    iget v6, v3, Ljoa/zipper/editor/text/TextView$Drawables;->i:I

    sub-int/2addr v4, v6

    add-int/2addr v1, v4

    .line 17
    iget v3, v3, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    sub-int/2addr v5, v3

    div-int/lit8 v5, v5, 0x2

    goto :goto_2d

    .line 18
    :cond_55
    iget-object v4, v3, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    if-ne p1, v4, :cond_72

    .line 19
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result p1

    .line 20
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v4

    .line 21
    iget v5, p0, Landroid/view/View;->mRight:I

    iget v6, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v5, v6

    sub-int/2addr v5, v4

    sub-int/2addr v5, p1

    .line 22
    iget v3, v3, Ljoa/zipper/editor/text/TextView$Drawables;->j:I

    sub-int/2addr v5, v3

    div-int/lit8 v5, v5, 0x2

    add-int/2addr p1, v5

    add-int/2addr v1, p1

    .line 23
    iget p1, p0, Landroid/view/View;->mPaddingTop:I

    goto :goto_2e

    .line 24
    :cond_72
    iget-object v4, v3, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    if-ne p1, v4, :cond_98

    .line 25
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result p1

    .line 26
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v4

    .line 27
    iget v5, p0, Landroid/view/View;->mRight:I

    iget v6, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr v5, v6

    sub-int/2addr v5, v4

    sub-int/2addr v5, p1

    .line 28
    iget v4, v3, Ljoa/zipper/editor/text/TextView$Drawables;->k:I

    sub-int/2addr v5, v4

    div-int/lit8 v5, v5, 0x2

    add-int/2addr p1, v5

    add-int/2addr v1, p1

    .line 29
    iget p1, p0, Landroid/view/View;->mBottom:I

    iget v4, p0, Landroid/view/View;->mTop:I

    sub-int/2addr p1, v4

    iget v4, p0, Landroid/view/View;->mPaddingBottom:I

    sub-int/2addr p1, v4

    iget v3, v3, Ljoa/zipper/editor/text/TextView$Drawables;->g:I

    sub-int/2addr p1, v3

    goto :goto_2e

    .line 30
    :cond_98
    :goto_98
    iget p1, v0, Landroid/graphics/Rect;->left:I

    add-int/2addr p1, v1

    iget v3, v0, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v2

    iget v4, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v2

    invoke-virtual {p0, p1, v3, v4, v0}, Landroid/view/View;->invalidate(IIII)V

    :cond_a7
    return-void
.end method

.method public isBlinkCursorEnabled()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->o1:Z

    return v0
.end method

.method public isHorizontalScrollBarEnabled()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public isImeShown()Z
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public isInTextSelectionMode()Z
    .registers 2

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->n0:Z

    return v0
.end method

.method public isInputMethodTarget()Z
    .registers 3

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_16

    .line 2
    invoke-virtual {v0, p0}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method protected isPaddingOffsetRequired()Z
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->o:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_e

    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v0, :cond_c

    goto :goto_e

    :cond_c
    const/4 v0, 0x0

    goto :goto_f

    :cond_e
    :goto_e
    const/4 v0, 0x1

    :goto_f
    return v0
.end method

.method protected isVerticalScrollBarHidden()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public length()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method

.method public moveCursorToVisibleOffset()Z
    .registers 11

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Spannable;

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 2
    :cond_8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    if-eq v0, v2, :cond_13

    return v1

    .line 4
    :cond_13
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v2, v0}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v2

    .line 5
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v3, v2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v3

    .line 6
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v4, v5}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v4

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v5

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v6

    sub-int/2addr v5, v6

    sub-int v6, v4, v3

    .line 8
    div-int/lit8 v7, v6, 0x2

    .line 9
    div-int/lit8 v8, v5, 0x4

    if-le v7, v8, :cond_43

    move v7, v8

    .line 10
    :cond_43
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v8

    add-int v9, v8, v7

    if-ge v3, v9, :cond_53

    .line 11
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    add-int/2addr v9, v6

    invoke-virtual {v2, v9}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v2

    goto :goto_5e

    :cond_53
    add-int/2addr v5, v8

    sub-int/2addr v5, v7

    if-le v4, v5, :cond_5e

    .line 12
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    sub-int/2addr v5, v6

    invoke-virtual {v2, v5}, Ljoa/zipper/editor/text/Layout;->getLineForVertical(I)I

    move-result v2

    .line 13
    :cond_5e
    :goto_5e
    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    .line 14
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v4

    .line 15
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    int-to-float v6, v4

    invoke-virtual {v5, v2, v6}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    .line 16
    iget-object v6, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v6, v2, v3}, Ljoa/zipper/editor/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v2

    if-ge v5, v2, :cond_88

    move v3, v5

    goto :goto_89

    :cond_88
    move v3, v2

    :goto_89
    if-le v5, v2, :cond_8c

    goto :goto_8d

    :cond_8c
    move v5, v2

    :goto_8d
    if-ge v0, v3, :cond_90

    goto :goto_95

    :cond_90
    if-le v0, v5, :cond_94

    move v3, v5

    goto :goto_95

    :cond_94
    move v3, v0

    :goto_95
    if-eq v3, v0, :cond_a0

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0, v3}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    const/4 v0, 0x1

    return v0

    :cond_a0
    return v1
.end method

.method public movePage(ZZ)Z
    .registers 9

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_a

    return v1

    .line 2
    :cond_a
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v2, v1}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v2

    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v3

    sub-int/2addr v2, v3

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getVisibleHeight()I

    move-result v3

    .line 4
    div-int/2addr v3, v2

    .line 5
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-static {v2}, Ljoa/zipper/editor/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v2

    .line 6
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v5, v2}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v2

    sub-int/2addr v3, v1

    if-eqz p1, :cond_2e

    const/4 p1, -0x1

    goto :goto_2f

    :cond_2e
    const/4 p1, 0x1

    :goto_2f
    mul-int v3, v3, p1

    add-int/2addr v2, v3

    if-gez v2, :cond_35

    goto :goto_36

    :cond_35
    move v4, v2

    :goto_36
    if-lt v4, v0, :cond_3a

    add-int/lit8 v4, v0, -0x1

    .line 7
    :cond_3a
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {p1, v4}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p1

    if-eqz p2, :cond_4a

    .line 8
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p2, Landroid/text/Spannable;

    invoke-static {p2, p1}, Ljoa/zipper/editor/text/Selection;->extendSelection(Landroid/text/Spannable;I)V

    goto :goto_51

    .line 9
    :cond_4a
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p2, Landroid/text/Spannable;

    invoke-static {p2, p1, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    :goto_51
    return v1
.end method

.method public moveToLine(I)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v0, :cond_13

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    if-eqz v1, :cond_13

    .line 2
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p1

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0, p1, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    :cond_13
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->j:Z

    .line 3
    iget-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->x:Z

    if-eqz v1, :cond_f

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->H()V

    .line 5
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->x:Z

    .line 6
    :cond_f
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v1, :cond_1c

    .line 8
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    .line 9
    :cond_1c
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v1, :cond_23

    .line 10
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    :cond_23
    return-void
.end method

.method public onBeginBatchEdit()V
    .registers 1

    return-void
.end method

.method public onCheckIsTextEditor()Z
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public onCommitCompletion(Landroid/view/inputmethod/CompletionInfo;)V
    .registers 2

    return-void
.end method

.method protected onCreateContextMenu(Landroid/view/ContextMenu;)V
    .registers 8

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onCreateContextMenu(Landroid/view/ContextMenu;)V

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/TextView$MenuHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljoa/zipper/editor/text/TextView$MenuHandler;-><init>(Ljoa/zipper/editor/text/TextView;Ljoa/zipper/editor/text/TextView$1;)V

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_17

    const/4 v1, 0x1

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    .line 4
    :goto_18
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getInputType()I

    move-result v2

    if-nez v2, :cond_2d

    const v2, 0x7f09012d

    const v5, 0x7f0e011b

    .line 5
    invoke-interface {p1, v4, v2, v4, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 6
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    const/4 v2, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v2, 0x0

    .line 7
    :goto_2e
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->p()Z

    move-result v5

    if-eqz v5, :cond_69

    .line 8
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-static {v2}, Ljoa/zipper/editor/text/JotaTextKeyListener;->getMetaStateSelecting(Ljava/lang/CharSequence;)I

    move-result v2

    if-eqz v2, :cond_4b

    const v2, 0x1020029

    const v5, 0x7f0e011f

    .line 9
    invoke-interface {p1, v4, v2, v4, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 10
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    :goto_49
    const/4 v2, 0x1

    goto :goto_69

    :cond_4b
    if-eqz v1, :cond_5b

    const v2, 0x7f090038

    const v5, 0x7f0e0035

    .line 11
    invoke-interface {p1, v4, v2, v4, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 12
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    goto :goto_49

    :cond_5b
    const v2, 0x1020028

    const v5, 0x7f0e011a

    .line 13
    invoke-interface {p1, v4, v2, v4, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 14
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    goto :goto_49

    .line 15
    :cond_69
    :goto_69
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->q()Z

    move-result v5

    if-eqz v5, :cond_83

    const v2, 0x7f0e00d0

    const v5, 0x7f090174

    .line 16
    invoke-interface {p1, v4, v5, v4, v2}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 17
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v5, 0x7a

    .line 18
    invoke-interface {v2, v5}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x1

    .line 19
    :cond_83
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->n()Z

    move-result v5

    if-eqz v5, :cond_9d

    const v2, 0x7f0e00ab

    const v5, 0x7f0900fa

    .line 20
    invoke-interface {p1, v4, v5, v4, v2}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 21
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v5, 0x79

    .line 22
    invoke-interface {v2, v5}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x1

    .line 23
    :cond_9d
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->l()Z

    move-result v5

    if-eqz v5, :cond_b9

    if-eqz v1, :cond_b9

    const v2, 0x7f0e005a

    const v5, 0x1020020

    .line 24
    invoke-interface {p1, v4, v5, v4, v2}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 25
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v5, 0x78

    .line 26
    invoke-interface {v2, v5}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x1

    .line 27
    :cond_b9
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->k()Z

    move-result v5

    if-eqz v5, :cond_d5

    if-eqz v1, :cond_d5

    const v2, 0x7f0e0056

    const v5, 0x1020021

    .line 28
    invoke-interface {p1, v4, v5, v4, v2}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 29
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v5, 0x63

    .line 30
    invoke-interface {v2, v5}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x1

    .line 31
    :cond_d5
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->m()Z

    move-result v5

    if-eqz v5, :cond_ef

    const v2, 0x1020022

    const v5, 0x7f0e010b

    .line 32
    invoke-interface {p1, v4, v2, v4, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 33
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v5, 0x76

    .line 34
    invoke-interface {v2, v5}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x1

    .line 35
    :cond_ef
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->o()Z

    move-result v5

    if-eqz v5, :cond_109

    const v2, 0x102001f

    const v5, 0x7f0e0119

    .line 36
    invoke-interface {p1, v4, v2, v4, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    .line 37
    invoke-interface {v2, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v5, 0x61

    .line 38
    invoke-interface {v2, v5}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x1

    .line 39
    :cond_109
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->k()Z

    move-result v5

    if-eqz v5, :cond_126

    if-eqz v1, :cond_126

    .line 40
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->T0:Ljava/lang/String;

    if-eqz v1, :cond_126

    const v2, 0x7f09005c

    .line 41
    invoke-interface {p1, v4, v2, v4, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    .line 42
    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v1

    const/16 v2, 0x64

    .line 43
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x1

    .line 44
    :cond_126
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->isInputMethodTarget()Z

    move-result v1

    if-eqz v1, :cond_13a

    const v1, 0x1020024

    const v2, 0x7f0e007f

    .line 45
    invoke-interface {p1, v3, v1, v4, v2}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v1

    .line 46
    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    const/4 v2, 0x1

    .line 47
    :cond_13a
    iget-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->q1:Z

    if-eqz v1, :cond_14c

    const v1, 0x7f0900b4

    const v2, 0x7f0e00e0

    .line 48
    invoke-interface {p1, v4, v1, v4, v2}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    goto :goto_14d

    :cond_14c
    move v3, v2

    :goto_14d
    if-eqz v3, :cond_158

    .line 49
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->u()V

    const v0, 0x7f0e0061

    .line 50
    invoke-interface {p1, v0}, Landroid/view/ContextMenu;->setHeaderTitle(I)Landroid/view/ContextMenu;

    :cond_158
    return-void
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .registers 6

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->onCheckIsTextEditor()Z

    move-result v0

    if-eqz v0, :cond_b3

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    if-nez v0, :cond_11

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/TextView$InputMethodState;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InputMethodState;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    .line 4
    :cond_11
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    .line 6
    iget v2, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->a:I

    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 7
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->b:Ljava/lang/String;

    iput-object v2, p1, Landroid/view/inputmethod/EditorInfo;->privateImeOptions:Ljava/lang/String;

    .line 8
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->c:Ljava/lang/CharSequence;

    iput-object v2, p1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    .line 9
    iget v2, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->d:I

    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->actionId:I

    .line 10
    iget-object v0, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->e:Landroid/os/Bundle;

    iput-object v0, p1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    goto :goto_31

    .line 11
    :cond_2f
    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 12
    :goto_31
    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    and-int/lit16 v0, v0, 0xff

    const/high16 v2, 0x40000000    # 2.0f

    if-nez v0, :cond_59

    const/16 v0, 0x82

    .line 13
    invoke-virtual {p0, v0}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 14
    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    or-int/lit8 v0, v0, 0x5

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_4e

    .line 15
    :cond_48
    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    or-int/lit8 v0, v0, 0x6

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 16
    :goto_4e
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->G()Z

    move-result v0

    if-nez v0, :cond_59

    .line 17
    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    or-int/2addr v0, v2

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 18
    :cond_59
    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v3, 0x2000f

    and-int/2addr v0, v3

    const v3, 0x20001

    if-ne v0, v3, :cond_69

    .line 19
    iget v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    or-int/2addr v0, v2

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 20
    :cond_69
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iput-object v0, p1, Landroid/view/inputmethod/EditorInfo;->hintText:Ljava/lang/CharSequence;

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Editable;

    if-eqz v0, :cond_b3

    .line 22
    new-instance v0, Ljoa/zipper/editor/text/EditableInputConnection;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/EditableInputConnection;-><init>(Ljoa/zipper/editor/text/TextView;)V

    .line 23
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v2

    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 24
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    .line 25
    iget v2, p0, Ljoa/zipper/editor/text/TextView;->O:I

    invoke-interface {v0, v2}, Landroid/view/inputmethod/InputConnection;->getCursorCapsMode(I)I

    move-result v2

    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->initialCapsMode:I

    .line 26
    sget-boolean p1, Ljoa/zipper/editor/AbcTextEditor;->e:Z

    if-nez p1, :cond_b2

    .line 27
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->n1:Z

    if-eqz p1, :cond_a1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    const/4 v2, 0x2

    if-ne p1, v2, :cond_b2

    .line 28
    :cond_a1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v2, "input_method"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_b2

    .line 29
    invoke-virtual {p1, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_b2
    return-object v0

    :cond_b3
    const/4 p1, 0x0

    return-object p1
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 3
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->r:I

    if-eqz v1, :cond_13

    .line 4
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    const/4 v1, 0x0

    .line 5
    iput v1, p0, Ljoa/zipper/editor/text/TextView;->r:I

    .line 6
    :cond_13
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v1, :cond_1a

    .line 7
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    .line 8
    :cond_1a
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v1, :cond_21

    .line 9
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    .line 10
    :cond_21
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    if-eqz v0, :cond_28

    .line 11
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->v()V

    .line 12
    :cond_28
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    if-eqz v0, :cond_2f

    .line 13
    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$Blink;->a()V

    .line 14
    :cond_2f
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->i0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v0, :cond_36

    .line 15
    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->onDetached()V

    .line 16
    :cond_36
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v0, :cond_3d

    .line 17
    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->onDetached()V

    .line 18
    :cond_3d
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->u()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 22

    move-object/from16 v7, p0

    move-object/from16 v15, p1

    .line 1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 2
    :try_start_7
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 3
    iget-boolean v0, v7, Ljoa/zipper/editor/text/TextView;->B:Z

    if-eqz v0, :cond_f

    return-void

    .line 4
    :cond_f
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v0

    .line 5
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v1

    .line 6
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v2

    .line 7
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v3

    .line 8
    iget v4, v7, Landroid/view/View;->mScrollX:I

    .line 9
    iget v5, v7, Landroid/view/View;->mScrollY:I

    .line 10
    iget v6, v7, Landroid/view/View;->mRight:I

    .line 11
    iget v8, v7, Landroid/view/View;->mLeft:I

    .line 12
    iget v9, v7, Landroid/view/View;->mBottom:I

    .line 13
    iget v10, v7, Landroid/view/View;->mTop:I

    .line 14
    iget-object v11, v7, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v11, :cond_c3

    sub-int v13, v9, v10

    sub-int/2addr v13, v3

    sub-int/2addr v13, v1

    sub-int v3, v6, v8

    sub-int/2addr v3, v2

    sub-int/2addr v3, v0

    .line 15
    iget-object v14, v11, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v14, :cond_5a

    .line 16
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 17
    iget v14, v7, Landroid/view/View;->mPaddingLeft:I

    add-int/2addr v14, v4

    int-to-float v14, v14

    add-int v16, v5, v1

    iget v12, v11, Ljoa/zipper/editor/text/TextView$Drawables;->l:I

    sub-int v12, v13, v12

    const/16 v17, 0x2

    div-int/lit8 v12, v12, 0x2

    add-int v12, v16, v12

    int-to-float v12, v12

    invoke-virtual {v15, v14, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 18
    iget-object v12, v11, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v12, v15}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 19
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 20
    :cond_5a
    iget-object v12, v11, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    if-eqz v12, :cond_7e

    .line 21
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    add-int v12, v4, v6

    sub-int/2addr v12, v8

    .line 22
    iget v14, v7, Landroid/view/View;->mPaddingRight:I

    sub-int/2addr v12, v14

    iget v14, v11, Ljoa/zipper/editor/text/TextView$Drawables;->i:I

    sub-int/2addr v12, v14

    int-to-float v12, v12

    add-int/2addr v1, v5

    iget v14, v11, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    sub-int/2addr v13, v14

    const/4 v14, 0x2

    div-int/2addr v13, v14

    add-int/2addr v1, v13

    int-to-float v1, v1

    invoke-virtual {v15, v12, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 23
    iget-object v1, v11, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v15}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 24
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 25
    :cond_7e
    iget-object v1, v11, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_9e

    .line 26
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    add-int v1, v4, v0

    .line 27
    iget v12, v11, Ljoa/zipper/editor/text/TextView$Drawables;->j:I

    sub-int v12, v3, v12

    const/4 v13, 0x2

    div-int/2addr v12, v13

    add-int/2addr v1, v12

    int-to-float v1, v1

    iget v12, v7, Landroid/view/View;->mPaddingTop:I

    add-int/2addr v12, v5

    int-to-float v12, v12

    invoke-virtual {v15, v1, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 28
    iget-object v1, v11, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v15}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 30
    :cond_9e
    iget-object v1, v11, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_c3

    .line 31
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    add-int v1, v4, v0

    .line 32
    iget v12, v11, Ljoa/zipper/editor/text/TextView$Drawables;->k:I

    sub-int/2addr v3, v12

    const/4 v12, 0x2

    div-int/2addr v3, v12

    add-int/2addr v1, v3

    int-to-float v1, v1

    add-int v3, v5, v9

    sub-int/2addr v3, v10

    iget v12, v7, Landroid/view/View;->mPaddingBottom:I

    sub-int/2addr v3, v12

    iget v12, v11, Ljoa/zipper/editor/text/TextView$Drawables;->g:I

    sub-int/2addr v3, v12

    int-to-float v3, v3

    invoke-virtual {v15, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 33
    iget-object v1, v11, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v15}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 34
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 35
    :cond_c3
    iget v1, v7, Ljoa/zipper/editor/text/TextView;->r:I

    const/4 v11, 0x0

    const/4 v3, 0x2

    if-ne v1, v3, :cond_d4

    .line 36
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    if-eqz v1, :cond_d4

    .line 37
    invoke-virtual {v1, v7}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 38
    iput v11, v7, Ljoa/zipper/editor/text/TextView;->r:I

    .line 39
    :cond_d4
    iget v1, v7, Ljoa/zipper/editor/text/TextView;->d:I

    .line 40
    iget-object v3, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez v3, :cond_dd

    .line 41
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->i()V

    .line 42
    :cond_dd
    iget-object v3, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    .line 43
    iget-object v12, v7, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    if-eqz v12, :cond_f6

    iget-object v12, v7, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v12

    if-nez v12, :cond_f6

    .line 44
    iget-object v3, v7, Ljoa/zipper/editor/text/TextView;->e:Landroid/content/res/ColorStateList;

    if-eqz v3, :cond_f2

    .line 45
    iget v3, v7, Ljoa/zipper/editor/text/TextView;->g:I

    goto :goto_f3

    :cond_f2
    move v3, v1

    .line 46
    :goto_f3
    iget-object v12, v7, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    goto :goto_f8

    :cond_f6
    move-object v12, v3

    move v3, v1

    .line 47
    :goto_f8
    iget-object v13, v7, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v13, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 48
    iget-object v3, v7, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v13

    iput-object v13, v3, Landroid/text/TextPaint;->drawableState:[I

    .line 49
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 50
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingTop()I

    move-result v3

    .line 51
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getExtendedPaddingBottom()I

    move-result v13

    add-int v14, v0, v4

    int-to-float v14, v14

    add-int v11, v3, v5

    int-to-float v11, v11

    sub-int/2addr v6, v8

    sub-int/2addr v6, v2

    add-int/2addr v6, v4

    int-to-float v2, v6

    sub-int/2addr v9, v10

    sub-int/2addr v9, v13

    add-int/2addr v9, v5

    int-to-float v4, v9

    .line 52
    iget v5, v7, Ljoa/zipper/editor/text/TextView;->o:F

    const/4 v8, 0x0

    cmpl-float v5, v5, v8

    if-eqz v5, :cond_14d

    .line 53
    iget v5, v7, Ljoa/zipper/editor/text/TextView;->p:F

    iget v6, v7, Ljoa/zipper/editor/text/TextView;->o:F

    sub-float/2addr v5, v6

    invoke-static {v8, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    add-float/2addr v14, v5

    .line 54
    iget v5, v7, Ljoa/zipper/editor/text/TextView;->p:F

    iget v6, v7, Ljoa/zipper/editor/text/TextView;->o:F

    add-float/2addr v5, v6

    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    add-float/2addr v2, v5

    .line 55
    iget v5, v7, Ljoa/zipper/editor/text/TextView;->q:F

    iget v6, v7, Ljoa/zipper/editor/text/TextView;->o:F

    sub-float/2addr v5, v6

    invoke-static {v8, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    add-float/2addr v11, v5

    .line 56
    iget v5, v7, Ljoa/zipper/editor/text/TextView;->q:F

    iget v6, v7, Ljoa/zipper/editor/text/TextView;->o:F

    add-float/2addr v5, v6

    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    add-float/2addr v4, v5

    .line 57
    :cond_14d
    invoke-virtual {v15, v14, v11, v2, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 58
    iget v2, v7, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v2, v2, 0x70

    const/16 v4, 0x30

    const/4 v9, 0x1

    if-eq v2, v4, :cond_165

    const/4 v2, 0x0

    .line 59
    invoke-direct {v7, v2}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result v4

    .line 60
    invoke-direct {v7, v9}, Ljoa/zipper/editor/text/TextView;->b(Z)I

    move-result v2

    move v11, v2

    move v10, v4

    goto :goto_167

    :cond_165
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_167
    int-to-float v0, v0

    add-int/2addr v3, v10

    int-to-float v2, v3

    .line 61
    invoke-virtual {v15, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 62
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    const/4 v2, -0x1

    if-eqz v0, :cond_205

    .line 63
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v3

    .line 64
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v4

    .line 65
    iget-boolean v0, v7, Ljoa/zipper/editor/text/TextView;->h0:Z

    if-eqz v0, :cond_203

    if-ltz v3, :cond_203

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_203

    .line 66
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    if-nez v0, :cond_191

    .line 67
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, v7, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    :cond_191
    if-ne v3, v4, :cond_1d8

    .line 68
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_1a9

    .line 69
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-wide v13, v7, Ljoa/zipper/editor/text/TextView;->f0:J

    sub-long/2addr v5, v13

    const-wide/16 v13, 0x3e8

    rem-long/2addr v5, v13

    const-wide/16 v13, 0x1f4

    cmp-long v0, v5, v13

    if-ltz v0, :cond_1af

    :cond_1a9
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->isBlinkCursorEnabled()Z

    move-result v0

    if-nez v0, :cond_203

    .line 70
    :cond_1af
    iget-boolean v0, v7, Ljoa/zipper/editor/text/TextView;->H0:Z

    if-eqz v0, :cond_1c9

    .line 71
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V
    :try_end_1b8
    .catchall {:try_start_7 .. :try_end_1b8} :catchall_321

    .line 72
    :try_start_1b8
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    iget-object v5, v7, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    iget-object v6, v7, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-virtual {v0, v3, v5, v6}, Ljoa/zipper/editor/text/Layout;->getCursorPath(ILandroid/graphics/Path;Ljava/lang/CharSequence;)V

    const/4 v5, 0x0

    .line 73
    iput-boolean v5, v7, Ljoa/zipper/editor/text/TextView;->H0:Z
    :try_end_1c4
    .catch Ljava/lang/Exception; {:try_start_1b8 .. :try_end_1c4} :catch_1c5
    .catchall {:try_start_1b8 .. :try_end_1c4} :catchall_321

    goto :goto_1c9

    :catch_1c5
    move-exception v0

    .line 74
    :try_start_1c6
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 75
    :cond_1c9
    :goto_1c9
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->b0:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->b0:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 77
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    goto :goto_200

    .line 78
    :cond_1d8
    iget-boolean v0, v7, Ljoa/zipper/editor/text/TextView;->H0:Z

    if-eqz v0, :cond_1f0

    .line 79
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V
    :try_end_1e1
    .catchall {:try_start_1c6 .. :try_end_1e1} :catchall_321

    .line 80
    :try_start_1e1
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v4, v1}, Ljoa/zipper/editor/text/Layout;->getSelectionPath(IILandroid/graphics/Path;)V

    const/4 v1, 0x0

    .line 81
    iput-boolean v1, v7, Ljoa/zipper/editor/text/TextView;->H0:Z
    :try_end_1eb
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1e1 .. :try_end_1eb} :catch_1ec
    .catchall {:try_start_1e1 .. :try_end_1eb} :catchall_321

    goto :goto_1f0

    :catch_1ec
    move-exception v0

    .line 82
    :try_start_1ed
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 83
    :cond_1f0
    :goto_1f0
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->b0:Landroid/graphics/Paint;

    iget v1, v7, Ljoa/zipper/editor/text/TextView;->c0:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->b0:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->G0:Landroid/graphics/Path;

    :goto_200
    move-object v13, v0

    move v0, v4

    goto :goto_208

    :cond_203
    move v0, v4

    goto :goto_207

    :cond_205
    const/4 v0, -0x1

    const/4 v3, -0x1

    :goto_207
    const/4 v13, 0x0

    .line 86
    :goto_208
    iget-object v14, v7, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    if-eqz v14, :cond_2de

    .line 87
    iget v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->f:I

    if-nez v1, :cond_2de

    .line 88
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "input_method"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v6, :cond_2de

    .line 89
    invoke-virtual {v6, v7}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_25c

    .line 90
    iget-boolean v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->i:Z

    if-nez v1, :cond_230

    iget-boolean v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->h:Z

    if-eqz v1, :cond_22e

    goto :goto_230

    :cond_22e
    const/4 v1, 0x0

    goto :goto_234

    .line 91
    :cond_230
    :goto_230
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->e()Z

    move-result v1

    :goto_234
    if-nez v1, :cond_25c

    if-eqz v13, :cond_25c

    .line 92
    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v1, v1, Landroid/text/Spannable;

    if-eqz v1, :cond_24e

    .line 93
    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Spannable;

    .line 94
    invoke-static {v1}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v2

    .line 95
    invoke-static {v1}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    move-result v1

    move/from16 v18, v1

    move v5, v2

    goto :goto_251

    :cond_24e
    const/4 v5, -0x1

    const/16 v18, -0x1

    :goto_251
    move-object v1, v6

    move-object/from16 v2, p0

    move v4, v0

    move-object v8, v6

    move/from16 v6, v18

    .line 96
    invoke-virtual/range {v1 .. v6}, Landroid/view/inputmethod/InputMethodManager;->updateSelection(Landroid/view/View;IIII)V

    goto :goto_25d

    :cond_25c
    move-object v8, v6

    .line 97
    :goto_25d
    invoke-virtual {v8, v7}, Landroid/view/inputmethod/InputMethodManager;->isWatchingCursor(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2de

    if-eqz v13, :cond_2de

    .line 98
    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->b:Landroid/graphics/RectF;

    invoke-virtual {v13, v1, v9}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 99
    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->c:[F

    iget-object v2, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->c:[F

    const/4 v3, 0x0

    aput v3, v2, v9

    const/4 v2, 0x0

    aput v3, v1, v2

    .line 100
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    iget-object v2, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->c:[F

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 101
    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->b:Landroid/graphics/RectF;

    iget-object v2, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->c:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    iget-object v3, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->c:[F

    aget v3, v3, v9

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 102
    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->b:Landroid/graphics/RectF;

    sub-int v2, v11, v10

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 103
    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->a:Landroid/graphics/Rect;

    iget-object v2, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->b:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F
    :try_end_29a
    .catchall {:try_start_1ed .. :try_end_29a} :catchall_321

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    double-to-int v2, v2

    :try_start_2a2
    iget-object v3, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->b:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F
    :try_end_2a6
    .catchall {:try_start_2a2 .. :try_end_2a6} :catchall_321

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    const-wide/high16 v18, 0x3fe0000000000000L    # 0.5

    add-double v4, v4, v18

    double-to-int v3, v4

    :try_start_2af
    iget-object v4, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->b:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F
    :try_end_2b3
    .catchall {:try_start_2af .. :try_end_2b3} :catchall_321

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double v4, v4, v18

    double-to-int v4, v4

    :try_start_2ba
    iget-object v5, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->b:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F
    :try_end_2be
    .catchall {:try_start_2ba .. :try_end_2be} :catchall_321

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double v5, v5, v18

    double-to-int v5, v5

    :try_start_2c5
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;->set(IIII)V

    .line 104
    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->a:Landroid/graphics/Rect;

    iget v3, v1, Landroid/graphics/Rect;->left:I

    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->a:Landroid/graphics/Rect;

    iget v4, v1, Landroid/graphics/Rect;->top:I

    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->a:Landroid/graphics/Rect;

    iget v5, v1, Landroid/graphics/Rect;->right:I

    iget-object v1, v14, Ljoa/zipper/editor/text/TextView$InputMethodState;->a:Landroid/graphics/Rect;

    iget v6, v1, Landroid/graphics/Rect;->bottom:I

    move-object v1, v8

    move-object/from16 v2, p0

    invoke-virtual/range {v1 .. v6}, Landroid/view/inputmethod/InputMethodManager;->updateCursor(Landroid/view/View;IIII)V
    :try_end_2de
    .catchall {:try_start_2c5 .. :try_end_2de} :catchall_321

    .line 105
    :cond_2de
    :try_start_2de
    invoke-virtual {v12, v0}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 106
    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->b0:Landroid/graphics/Paint;

    sub-int v2, v11, v10

    iget-object v14, v7, Ljoa/zipper/editor/text/TextView;->S0:Landroid/graphics/Paint;

    iget v3, v7, Ljoa/zipper/editor/text/TextView;->c1:I

    iget-object v4, v7, Ljoa/zipper/editor/text/TextView;->d1:Landroid/graphics/Paint;

    iget-boolean v5, v7, Ljoa/zipper/editor/text/TextView;->f1:Z

    if-eqz v5, :cond_2f5

    iget-object v5, v7, Ljoa/zipper/editor/text/TextView;->e1:Landroid/graphics/Paint;

    move-object/from16 v17, v5

    goto :goto_2f7

    :cond_2f5
    const/16 v17, 0x0

    :goto_2f7
    iget-object v5, v7, Ljoa/zipper/editor/text/TextView;->j1:[Landroid/graphics/Path;
    :try_end_2f9
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2de .. :try_end_2f9} :catch_30c
    .catchall {:try_start_2de .. :try_end_2f9} :catchall_321

    move-object v8, v12

    move-object/from16 v9, p1

    move-object v10, v13

    move-object v11, v1

    move v12, v2

    move v13, v0

    move-object v1, v15

    move v15, v3

    move-object/from16 v16, v4

    move-object/from16 v18, v5

    :try_start_306
    invoke-virtual/range {v8 .. v18}, Ljoa/zipper/editor/text/Layout;->draw(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;IILandroid/graphics/Paint;ILandroid/graphics/Paint;Landroid/graphics/Paint;[Landroid/graphics/Path;)V
    :try_end_309
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_306 .. :try_end_309} :catch_30a
    .catchall {:try_start_306 .. :try_end_309} :catchall_321

    goto :goto_311

    :catch_30a
    move-exception v0

    goto :goto_30e

    :catch_30c
    move-exception v0

    move-object v1, v15

    .line 107
    :goto_30e
    :try_start_30e
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 108
    :goto_311
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 109
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->g()V

    .line 110
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    if-eqz v0, :cond_320

    .line 111
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/FastScroller;->draw(Landroid/graphics/Canvas;)V
    :try_end_320
    .catchall {:try_start_30e .. :try_end_320} :catchall_321

    :cond_320
    return-void

    :catchall_321
    move-exception v0

    .line 112
    throw v0
.end method

.method public onEditorAction(I)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-eqz v0, :cond_44

    .line 2
    iget-object v0, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->f:Ljoa/zipper/editor/text/TextView$OnEditorActionListener;

    if-eqz v0, :cond_10

    const/4 v1, 0x0

    .line 3
    invoke-interface {v0, p0, p1, v1}, Ljoa/zipper/editor/text/TextView$OnEditorActionListener;->onEditorAction(Ljoa/zipper/editor/text/TextView;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_10

    return-void

    :cond_10
    const/4 v0, 0x5

    if-ne p1, v0, :cond_2b

    const/16 p1, 0x82

    .line 4
    invoke-virtual {p0, p1}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 5
    invoke-virtual {v0, p1}, Landroid/view/View;->requestFocus(I)Z

    move-result p1

    if-eqz p1, :cond_22

    goto :goto_2a

    .line 6
    :cond_22
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "focus search returned a view that wasn\'t able to take focus!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2a
    :goto_2a
    return-void

    :cond_2b
    const/4 v0, 0x6

    if-ne p1, v0, :cond_44

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_44

    .line 8
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_44
    return-void
.end method

.method public onEndBatchEdit()V
    .registers 1

    return-void
.end method

.method public onFinishTemporaryDetach()V
    .registers 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->j:Z

    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 11

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->j:Z

    if-eqz v0, :cond_8

    .line 2
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    return-void

    .line 3
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljoa/zipper/editor/text/TextView;->f0:J

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->a()V

    if-eqz p1, :cond_9a

    .line 5
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 6
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    .line 7
    iget-boolean v2, p0, Ljoa/zipper/editor/text/TextView;->o0:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2d

    if-nez v0, :cond_2d

    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    .line 8
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ne v1, v2, :cond_2d

    const/4 v2, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v2, 0x0

    .line 9
    :goto_2e
    iget-boolean v5, p0, Ljoa/zipper/editor/text/TextView;->i:Z

    if-eqz v5, :cond_3c

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->hasSelection()Z

    move-result v5

    if-eqz v5, :cond_3c

    if-nez v2, :cond_3c

    const/4 v2, 0x1

    goto :goto_3d

    :cond_3c
    const/4 v2, 0x0

    :goto_3d
    iput-boolean v2, p0, Ljoa/zipper/editor/text/TextView;->J:Z

    .line 10
    iget-boolean v2, p0, Ljoa/zipper/editor/text/TextView;->i:Z

    if-eqz v2, :cond_47

    if-ltz v0, :cond_47

    if-gez v1, :cond_80

    .line 11
    :cond_47
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->getLastTapPosition()I

    move-result v2

    if-ltz v2, :cond_54

    .line 12
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v5, Landroid/text/Spannable;

    invoke-static {v5, v2}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 13
    :cond_54
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v2, :cond_5f

    .line 14
    iget-object v5, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v5, Landroid/text/Spannable;

    invoke-interface {v2, p0, v5, p2}, Ljoa/zipper/editor/text/MovementMethod;->onTakeFocus(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;I)V

    .line 15
    :cond_5f
    iget-boolean v2, p0, Ljoa/zipper/editor/text/TextView;->z:Z

    if-eqz v2, :cond_6e

    if-ltz v0, :cond_6e

    if-ltz v1, :cond_6e

    .line 16
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v2, Landroid/text/Spannable;

    invoke-static {v2, v0, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 17
    :cond_6e
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->o0:Z

    if-eqz v0, :cond_7e

    .line 18
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    move-object v1, v0

    check-cast v1, Landroid/text/Spannable;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {v1, v4, v0}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 19
    :cond_7e
    iput-boolean v3, p0, Ljoa/zipper/editor/text/TextView;->A:Z

    .line 20
    :cond_80
    iput-boolean v4, p0, Ljoa/zipper/editor/text/TextView;->i:Z

    .line 21
    iput-boolean v4, p0, Ljoa/zipper/editor/text/TextView;->z:Z

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Spannable;

    if-eqz v1, :cond_8f

    .line 23
    check-cast v0, Landroid/text/Spannable;

    .line 24
    invoke-static {v0}, Ljoa/zipper/editor/s/a;->c(Landroid/text/Spannable;)V

    .line 25
    :cond_8f
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->C()V

    .line 26
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    if-eqz v0, :cond_b3

    .line 27
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->H()V

    goto :goto_b3

    .line 28
    :cond_9a
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    if-eqz v0, :cond_a1

    .line 29
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->v()V

    .line 30
    :cond_a1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->onEndBatchEdit()V

    .line 31
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->w()V

    .line 32
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    .line 33
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v0, :cond_b3

    .line 34
    check-cast v0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->resetTouchOffsets()V

    .line 35
    :cond_b3
    :goto_b3
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    if-eqz v1, :cond_c0

    .line 36
    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    move-object v2, p0

    move v4, p1

    move v5, p2

    move-object v6, p3

    invoke-interface/range {v1 .. v6}, Landroid/text/method/TransformationMethod;->onFocusChanged(Landroid/view/View;Ljava/lang/CharSequence;ZILandroid/graphics/Rect;)V

    .line 37
    :cond_c0
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    const/4 v1, 0x1

    if-eqz v0, :cond_17

    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v3, v2, Landroid/text/Spannable;

    if-eqz v3, :cond_17

    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v3, :cond_17

    .line 2
    :try_start_f
    check-cast v2, Landroid/text/Spannable;

    invoke-interface {v0, p0, v2, p1}, Ljoa/zipper/editor/text/MovementMethod;->onGenericMotionEvent(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_15
    .catch Ljava/lang/AbstractMethodError; {:try_start_f .. :try_end_15} :catch_17

    if-eqz p1, :cond_17

    :catch_17
    :cond_17
    return v1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/text/TextView;->a(ILandroid/view/KeyEvent;Landroid/view/KeyEvent;)I

    move-result v0

    if-nez v0, :cond_c

    .line 2
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_c
    const/4 p1, 0x1

    return p1
.end method

.method public onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .registers 9

    const/4 v0, 0x0

    .line 1
    invoke-static {p3, v0}, Landroid/view/KeyEvent;->changeAction(Landroid/view/KeyEvent;I)Landroid/view/KeyEvent;

    move-result-object v0

    .line 2
    invoke-direct {p0, p1, v0, p3}, Ljoa/zipper/editor/text/TextView;->a(ILandroid/view/KeyEvent;Landroid/view/KeyEvent;)I

    move-result v1

    if-nez v1, :cond_10

    .line 3
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onKeyMultiple(IILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_10
    const/4 v2, 0x1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_15

    return v2

    :cond_15
    add-int/2addr p2, v3

    .line 4
    invoke-static {p3, v2}, Landroid/view/KeyEvent;->changeAction(Landroid/view/KeyEvent;I)Landroid/view/KeyEvent;

    move-result-object p3

    if-ne v1, v2, :cond_48

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v4, Landroid/text/Editable;

    invoke-interface {v1, p0, v4, p1, p3}, Landroid/text/method/KeyListener;->onKeyUp(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    :goto_25
    add-int/2addr p2, v3

    if-lez p2, :cond_3b

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v4, Landroid/text/Editable;

    invoke-interface {v1, p0, v4, p1, v0}, Landroid/text/method/KeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v4, Landroid/text/Editable;

    invoke-interface {v1, p0, v4, p1, p3}, Landroid/text/method/KeyListener;->onKeyUp(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    goto :goto_25

    .line 8
    :cond_3b
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    if-eqz p1, :cond_6a

    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->v:Z

    if-nez p1, :cond_6a

    const/4 p1, 0x0

    .line 9
    invoke-virtual {p0, p1, p1}, Ljoa/zipper/editor/text/TextView;->setError(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V

    goto :goto_6a

    :cond_48
    const/4 v4, 0x2

    if-ne v1, v4, :cond_6a

    .line 10
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v4, Landroid/text/Spannable;

    invoke-interface {v1, p0, v4, p1, p3}, Ljoa/zipper/editor/text/MovementMethod;->onKeyUp(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z

    :goto_54
    add-int/2addr p2, v3

    if-lez p2, :cond_6a

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v4, Landroid/text/Spannable;

    invoke-interface {v1, p0, v4, p1, v0}, Ljoa/zipper/editor/text/MovementMethod;->onKeyDown(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v4, Landroid/text/Spannable;

    invoke-interface {v1, p0, v4, p1, p3}, Ljoa/zipper/editor/text/MovementMethod;->onKeyUp(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z

    goto :goto_54

    :cond_6a
    :goto_6a
    return v2
.end method

.method public onKeyShortcut(ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 1
    sget-object v0, Ljoa/zipper/editor/q/g;->b:Ljoa/zipper/editor/q/g;

    invoke-virtual {v0}, Ljoa/zipper/editor/q/g;->a()Z

    move-result v0

    if-eqz v0, :cond_da

    const/16 v0, 0x1000

    .line 2
    invoke-virtual {p2, v0}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result v0

    const v1, 0x7f0900fa

    if-eqz v0, :cond_c2

    const/16 v0, 0x1d

    if-eq p1, v0, :cond_b0

    const/16 v0, 0x1f

    if-eq p1, v0, :cond_a2

    const/16 v0, 0x28

    if-eq p1, v0, :cond_98

    const/16 v0, 0x2f

    if-eq p1, v0, :cond_8f

    const/16 v0, 0x32

    if-eq p1, v0, :cond_81

    const/16 v0, 0x22

    if-eq p1, v0, :cond_77

    const/16 v0, 0x23

    if-eq p1, v0, :cond_98

    const/16 v0, 0x2a

    if-eq p1, v0, :cond_6d

    const/16 v0, 0x2b

    if-eq p1, v0, :cond_63

    packed-switch p1, :pswitch_data_e0

    goto/16 :goto_da

    .line 3
    :pswitch_3c
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->q()Z

    move-result v0

    if-eqz v0, :cond_da

    const p1, 0x7f090174

    .line 4
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    .line 5
    :pswitch_4a
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->n()Z

    move-result v0

    if-eqz v0, :cond_da

    .line 6
    invoke-virtual {p0, v1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    .line 7
    :pswitch_55
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->l()Z

    move-result v0

    if-eqz v0, :cond_da

    const p1, 0x1020020

    .line 8
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    .line 9
    :cond_63
    move-object p1, p0

    check-cast p1, Ljoa/zipper/editor/text/EditText;

    const/16 p2, 0xd

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    move-result p1

    return p1

    .line 10
    :cond_6d
    move-object p1, p0

    check-cast p1, Ljoa/zipper/editor/text/EditText;

    const/16 p2, 0xe

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    move-result p1

    return p1

    .line 11
    :cond_77
    move-object p1, p0

    check-cast p1, Ljoa/zipper/editor/text/EditText;

    const/16 p2, 0xc

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    move-result p1

    return p1

    .line 12
    :cond_81
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->m()Z

    move-result v0

    if-eqz v0, :cond_da

    const p1, 0x1020022

    .line 13
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    .line 14
    :cond_8f
    move-object p1, p0

    check-cast p1, Ljoa/zipper/editor/text/EditText;

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    move-result p1

    return p1

    .line 15
    :cond_98
    move-object p1, p0

    check-cast p1, Ljoa/zipper/editor/text/EditText;

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    move-result p1

    return p1

    .line 16
    :cond_a2
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->k()Z

    move-result v0

    if-eqz v0, :cond_da

    const p1, 0x1020021

    .line 17
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    .line 18
    :cond_b0
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->p()Z

    move-result v0

    if-eqz v0, :cond_da

    .line 19
    new-instance p1, Ljoa/zipper/editor/text/TextView$3;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/text/TextView$3;-><init>(Ljoa/zipper/editor/text/TextView;)V

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, p1, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1

    :cond_c2
    const/16 v0, 0x1001

    .line 20
    invoke-virtual {p2, v0}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result v0

    if-eqz v0, :cond_da

    const/16 v0, 0x36

    if-eq p1, v0, :cond_cf

    goto :goto_da

    .line 21
    :cond_cf
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->n()Z

    move-result v0

    if-eqz v0, :cond_da

    .line 22
    invoke-virtual {p0, v1}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    move-result p1

    return p1

    .line 23
    :cond_da
    :goto_da
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyShortcut(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_e0
    .packed-switch 0x34
        :pswitch_55
        :pswitch_4a
        :pswitch_3c
    .end packed-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 9

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->u()V

    const/16 v0, 0x17

    const-string v1, "input_method"

    const/4 v2, 0x0

    if-eq p1, v0, :cond_91

    const/16 v0, 0x42

    const/4 v3, 0x1

    if-eq p1, v0, :cond_13

    goto :goto_37

    .line 3
    :cond_13
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-eqz v0, :cond_28

    iget-object v4, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->f:Ljoa/zipper/editor/text/TextView$OnEditorActionListener;

    if-eqz v4, :cond_28

    iget-boolean v5, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->g:Z

    if-eqz v5, :cond_28

    .line 4
    iput-boolean v2, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->g:Z

    .line 5
    invoke-interface {v4, p0, v2, p2}, Ljoa/zipper/editor/text/TextView$OnEditorActionListener;->onEditorAction(Ljoa/zipper/editor/text/TextView;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_28

    return v3

    .line 6
    :cond_28
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_5e

    .line 7
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->G()Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_5e

    .line 8
    :cond_37
    :goto_37
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    if-eqz v0, :cond_46

    .line 9
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Editable;

    invoke-interface {v0, p0, v1, p1, p2}, Landroid/text/method/KeyListener;->onKeyUp(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_46

    return v3

    .line 10
    :cond_46
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v0, :cond_59

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v1, :cond_59

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Spannable;

    invoke-interface {v0, p0, v1, p1, p2}, Ljoa/zipper/editor/text/MovementMethod;->onKeyUp(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_59

    return v3

    .line 12
    :cond_59
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_5e
    :goto_5e
    const/16 p1, 0x82

    .line 13
    invoke-virtual {p0, p1}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_75

    .line 14
    invoke-virtual {v0, p1}, Landroid/view/View;->requestFocus(I)Z

    move-result p1

    if-eqz p1, :cond_6d

    return v3

    .line 15
    :cond_6d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "focus search returned a view that wasn\'t able to take focus!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 16
    :cond_75
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getFlags()I

    move-result p1

    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_90

    .line 17
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_90

    .line 18
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    invoke-virtual {p1, p2, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_90
    return v2

    .line 19
    :cond_91
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz p1, :cond_c3

    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of p1, p1, Landroid/text/Editable;

    if-eqz p1, :cond_c3

    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_c3

    .line 20
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->onCheckIsTextEditor()Z

    move-result p1

    if-eqz p1, :cond_c3

    .line 21
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->n1:Z

    if-eqz p1, :cond_b6

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_c3

    .line 22
    :cond_b6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 23
    invoke-virtual {p1, p0, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_c3
    return v2
.end method

.method protected onMeasure(II)V
    .registers 20

    move-object/from16 v7, p0

    .line 1
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 2
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v8

    .line 3
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 4
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v9

    .line 5
    sget-object v2, Ljoa/zipper/editor/text/TextView;->t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    const/high16 v10, -0x80000000

    const/high16 v11, 0x40000000    # 2.0f

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-ne v0, v11, :cond_23

    move v11, v1

    move-object v3, v2

    move-object v4, v3

    const/4 v5, 0x0

    const/4 v12, -0x1

    goto/16 :goto_fc

    .line 6
    :cond_23
    iget-object v3, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v3, :cond_30

    iget-object v4, v7, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-nez v4, :cond_30

    .line 7
    invoke-static {v3}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/Layout;)I

    move-result v3

    goto :goto_31

    :cond_30
    const/4 v3, -0x1

    :goto_31
    if-gez v3, :cond_43

    .line 8
    iget-object v4, v7, Ljoa/zipper/editor/text/TextView;->M:Ljava/lang/CharSequence;

    iget-object v5, v7, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget-object v6, v7, Ljoa/zipper/editor/text/TextView;->K0:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    invoke-static {v4, v5, v6}, Ljoa/zipper/editor/text/BoringLayout;->isBoring(Ljava/lang/CharSequence;Landroid/text/TextPaint;Ljoa/zipper/editor/text/BoringLayout$Metrics;)Ljoa/zipper/editor/text/BoringLayout$Metrics;

    move-result-object v4

    if-eqz v4, :cond_41

    .line 9
    iput-object v4, v7, Ljoa/zipper/editor/text/TextView;->K0:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    :cond_41
    const/4 v5, 0x0

    goto :goto_45

    :cond_43
    move-object v4, v2

    const/4 v5, 0x1

    :goto_45
    if-eqz v4, :cond_4f

    .line 10
    sget-object v6, Ljoa/zipper/editor/text/TextView;->t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    if-ne v4, v6, :cond_4c

    goto :goto_4f

    .line 11
    :cond_4c
    iget v6, v4, Ljoa/zipper/editor/text/BoringLayout$Metrics;->a:I

    goto :goto_5f

    :cond_4f
    :goto_4f
    if-gez v3, :cond_5e

    .line 12
    iget-object v3, v7, Ljoa/zipper/editor/text/TextView;->M:Ljava/lang/CharSequence;

    iget-object v6, v7, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-static {v3, v6}, Ljoa/zipper/editor/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result v3

    invoke-static {v3}, Landroid/util/FloatMath;->ceil(F)F

    move-result v3

    float-to-int v3, v3

    :cond_5e
    move v6, v3

    .line 13
    :goto_5f
    iget-object v15, v7, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v15, :cond_6f

    .line 14
    iget v12, v15, Ljoa/zipper/editor/text/TextView$Drawables;->j:I

    invoke-static {v6, v12}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 15
    iget v12, v15, Ljoa/zipper/editor/text/TextView$Drawables;->k:I

    invoke-static {v6, v12}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 16
    :cond_6f
    iget-object v12, v7, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    if-eqz v12, :cond_ae

    .line 17
    iget-object v12, v7, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-eqz v12, :cond_80

    iget-object v15, v7, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-nez v15, :cond_80

    .line 18
    invoke-static {v12}, Ljoa/zipper/editor/text/TextView;->a(Ljoa/zipper/editor/text/Layout;)I

    move-result v12

    goto :goto_81

    :cond_80
    const/4 v12, -0x1

    :goto_81
    if-gez v12, :cond_91

    .line 19
    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v15, v7, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget-object v11, v7, Ljoa/zipper/editor/text/TextView;->L0:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    invoke-static {v2, v15, v11}, Ljoa/zipper/editor/text/BoringLayout;->isBoring(Ljava/lang/CharSequence;Landroid/text/TextPaint;Ljoa/zipper/editor/text/BoringLayout$Metrics;)Ljoa/zipper/editor/text/BoringLayout$Metrics;

    move-result-object v2

    if-eqz v2, :cond_91

    .line 20
    iput-object v2, v7, Ljoa/zipper/editor/text/TextView;->L0:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    :cond_91
    if-eqz v2, :cond_9b

    .line 21
    sget-object v11, Ljoa/zipper/editor/text/TextView;->t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    if-ne v2, v11, :cond_98

    goto :goto_9b

    .line 22
    :cond_98
    iget v11, v2, Ljoa/zipper/editor/text/BoringLayout$Metrics;->a:I

    goto :goto_ab

    :cond_9b
    :goto_9b
    if-gez v12, :cond_aa

    .line 23
    iget-object v11, v7, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    iget-object v12, v7, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    .line 24
    invoke-static {v11, v12}, Ljoa/zipper/editor/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result v11

    .line 25
    invoke-static {v11}, Landroid/util/FloatMath;->ceil(F)F

    move-result v11

    float-to-int v12, v11

    :cond_aa
    move v11, v12

    :goto_ab
    if-le v11, v6, :cond_ae

    move v6, v11

    .line 26
    :cond_ae
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v11

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v12

    add-int/2addr v11, v12

    add-int/2addr v6, v11

    .line 27
    iget v11, v7, Ljoa/zipper/editor/text/TextView;->A0:I

    if-ne v11, v13, :cond_c9

    .line 28
    iget v11, v7, Ljoa/zipper/editor/text/TextView;->z0:I

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getLineHeight()I

    move-result v12

    mul-int v11, v11, v12

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_cf

    .line 29
    :cond_c9
    iget v11, v7, Ljoa/zipper/editor/text/TextView;->z0:I

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 30
    :goto_cf
    iget v11, v7, Ljoa/zipper/editor/text/TextView;->C0:I

    if-ne v11, v13, :cond_e0

    .line 31
    iget v11, v7, Ljoa/zipper/editor/text/TextView;->B0:I

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getLineHeight()I

    move-result v12

    mul-int v11, v11, v12

    invoke-static {v6, v11}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_e6

    .line 32
    :cond_e0
    iget v11, v7, Ljoa/zipper/editor/text/TextView;->B0:I

    invoke-static {v6, v11}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 33
    :goto_e6
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getSuggestedMinimumWidth()I

    move-result v11

    invoke-static {v6, v11}, Ljava/lang/Math;->max(II)I

    move-result v6

    if-ne v0, v10, :cond_f8

    .line 34
    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    move v11, v1

    move v12, v3

    move-object v3, v4

    goto :goto_fb

    :cond_f8
    move v12, v3

    move-object v3, v4

    move v11, v6

    :goto_fb
    move-object v4, v2

    .line 35
    :goto_fc
    iget-boolean v0, v7, Ljoa/zipper/editor/text/TextView;->b1:Z

    if-eqz v0, :cond_10c

    .line 36
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->d1:Landroid/graphics/Paint;

    const-string v1, "888888|"

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    iput v0, v7, Ljoa/zipper/editor/text/TextView;->c1:I

    goto :goto_10e

    .line 37
    :cond_10c
    iput v14, v7, Ljoa/zipper/editor/text/TextView;->c1:I

    .line 38
    :goto_10e
    iget v0, v7, Ljoa/zipper/editor/text/TextView;->c1:I

    invoke-static {v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->setLineNumberWidth(I)V

    .line 39
    iget v0, v7, Ljoa/zipper/editor/text/TextView;->c1:I

    invoke-static {v0}, Ljoa/zipper/editor/text/Touch;->setLineNumberWidth(I)V

    .line 40
    iget v0, v7, Ljoa/zipper/editor/text/TextView;->c1:I

    .line 41
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v1

    sub-int v1, v11, v1

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    sub-int/2addr v1, v0

    .line 42
    iget v2, v7, Ljoa/zipper/editor/text/TextView;->W0:I

    if-lez v2, :cond_13a

    new-array v1, v13, [F

    .line 43
    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget-object v6, v7, Ljoa/zipper/editor/text/TextView;->X0:Ljava/lang/String;

    invoke-virtual {v2, v6, v1}, Landroid/text/TextPaint;->getTextWidths(Ljava/lang/String;[F)I

    .line 44
    iget v2, v7, Ljoa/zipper/editor/text/TextView;->W0:I

    aget v1, v1, v14

    float-to-int v1, v1

    mul-int v1, v1, v2

    :cond_13a
    move v15, v1

    .line 45
    iget v1, v7, Ljoa/zipper/editor/text/TextView;->Y0:I

    if-lez v1, :cond_152

    new-array v1, v13, [F

    .line 46
    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    iget-object v6, v7, Ljoa/zipper/editor/text/TextView;->Z0:Ljava/lang/String;

    invoke-virtual {v2, v6, v1}, Landroid/text/TextPaint;->getTextWidths(Ljava/lang/String;[F)I

    .line 47
    iget v2, v7, Ljoa/zipper/editor/text/TextView;->Y0:I

    aget v1, v1, v14

    float-to-int v1, v1

    mul-int v2, v2, v1

    invoke-static {v2}, Ljoa/zipper/editor/text/Layout;->setTabSize(I)V

    .line 48
    :cond_152
    iget-boolean v1, v7, Ljoa/zipper/editor/text/TextView;->q0:Z

    if-eqz v1, :cond_159

    const/high16 v1, 0x10000

    goto :goto_15a

    :cond_159
    move v1, v15

    .line 49
    :goto_15a
    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-nez v2, :cond_160

    move v2, v15

    goto :goto_164

    :cond_160
    invoke-virtual {v2}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v2

    .line 50
    :goto_164
    iget-object v6, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez v6, :cond_17f

    .line 51
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v2

    sub-int v2, v11, v2

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v5

    sub-int/2addr v2, v5

    sub-int v5, v2, v0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move v2, v15

    .line 52
    invoke-virtual/range {v0 .. v6}, Ljoa/zipper/editor/text/TextView;->a(IILjoa/zipper/editor/text/BoringLayout$Metrics;Ljoa/zipper/editor/text/BoringLayout$Metrics;IZ)V

    :cond_17c
    :goto_17c
    const/high16 v0, 0x40000000    # 2.0f

    goto :goto_1d3

    .line 53
    :cond_17f
    invoke-virtual {v6}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v6

    if-ne v6, v1, :cond_19c

    if-ne v2, v15, :cond_19c

    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    .line 54
    invoke-virtual {v2}, Ljoa/zipper/editor/text/Layout;->getEllipsizedWidth()I

    move-result v2

    .line 55
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v6

    sub-int v6, v11, v6

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v16

    sub-int v6, v6, v16

    sub-int/2addr v6, v0

    if-eq v2, v6, :cond_17c

    .line 56
    :cond_19c
    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    if-nez v2, :cond_1be

    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    if-nez v2, :cond_1be

    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    .line 57
    invoke-virtual {v2}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v2

    if-le v1, v2, :cond_1be

    iget-object v2, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    instance-of v2, v2, Ljoa/zipper/editor/text/BoringLayout;

    if-nez v2, :cond_1b8

    if-eqz v5, :cond_1be

    if-ltz v12, :cond_1be

    if-gt v12, v1, :cond_1be

    .line 58
    :cond_1b8
    iget-object v0, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->increaseWidthTo(I)V

    goto :goto_17c

    .line 59
    :cond_1be
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v2

    sub-int v2, v11, v2

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v5

    sub-int/2addr v2, v5

    sub-int v5, v2, v0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move v2, v15

    .line 60
    invoke-virtual/range {v0 .. v6}, Ljoa/zipper/editor/text/TextView;->a(IILjoa/zipper/editor/text/BoringLayout$Metrics;Ljoa/zipper/editor/text/BoringLayout$Metrics;IZ)V

    goto :goto_17c

    :goto_1d3
    if-ne v8, v0, :cond_1d9

    const/4 v0, -0x1

    .line 61
    iput v0, v7, Ljoa/zipper/editor/text/TextView;->E0:I

    goto :goto_1e7

    .line 62
    :cond_1d9
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getDesiredHeight()I

    move-result v0

    .line 63
    iput v0, v7, Ljoa/zipper/editor/text/TextView;->E0:I

    if-ne v8, v10, :cond_1e6

    .line 64
    invoke-static {v0, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    goto :goto_1e7

    :cond_1e6
    move v9, v0

    .line 65
    :goto_1e7
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingTop()I

    move-result v0

    sub-int v0, v9, v0

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 66
    iget v1, v7, Ljoa/zipper/editor/text/TextView;->w0:I

    if-ne v1, v13, :cond_20a

    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/Layout;->getLineCount()I

    move-result v1

    iget v2, v7, Ljoa/zipper/editor/text/TextView;->v0:I

    if-le v1, v2, :cond_20a

    .line 67
    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/Layout;->getLineTop(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 68
    :cond_20a
    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-nez v1, :cond_223

    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    .line 69
    invoke-virtual {v1}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v1

    if-gt v1, v15, :cond_223

    iget-object v1, v7, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    .line 70
    invoke-virtual {v1}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result v1

    if-le v1, v0, :cond_21f

    goto :goto_223

    .line 71
    :cond_21f
    invoke-virtual {v7, v14, v14}, Landroid/view/View;->scrollTo(II)V

    goto :goto_226

    .line 72
    :cond_223
    :goto_223
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/text/TextView;->F()V

    .line 73
    :goto_226
    invoke-virtual {v7, v11, v9}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public onPreDraw()Z
    .registers 6

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->r:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    return v1

    .line 2
    :cond_6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-nez v0, :cond_d

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->i()V

    :cond_d
    const/4 v0, 0x0

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v2, :cond_15

    .line 5
    move-object v0, v2

    check-cast v0, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;

    .line 6
    :cond_15
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    const/4 v3, 0x0

    if-eqz v2, :cond_47

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    if-eqz v0, :cond_2a

    .line 8
    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView$SelectionModifierCursorController;->isSelectionStartDragged()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v2

    :cond_2a
    if-gez v2, :cond_3a

    .line 10
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v0, v0, 0x70

    const/16 v4, 0x50

    if-ne v0, v4, :cond_3a

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    :cond_3a
    if-ltz v2, :cond_45

    .line 12
    :try_start_3c
    invoke-virtual {p0, v2}, Ljoa/zipper/editor/text/TextView;->bringPointIntoView(I)Z

    move-result v0
    :try_end_40
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3c .. :try_end_40} :catch_41

    goto :goto_4b

    :catch_41
    move-exception v0

    .line 13
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_45
    const/4 v0, 0x0

    goto :goto_4b

    .line 14
    :cond_47
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->j()Z

    move-result v0

    .line 15
    :goto_4b
    iget-boolean v2, p0, Ljoa/zipper/editor/text/TextView;->J:Z

    if-eqz v2, :cond_54

    .line 16
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->startTextSelectionMode()V

    .line 17
    iput-boolean v3, p0, Ljoa/zipper/editor/text/TextView;->J:Z

    :cond_54
    const/4 v2, 0x2

    .line 18
    iput v2, p0, Ljoa/zipper/editor/text/TextView;->r:I

    xor-int/2addr v0, v1

    return v0
.end method

.method public onPrivateIMECommand(Ljava/lang/String;Landroid/os/Bundle;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 3

    .line 1
    instance-of v0, p1, Ljoa/zipper/editor/text/TextView$SavedState;

    if-nez v0, :cond_7

    .line 2
    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    :cond_7
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
.end method

.method protected onScrollChanged(IIII)V
    .registers 5

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onScrollChanged(IIII)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    if-eqz p1, :cond_21

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->computeHorizontalScrollOffset()I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->computeVerticalScrollOffset()I

    move-result p4

    invoke-virtual {p1, p3, p4}, Ljoa/zipper/editor/text/FastScroller;->updateScrollPosition(II)V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getVisibleHeight()I

    move-result p3

    iget-object p4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {p4}, Ljoa/zipper/editor/text/Layout;->getHeight()I

    move-result p4

    invoke-virtual {p1, p0, p2, p3, p4}, Ljoa/zipper/editor/text/FastScroller;->a(Ljoa/zipper/editor/text/TextView;III)V

    :cond_21
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    if-eqz v0, :cond_7

    .line 2
    invoke-virtual {v0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/FastScroller;->a(IIII)V

    :cond_7
    return-void
.end method

.method public onStartTemporaryDetach()V
    .registers 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->j:Z

    return-void
.end method

.method public onTextContextMenuItem(I)Z
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    .line 5
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 6
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_27

    :cond_26
    const/4 v3, 0x0

    :goto_27
    const v1, 0x7f0e012f

    const v4, 0x18c00

    const/4 v5, 0x1

    packed-switch p1, :pswitch_data_1b8

    packed-switch p1, :pswitch_data_1c8

    sparse-switch p1, :sswitch_data_1d0

    return v2

    .line 7
    :sswitch_38
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p0, p1}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->Q0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->pop()Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    move-result-object p1

    if-eqz p1, :cond_6e

    .line 9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Editable;

    .line 10
    iput-boolean v5, p0, Ljoa/zipper/editor/text/TextView;->a1:Z

    .line 11
    iget v1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    iget-object v2, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v3, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v0, v1, v2, v3}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 12
    iget v1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    iget-object v2, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/UndoBuffer;->push(Ljoa/zipper/editor/text/UndoBuffer$TextChange;)V

    :cond_6e
    return v5

    .line 14
    :sswitch_6f
    invoke-virtual {p0, v5}, Ljoa/zipper/editor/text/TextView;->showIme(Z)V

    return v5

    .line 15
    :sswitch_73
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p0, p1}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    .line 16
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->R0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->pop()Ljoa/zipper/editor/text/UndoBuffer$TextChange;

    move-result-object p1

    if-eqz p1, :cond_a9

    .line 17
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Editable;

    .line 18
    iput-boolean v5, p0, Ljoa/zipper/editor/text/TextView;->a1:Z

    .line 19
    iget v1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    iget-object v2, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->b:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v3, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v0, v1, v2, v3}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 20
    iget v1, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->a:I

    iget-object v2, p1, Ljoa/zipper/editor/text/UndoBuffer$TextChange;->c:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->Q0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/UndoBuffer;->push(Ljoa/zipper/editor/text/UndoBuffer$TextChange;)V

    :cond_a9
    return v5

    .line 22
    :sswitch_aa
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v0

    invoke-static {p1, v0}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return v5

    .line 23
    :pswitch_b6
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p0, p1}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    .line 24
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    .line 25
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->o0:Z

    if-eqz p1, :cond_c9

    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->A:Z

    if-eqz p1, :cond_c9

    const/4 v2, 0x1

    .line 26
    :cond_c9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->b()Z

    move-result p1

    if-eqz p1, :cond_db

    if-nez v2, :cond_db

    .line 27
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getInsertionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object p1

    invoke-interface {p1}, Ljoa/zipper/editor/text/TextView$CursorController;->show()V

    .line 28
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->x()V

    :cond_db
    return v5

    .line 29
    :pswitch_dc
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->m1:Z

    if-eqz p1, :cond_e8

    .line 30
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p0, p1}, Ljoa/zipper/editor/s/a;->a(Landroid/view/View;Landroid/text/Spannable;)V

    goto :goto_ff

    .line 31
    :cond_e8
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p1}, Ljoa/zipper/editor/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p1

    .line 32
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0, p1}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->selectWord(Landroid/text/Spannable;I)V

    .line 33
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->startTextSelectionMode()V

    const-wide/16 v0, 0x64

    .line 34
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->postInvalidateDelayed(J)V

    :goto_ff
    return v5

    .line 35
    :pswitch_100
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_111

    .line 36
    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodManager;->showInputMethodPicker()V

    :cond_111
    return v5

    .line 37
    :pswitch_112
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spanned;

    const-class v1, Ljoa/zipper/editor/text/style/URLSpan;

    invoke-interface {p1, v3, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljoa/zipper/editor/text/style/URLSpan;

    .line 38
    array-length v0, p1

    if-ne v0, v5, :cond_12c

    .line 39
    aget-object p1, p1, v2

    invoke-virtual {p1}, Ljoa/zipper/editor/text/style/URLSpan;->getURL()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->setText(Ljava/lang/CharSequence;Landroid/content/Context;)V

    :cond_12c
    return v5

    .line 40
    :pswitch_12d
    iget-object p1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {p1}, Ljoa/zipper/editor/text/util/ClipboardInterface;->getText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_14c

    .line 41
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_14c

    .line 42
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Editable;

    invoke-interface {v1, v3, v0, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 43
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    .line 44
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p0, p1}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    :cond_14c
    return v5

    :pswitch_14d
    sub-int p1, v0, v3

    if-le p1, v4, :cond_15d

    .line 45
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_172

    .line 46
    :cond_15d
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->M:Ljava/lang/CharSequence;

    invoke-interface {p1, v3, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->setText(Ljava/lang/CharSequence;Landroid/content/Context;)V

    .line 47
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    .line 48
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p0, p1}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    :goto_172
    return v5

    :pswitch_173
    sub-int p1, v0, v3

    if-le p1, v4, :cond_183

    .line 49
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_19f

    .line 50
    :cond_183
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->M:Ljava/lang/CharSequence;

    invoke-interface {p1, v3, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {p1, v1}, Ljoa/zipper/editor/text/util/ClipboardInterface;->setText(Ljava/lang/CharSequence;Landroid/content/Context;)V

    .line 51
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Editable;

    invoke-interface {p1, v3, v0}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 52
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    .line 53
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast p1, Landroid/text/Spannable;

    invoke-static {p0, p1}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    :goto_19f
    return v5

    .line 54
    :pswitch_1a0
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    move-object v0, p1

    check-cast v0, Landroid/text/Spannable;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-static {v0, v2, p1}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 55
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->startTextSelectionMode()V

    .line 56
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object p1

    invoke-interface {p1}, Ljoa/zipper/editor/text/TextView$CursorController;->show()V

    return v5

    nop

    :pswitch_data_1b8
    .packed-switch 0x102001f
        :pswitch_1a0
        :pswitch_173
        :pswitch_14d
        :pswitch_12d
        :pswitch_112
        :pswitch_100
    .end packed-switch

    :pswitch_data_1c8
    .packed-switch 0x1020028
        :pswitch_dc
        :pswitch_b6
    .end packed-switch

    :sswitch_data_1d0
    .sparse-switch
        0x7f090038 -> :sswitch_aa
        0x7f0900fa -> :sswitch_73
        0x7f09012d -> :sswitch_6f
        0x7f090174 -> :sswitch_38
    .end sparse-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    .line 3
    :try_start_b
    invoke-virtual {v1, p1}, Ljoa/zipper/editor/text/FastScroller;->a(Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v3, Landroid/text/Spannable;

    invoke-interface {v1, p0, v3}, Ljoa/zipper/editor/text/MovementMethod;->cancelFling(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)V

    return v2

    .line 5
    :cond_1b
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    invoke-virtual {v1, p1}, Ljoa/zipper/editor/text/FastScroller;->b(Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    iget-object v3, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v3, Landroid/text/Spannable;

    invoke-interface {v1, p0, v3}, Ljoa/zipper/editor/text/MovementMethod;->cancelFling(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_2c} :catch_2d

    return v2

    :catch_2d
    move-exception v1

    .line 7
    invoke-static {v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 8
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->b()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getInsertionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object v1

    invoke-interface {v1, p1}, Ljoa/zipper/editor/text/TextView$CursorController;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 10
    :cond_3e
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->c()Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 11
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object v1

    invoke-interface {v1, p1}, Ljoa/zipper/editor/text/TextView$CursorController;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_4b} :catch_ef

    :cond_4b
    const/4 v1, 0x0

    if-nez v0, :cond_52

    .line 12
    iput-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->A:Z

    .line 13
    iput-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->l:Z

    .line 14
    :cond_52
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    .line 15
    iget-boolean v4, p0, Ljoa/zipper/editor/text/TextView;->k:Z

    if-eqz v4, :cond_5f

    if-ne v0, v2, :cond_5f

    .line 16
    iput-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->k:Z

    return v3

    .line 17
    :cond_5f
    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v4, :cond_ee

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v4, v4, Landroid/text/Spannable;

    if-eqz v4, :cond_ee

    iget-object v4, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v4, :cond_ee

    .line 18
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v4

    .line 19
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v5

    .line 20
    iget v6, p0, Landroid/view/View;->mScrollX:I

    .line 21
    iget v7, p0, Landroid/view/View;->mScrollY:I

    .line 22
    iget-object v8, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v8, :cond_8b

    .line 23
    :try_start_7d
    iget-object v9, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v9, Landroid/text/Spannable;

    invoke-interface {v8, p0, v9, p1}, Ljoa/zipper/editor/text/MovementMethod;->onTouchEvent(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_85
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_7d .. :try_end_85} :catch_87

    or-int/2addr p1, v1

    goto :goto_8c

    :catch_87
    move-exception p1

    .line 24
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_8b
    const/4 p1, 0x0

    .line 25
    :goto_8c
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->A()Z

    move-result v8

    if-eqz v8, :cond_dc

    .line 26
    iget v8, p0, Landroid/view/View;->mScrollX:I

    if-ne v8, v6, :cond_9a

    iget v6, p0, Landroid/view/View;->mScrollY:I

    if-eq v6, v7, :cond_ac

    .line 27
    :cond_9a
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->w()V

    .line 28
    iget-object v6, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    if-eqz v6, :cond_ac

    .line 29
    invoke-interface {v6}, Ljoa/zipper/editor/text/TextView$CursorController;->isShowing()Z

    move-result v6

    if-eqz v6, :cond_ac

    .line 30
    iget-object v6, p0, Ljoa/zipper/editor/text/TextView;->j0:Ljoa/zipper/editor/text/TextView$CursorController;

    invoke-interface {v6}, Ljoa/zipper/editor/text/TextView$CursorController;->updatePosition()V

    :cond_ac
    if-ne v0, v2, :cond_dc

    .line 31
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v6

    if-eqz v6, :cond_dc

    iget-boolean v6, p0, Ljoa/zipper/editor/text/TextView;->l:Z

    if-nez v6, :cond_dc

    .line 32
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "input_method"

    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/inputmethod/InputMethodManager;

    const/4 v7, 0x0

    .line 33
    iget-boolean v8, p0, Ljoa/zipper/editor/text/TextView;->n1:Z

    if-eqz v8, :cond_d6

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v8

    iget v8, v8, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_dc

    .line 34
    :cond_d6
    invoke-virtual {v6, p0, v1, v7}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;ILandroid/os/ResultReceiver;)Z

    move-result v1

    or-int/lit8 p1, p1, 0x0

    :cond_dc
    if-ne v0, v2, :cond_eb

    .line 35
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_eb

    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->l:Z

    if-nez v0, :cond_eb

    .line 36
    invoke-direct {p0, v4, v5}, Ljoa/zipper/editor/text/TextView;->c(II)V

    :cond_eb
    if-eqz p1, :cond_ee

    return v2

    :cond_ee
    return v3

    :catch_ef
    move-exception v0

    .line 37
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 38
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onTrackballEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz v0, :cond_18

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v2, v1, Landroid/text/Spannable;

    if-eqz v2, :cond_18

    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz v2, :cond_18

    .line 2
    check-cast v1, Landroid/text/Spannable;

    invoke-interface {v0, p0, v1, p1}, Ljoa/zipper/editor/text/MovementMethod;->onTrackballEvent(Ljoa/zipper/editor/text/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 p1, 0x1

    return p1

    .line 3
    :cond_18
    invoke-super {p0, p1}, Landroid/view/View;->onTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onWindowFocusChanged(Z)V
    .registers 4

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_1c

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    if-eqz p1, :cond_30

    .line 3
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView$Blink;->b()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljoa/zipper/editor/text/TextView;->f0:J

    .line 6
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->C()V

    goto :goto_30

    .line 7
    :cond_1c
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    if-eqz p1, :cond_23

    .line 8
    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView$Blink;->a()V

    .line 9
    :cond_23
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->onEndBatchEdit()V

    .line 10
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-eqz p1, :cond_2d

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p1, Ljoa/zipper/editor/text/TextView$InputContentType;->g:Z

    .line 12
    :cond_2d
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->u()V

    :cond_30
    :goto_30
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    if-eqz p1, :cond_8

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->u()V

    :cond_8
    return-void
.end method

.method public pasteText(Ljava/lang/String;)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    .line 5
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 6
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v2, v3

    :cond_26
    if-eqz p1, :cond_38

    .line 7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_38

    .line 8
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Editable;

    invoke-interface {v1, v2, v0, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 9
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->I()V

    :cond_38
    return-void
.end method

.method public performLongClick()Z
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/view/View;->performLongClick()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->k:Z

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public removeTextChangedListener(Landroid/text/TextWatcher;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    if-eqz v0, :cond_f

    .line 2
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_f

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->V:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_f
    return-void
.end method

.method public selectBlock()V
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Spannable;

    invoke-static {v1, v0}, Ljoa/zipper/editor/text/ArrowKeyMovementMethod;->selectBlock(Landroid/text/Spannable;I)V

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-eq v0, v1, :cond_1c

    .line 4
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object v0

    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->show()V

    :cond_1c
    return-void
.end method

.method public selectLine()V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    .line 3
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v1

    .line 4
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result v2

    .line 5
    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/Layout;->getLineEnd(I)I

    move-result v0

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    check-cast v1, Landroid/text/Spannable;

    invoke-static {v1, v2, v0}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 7
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-eq v0, v1, :cond_2c

    .line 8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object v0

    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->show()V

    :cond_2c
    return-void
.end method

.method public setAutoCapitalize(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->k1:Z

    return-void
.end method

.method public final setAutoLinkMask(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->r0:I

    return-void
.end method

.method public setCaretThick(F)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->b0:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setStrokeWidth(F)V

    return-void
.end method

.method public setChanged(Z)V
    .registers 2

    if-nez p1, :cond_c

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->Q0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->R0:Ljoa/zipper/editor/text/UndoBuffer;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/UndoBuffer;->removeAll()V

    :cond_c
    return-void
.end method

.method public setCompoundDrawablePadding(I)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-nez p1, :cond_9

    if-eqz v0, :cond_14

    .line 2
    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->n:I

    goto :goto_14

    :cond_9
    if-nez v0, :cond_12

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/TextView$Drawables;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$Drawables;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    .line 4
    :cond_12
    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->n:I

    .line 5
    :cond_14
    :goto_14
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .registers 9

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    const/4 v1, 0x0

    if-nez p1, :cond_e

    if-nez p2, :cond_e

    if-nez p3, :cond_e

    if-eqz p4, :cond_c

    goto :goto_e

    :cond_c
    const/4 v2, 0x0

    goto :goto_f

    :cond_e
    :goto_e
    const/4 v2, 0x1

    :goto_f
    const/4 v3, 0x0

    if-nez v2, :cond_52

    if-eqz v0, :cond_fd

    .line 2
    iget p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->n:I

    if-nez p1, :cond_1c

    .line 3
    iput-object v3, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    goto/16 :goto_fd

    .line 4
    :cond_1c
    iget-object p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_23

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 5
    :cond_23
    iput-object v3, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    .line 6
    iget-object p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_2c

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 7
    :cond_2c
    iput-object v3, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    .line 8
    iget-object p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_35

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 9
    :cond_35
    iput-object v3, v0, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    .line 10
    iget-object p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_3e

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 11
    :cond_3e
    iput-object v3, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    .line 12
    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->l:I

    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->h:I

    .line 13
    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->i:I

    .line 14
    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->j:I

    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->f:I

    .line 15
    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->k:I

    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->g:I

    goto/16 :goto_fd

    :cond_52
    if-nez v0, :cond_5b

    .line 16
    new-instance v0, Ljoa/zipper/editor/text/TextView$Drawables;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$Drawables;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    .line 17
    :cond_5b
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    if-eq v2, p1, :cond_64

    if-eqz v2, :cond_64

    .line 18
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 19
    :cond_64
    iput-object p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    .line 20
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    if-eq v2, p2, :cond_6f

    if-eqz v2, :cond_6f

    .line 21
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 22
    :cond_6f
    iput-object p2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    .line 23
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    if-eq v2, p3, :cond_7a

    if-eqz v2, :cond_7a

    .line 24
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 25
    :cond_7a
    iput-object p3, v0, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    .line 26
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    if-eq v2, p4, :cond_85

    if-eqz v2, :cond_85

    .line 27
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 28
    :cond_85
    iput-object p4, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    .line 29
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->a:Landroid/graphics/Rect;

    .line 30
    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v3

    if-eqz p1, :cond_a5

    .line 31
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 32
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/Drawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 33
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 34
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p1

    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->h:I

    .line 35
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->l:I

    goto :goto_a9

    .line 36
    :cond_a5
    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->l:I

    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->h:I

    :goto_a9
    if-eqz p3, :cond_c1

    .line 37
    invoke-virtual {p3, v3}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 38
    invoke-virtual {p3, v2}, Landroid/graphics/drawable/Drawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 39
    invoke-virtual {p3, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 40
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p1

    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->i:I

    .line 41
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    goto :goto_c5

    .line 42
    :cond_c1
    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->m:I

    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->i:I

    :goto_c5
    if-eqz p2, :cond_dd

    .line 43
    invoke-virtual {p2, v3}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 44
    invoke-virtual {p2, v2}, Landroid/graphics/drawable/Drawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 45
    invoke-virtual {p2, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 46
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->f:I

    .line 47
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p1

    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->j:I

    goto :goto_e1

    .line 48
    :cond_dd
    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->j:I

    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->f:I

    :goto_e1
    if-eqz p4, :cond_f9

    .line 49
    invoke-virtual {p4, v3}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 50
    invoke-virtual {p4, v2}, Landroid/graphics/drawable/Drawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 51
    invoke-virtual {p4, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 52
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->g:I

    .line 53
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p1

    iput p1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->k:I

    goto :goto_fd

    .line 54
    :cond_f9
    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->k:I

    iput v1, v0, Ljoa/zipper/editor/text/TextView$Drawables;->g:I

    .line 55
    :cond_fd
    :goto_fd
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 56
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(IIII)V
    .registers 7

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_10

    .line 2
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_11

    :cond_10
    move-object p1, v1

    :goto_11
    if-eqz p2, :cond_18

    .line 3
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_19

    :cond_18
    move-object p2, v1

    :goto_19
    if-eqz p3, :cond_20

    .line 4
    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_21

    :cond_20
    move-object p3, v1

    :goto_21
    if-eqz p4, :cond_27

    .line 5
    invoke-virtual {v0, p4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 6
    :cond_27
    invoke-virtual {p0, p1, p2, p3, v1}, Ljoa/zipper/editor/text/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_e

    .line 7
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    invoke-virtual {p1, v0, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_e
    if-eqz p3, :cond_1b

    .line 8
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    invoke-virtual {p3, v0, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_1b
    if-eqz p2, :cond_28

    .line 9
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    invoke-virtual {p2, v0, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_28
    if-eqz p4, :cond_35

    .line 10
    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    invoke-virtual {p4, v0, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 11
    :cond_35
    invoke-virtual {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setCursorVisible(Z)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->h0:Z

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    if-eqz p1, :cond_b

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->C()V

    goto :goto_12

    .line 4
    :cond_b
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->g0:Ljoa/zipper/editor/text/TextView$Blink;

    if-eqz p1, :cond_12

    .line 5
    invoke-virtual {p1, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6
    :cond_12
    :goto_12
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->E()V

    return-void
.end method

.method public setDontUseSoftkeyWithHardkey(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->n1:Z

    return-void
.end method

.method public final setEditableFactory(Landroid/text/Editable$Factory;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->m:Landroid/text/Editable$Factory;

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setEllipsize(Ljoa/zipper/editor/text/TextUtils$TruncateAt;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->s:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_f

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_f
    return-void
.end method

.method public setEms(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->B0:I

    iput p1, p0, Ljoa/zipper/editor/text/TextView;->z0:I

    const/4 p1, 0x1

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->C0:I

    iput p1, p0, Ljoa/zipper/editor/text/TextView;->A0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setError(Ljava/lang/CharSequence;)V
    .registers 6
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    if-nez p1, :cond_7

    const/4 p1, 0x0

    .line 1
    invoke-virtual {p0, p1, p1}, Ljoa/zipper/editor/text/TextView;->setError(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V

    goto :goto_25

    .line 2
    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08013b

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 5
    invoke-virtual {p0, p1, v0}, Ljoa/zipper/editor/text/TextView;->setError(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V

    :goto_25
    return-void
.end method

.method public setError(Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V
    .registers 7

    .line 6
    invoke-static {p1}, Ljoa/zipper/editor/text/TextUtils;->stringOrSpannedString(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 7
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    const/4 v0, 0x1

    .line 8
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->v:Z

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 10
    iget-object v2, v0, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    iget-object v3, v0, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    iget-object v0, v0, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v2, v3, p2, v0}, Ljoa/zipper/editor/text/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_1b

    .line 11
    :cond_18
    invoke-virtual {p0, v1, v1, p2, v1}, Ljoa/zipper/editor/text/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :goto_1b
    if-nez p1, :cond_2f

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    if-eqz p1, :cond_38

    .line 13
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_2c

    .line 14
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 15
    :cond_2c
    iput-object v1, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    goto :goto_38

    .line 16
    :cond_2f
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result p1

    if-eqz p1, :cond_38

    .line 17
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->H()V

    :cond_38
    :goto_38
    return-void
.end method

.method public setExtractedText(Landroid/view/inputmethod/ExtractedText;)V
    .registers 7

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    .line 2
    iget-object v1, p1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    if-nez v0, :cond_11

    .line 3
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->c:Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-virtual {p0, v1, v0}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    goto :goto_3d

    .line 4
    :cond_11
    iget v1, p1, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    if-gez v1, :cond_26

    .line 5
    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-static {v0, v2, v1}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Spannable;II)V

    .line 6
    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v1

    iget-object v3, p1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v0, v2, v1, v3}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    goto :goto_3d

    .line 7
    :cond_26
    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v1

    .line 8
    iget v3, p1, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    if-le v3, v1, :cond_2f

    move v3, v1

    .line 9
    :cond_2f
    iget v4, p1, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    if-le v4, v1, :cond_34

    goto :goto_35

    :cond_34
    move v1, v4

    .line 10
    :goto_35
    invoke-static {v0, v3, v1}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Spannable;II)V

    .line 11
    iget-object v4, p1, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    invoke-interface {v0, v3, v1, v4}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 12
    :cond_3d
    :goto_3d
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Spannable;

    .line 13
    invoke-interface {v0}, Landroid/text/Spannable;->length()I

    move-result v1

    .line 14
    iget v3, p1, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    if-gez v3, :cond_4d

    const/4 v3, 0x0

    goto :goto_50

    :cond_4d
    if-le v3, v1, :cond_50

    move v3, v1

    .line 15
    :cond_50
    :goto_50
    iget v4, p1, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    if-gez v4, :cond_55

    goto :goto_5a

    :cond_55
    if-le v4, v1, :cond_59

    move v2, v1

    goto :goto_5a

    :cond_59
    move v2, v4

    .line 16
    :goto_5a
    invoke-static {v0, v3, v2}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 17
    iget p1, p1, Landroid/view/inputmethod/ExtractedText;->flags:I

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_67

    .line 18
    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->a(Landroid/view/View;Landroid/text/Spannable;)V

    goto :goto_6a

    .line 19
    :cond_67
    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->b(Landroid/view/View;Landroid/text/Spannable;)V

    :goto_6a
    return-void
.end method

.method public setExtracting(Landroid/view/inputmethod/ExtractedTextRequest;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->F:Ljoa/zipper/editor/text/TextView$InputMethodState;

    if-eqz v0, :cond_6

    .line 2
    iput-object p1, v0, Ljoa/zipper/editor/text/TextView$InputMethodState;->d:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 3
    :cond_6
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->u()V

    return-void
.end method

.method public setFastScrollEnabled(Z)V
    .registers 3

    if-eqz p1, :cond_12

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    if-nez p1, :cond_1c

    .line 2
    new-instance p1, Ljoa/zipper/editor/text/FastScroller;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Ljoa/zipper/editor/text/FastScroller;-><init>(Landroid/content/Context;Ljoa/zipper/editor/text/TextView;)V

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    goto :goto_1c

    .line 3
    :cond_12
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    if-eqz p1, :cond_1c

    .line 4
    invoke-virtual {p1}, Ljoa/zipper/editor/text/FastScroller;->a()V

    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->P0:Ljoa/zipper/editor/text/FastScroller;

    :cond_1c
    :goto_1c
    return-void
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .registers 4

    if-eqz p1, :cond_10

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->O0:[Landroid/text/InputFilter;

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Editable;

    if-eqz v1, :cond_f

    .line 3
    check-cast v0, Landroid/text/Editable;

    invoke-direct {p0, v0, p1}, Ljoa/zipper/editor/text/TextView;->a(Landroid/text/Editable;[Landroid/text/InputFilter;)V

    :cond_f
    return-void

    .line 4
    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public setForceScroll(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->p1:Z

    return-void
.end method

.method protected setFrame(IIII)Z
    .registers 11

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->setFrame(IIII)Z

    move-result p1

    .line 2
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    if-eqz p2, :cond_2f

    .line 3
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p2

    check-cast p2, Ljoa/zipper/editor/text/TextView;

    .line 4
    iget-object p3, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    iget-object p4, p0, Ljoa/zipper/editor/text/TextView;->u:Ljava/lang/CharSequence;

    invoke-direct {p0, p3, p4, p2}, Ljoa/zipper/editor/text/TextView;->a(Landroid/widget/PopupWindow;Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView;)V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->getErrorX()I

    move-result v2

    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->getErrorY()I

    move-result v3

    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    .line 6
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v4

    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->w:Ljoa/zipper/editor/text/TextView$ErrorPopup;

    invoke-virtual {p2}, Landroid/widget/PopupWindow;->getHeight()I

    move-result v5

    move-object v1, p0

    .line 7
    invoke-virtual/range {v0 .. v5}, Landroid/widget/PopupWindow;->update(Landroid/view/View;IIII)V

    :cond_2f
    return p1
.end method

.method public setFreezesText(Z)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->h:Z

    return-void
.end method

.method public setGravity(I)V
    .registers 12

    and-int/lit8 v0, p1, 0x7

    if-nez v0, :cond_6

    or-int/lit8 p1, p1, 0x3

    :cond_6
    and-int/lit8 v0, p1, 0x70

    if-nez v0, :cond_c

    or-int/lit8 p1, p1, 0x30

    :cond_c
    and-int/lit8 v0, p1, 0x7

    .line 1
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    and-int/lit8 v1, v1, 0x7

    const/4 v2, 0x0

    if-eq v0, v1, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    .line 2
    :goto_18
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    if-eq p1, v1, :cond_1f

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 4
    :cond_1f
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->p0:I

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_4e

    if-eqz v0, :cond_4e

    .line 6
    invoke-virtual {p1}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v4

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->Q:Ljoa/zipper/editor/text/Layout;

    if-nez p1, :cond_31

    const/4 v5, 0x0

    goto :goto_36

    :cond_31
    invoke-virtual {p1}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v2

    move v5, v2

    .line 8
    :goto_36
    sget-object v7, Ljoa/zipper/editor/text/TextView;->t1:Ljoa/zipper/editor/text/BoringLayout$Metrics;

    iget p1, p0, Landroid/view/View;->mRight:I

    iget v0, p0, Landroid/view/View;->mLeft:I

    sub-int/2addr p1, v0

    .line 9
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    .line 10
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getCompoundPaddingRight()I

    move-result v0

    sub-int v8, p1, v0

    const/4 v9, 0x1

    move-object v3, p0

    move-object v6, v7

    .line 11
    invoke-virtual/range {v3 .. v9}, Ljoa/zipper/editor/text/TextView;->a(IILjoa/zipper/editor/text/BoringLayout$Metrics;Ljoa/zipper/editor/text/BoringLayout$Metrics;IZ)V

    :cond_4e
    return-void
.end method

.method public setHeight(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->x0:I

    iput p1, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    const/4 p1, 0x2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->y0:I

    iput p1, p0, Ljoa/zipper/editor/text/TextView;->w0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setHighlightColor(I)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->c0:I

    if-eq v0, p1, :cond_9

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->c0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_9
    return-void
.end method

.method public final setHint(I)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setHint(Ljava/lang/CharSequence;)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    invoke-static {p1}, Ljoa/zipper/editor/text/TextUtils;->stringOrSpannedString(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->P:Ljava/lang/CharSequence;

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_d

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->r()V

    .line 4
    :cond_d
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_18

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_18
    return-void
.end method

.method public final setHintTextColor(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->e:Landroid/content/res/ColorStateList;

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->K()V

    return-void
.end method

.method public final setHintTextColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->e:Landroid/content/res/ColorStateList;

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->K()V

    return-void
.end method

.method public setHorizontallyScrolling(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->q0:Z

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_f

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_f
    return-void
.end method

.method public setImeActionLabel(Ljava/lang/CharSequence;I)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-nez v0, :cond_b

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 3
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iput-object p1, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->c:Ljava/lang/CharSequence;

    .line 4
    iput p2, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->d:I

    return-void
.end method

.method public setImeOptions(I)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-nez v0, :cond_b

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 3
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iput p1, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->a:I

    return-void
.end method

.method public setIncludeFontPadding(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->F0:Z

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_f

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_f
    return-void
.end method

.method public setInputExtras(I)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-nez v0, :cond_13

    new-instance v0, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 3
    :cond_13
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iput-object v1, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->e:Landroid/os/Bundle;

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iget-object v1, v1, Ljoa/zipper/editor/text/TextView$InputContentType;->e:Landroid/os/Bundle;

    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->parseBundleExtras(Landroid/content/res/XmlResourceParser;Landroid/os/Bundle;)V

    return-void
.end method

.method public setInputType(I)V
    .registers 9

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    invoke-direct {p0, v0}, Ljoa/zipper/editor/text/TextView;->b(I)Z

    move-result v0

    .line 2
    iget v1, p0, Ljoa/zipper/editor/text/TextView;->O:I

    invoke-direct {p0, v1}, Ljoa/zipper/editor/text/TextView;->c(I)Z

    move-result v1

    const/4 v2, 0x0

    .line 3
    invoke-direct {p0, p1, v2}, Ljoa/zipper/editor/text/TextView;->a(IZ)V

    .line 4
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView;->b(I)Z

    move-result v3

    .line 5
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView;->c(I)Z

    move-result v4

    const/4 v5, 0x3

    const/4 v6, 0x1

    if-eqz v3, :cond_27

    .line 6
    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 7
    invoke-direct {p0, v5, v2}, Ljoa/zipper/editor/text/TextView;->d(II)V

    goto :goto_4a

    :cond_27
    if-eqz v4, :cond_38

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v1

    if-ne v0, v1, :cond_33

    const/4 v0, 0x1

    goto :goto_34

    :cond_33
    const/4 v0, 0x0

    .line 9
    :goto_34
    invoke-direct {p0, v5, v2}, Ljoa/zipper/editor/text/TextView;->d(II)V

    goto :goto_4b

    :cond_38
    if-nez v0, :cond_3c

    if-eqz v1, :cond_4a

    :cond_3c
    const/4 v0, -0x1

    .line 10
    invoke-direct {p0, v0, v0}, Ljoa/zipper/editor/text/TextView;->d(II)V

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v1

    if-ne v0, v1, :cond_4a

    const/4 v0, 0x1

    goto :goto_4b

    :cond_4a
    :goto_4a
    const/4 v0, 0x0

    :goto_4b
    const v1, 0x2000f

    and-int/2addr p1, v1

    const v1, 0x20001

    if-ne p1, v1, :cond_55

    const/4 v2, 0x1

    .line 12
    :cond_55
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->D0:Z

    if-eq p1, v2, :cond_5b

    if-eqz v0, :cond_62

    :cond_5b
    xor-int/lit8 p1, v2, 0x1

    xor-int/lit8 v0, v3, 0x1

    .line 13
    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/text/TextView;->a(ZZ)V

    .line 14
    :cond_62
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_73

    .line 15
    invoke-virtual {p1, p0}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    :cond_73
    return-void
.end method

.method public final setJotaMovementMethod(Ljoa/zipper/editor/text/MovementMethod;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->S:Ljoa/zipper/editor/text/MovementMethod;

    if-eqz p1, :cond_d

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, p1, Landroid/text/Spannable;

    if-nez v0, :cond_d

    .line 3
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    :cond_d
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->t()V

    .line 5
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->E()V

    return-void
.end method

.method public setKeyListener(Landroid/text/method/KeyListener;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView;->setKeyListenerOnly(Landroid/text/method/KeyListener;)V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->t()V

    if-eqz p1, :cond_2b

    const/4 p1, 0x1

    .line 3
    :try_start_9
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->R:Landroid/text/method/KeyListener;

    invoke-interface {v0}, Landroid/text/method/KeyListener;->getInputType()I

    move-result v0

    iput v0, p0, Ljoa/zipper/editor/text/TextView;->O:I
    :try_end_11
    .catch Ljava/lang/IncompatibleClassChangeError; {:try_start_9 .. :try_end_11} :catch_12

    goto :goto_14

    .line 4
    :catch_12
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->O:I

    .line 5
    :goto_14
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    and-int/lit8 v1, v0, 0xf

    if-ne v1, p1, :cond_2e

    .line 6
    iget-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->D0:Z

    if-eqz p1, :cond_25

    const p1, -0x20001

    and-int/2addr p1, v0

    .line 7
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->O:I

    goto :goto_2e

    :cond_25
    const/high16 p1, 0x20000

    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->O:I

    goto :goto_2e

    :cond_2b
    const/4 p1, 0x0

    .line 9
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->O:I

    .line 10
    :cond_2e
    :goto_2e
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_3f

    .line 11
    invoke-virtual {p1, p0}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    :cond_3f
    return-void
.end method

.method public setLineSpacing(FF)V
    .registers 3

    .line 1
    iput p2, p0, Ljoa/zipper/editor/text/TextView;->t0:F

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->u0:F

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_11

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_11
    return-void
.end method

.method public setLines(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->x0:I

    iput p1, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    const/4 p1, 0x1

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->y0:I

    iput p1, p0, Ljoa/zipper/editor/text/TextView;->w0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setLinkTextColor(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->f:Landroid/content/res/ColorStateList;

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->K()V

    return-void
.end method

.method public final setLinkTextColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->f:Landroid/content/res/ColorStateList;

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->K()V

    return-void
.end method

.method public final setLinksClickable(Z)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->s0:Z

    return-void
.end method

.method public setMarqueeRepeatLimit(I)V
    .registers 2

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->C:I

    return-void
.end method

.method public setMaxEms(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->z0:I

    const/4 p1, 0x1

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->A0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setMaxHeight(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    const/4 p1, 0x2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->w0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setMaxLines(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->v0:I

    const/4 p1, 0x1

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->w0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setMaxWidth(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->z0:I

    const/4 p1, 0x2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->A0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setMinEms(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->B0:I

    const/4 p1, 0x1

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->C0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setMinHeight(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->x0:I

    const/4 p1, 0x2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->y0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setMinLines(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->x0:I

    const/4 p1, 0x1

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->y0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setMinWidth(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->B0:I

    const/4 p1, 0x2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->C0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setNameDirectIntent(Ljava/lang/String;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->T0:Ljava/lang/String;

    return-void
.end method

.method public setNavigationDevice(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->m1:Z

    return-void
.end method

.method public setNeedMenu(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->q1:Z

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result p1

    if-nez p1, :cond_a

    const/4 p1, 0x1

    .line 2
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    :cond_a
    return-void
.end method

.method public setOnEditorActionListener(Ljoa/zipper/editor/text/TextView$OnEditorActionListener;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-nez v0, :cond_b

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 3
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iput-object p1, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->f:Ljoa/zipper/editor/text/TextView$OnEditorActionListener;

    return-void
.end method

.method public setPadding(IIII)V
    .registers 6

    .line 1
    iget v0, p0, Landroid/view/View;->mPaddingLeft:I

    if-ne p1, v0, :cond_10

    iget v0, p0, Landroid/view/View;->mPaddingRight:I

    if-ne p3, v0, :cond_10

    iget v0, p0, Landroid/view/View;->mPaddingTop:I

    if-ne p2, v0, :cond_10

    iget v0, p0, Landroid/view/View;->mPaddingBottom:I

    if-eq p4, v0, :cond_13

    .line 2
    :cond_10
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 3
    :cond_13
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->setPadding(IIII)V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setPaintFlags(I)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFlags()I

    move-result v0

    if-eq v0, p1, :cond_1a

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setFlags(I)V

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_1a

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1a
    return-void
.end method

.method public setPrivateImeOptions(Ljava/lang/String;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    if-nez v0, :cond_b

    new-instance v0, Ljoa/zipper/editor/text/TextView$InputContentType;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/text/TextView$InputContentType;-><init>(Ljoa/zipper/editor/text/TextView;)V

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    .line 2
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->E:Ljoa/zipper/editor/text/TextView$InputContentType;

    iput-object p1, v0, Ljoa/zipper/editor/text/TextView$InputContentType;->b:Ljava/lang/String;

    return-void
.end method

.method public setRawInputType(I)V
    .registers 2

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->O:I

    return-void
.end method

.method public setScroller(Landroid/widget/Scroller;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->J0:Landroid/widget/Scroller;

    return-void
.end method

.method public setSelectAllOnFocus(Z)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->o0:Z

    if-eqz p1, :cond_f

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v0, p1, Landroid/text/Spannable;

    if-nez v0, :cond_f

    .line 3
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->b:Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-virtual {p0, p1, v0}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    :cond_f
    return-void
.end method

.method public setSelected(Z)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method public setShadowLayer(FFFI)V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->o:F

    .line 3
    iput p2, p0, Ljoa/zipper/editor/text/TextView;->p:F

    .line 4
    iput p3, p0, Ljoa/zipper/editor/text/TextView;->q:F

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setShowLineNumbers(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->b1:Z

    return-void
.end method

.method public setShowTab(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Ljoa/zipper/editor/text/TextView;->f1:Z

    return-void
.end method

.method public setSingleLine()V
    .registers 2

    const/4 v0, 0x1

    .line 1
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->setSingleLine(Z)V

    return-void
.end method

.method public setSingleLine(Z)V
    .registers 5
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 2
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    and-int/lit8 v1, v0, 0xf

    const/4 v2, 0x1

    if-ne v1, v2, :cond_15

    if-eqz p1, :cond_10

    const v1, -0x20001

    and-int/2addr v0, v1

    .line 3
    iput v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    goto :goto_15

    :cond_10
    const/high16 v1, 0x20000

    or-int/2addr v0, v1

    .line 4
    iput v0, p0, Ljoa/zipper/editor/text/TextView;->O:I

    .line 5
    :cond_15
    :goto_15
    invoke-direct {p0, p1, v2}, Ljoa/zipper/editor/text/TextView;->a(ZZ)V

    return-void
.end method

.method public final setSpannableFactory(Landroid/text/Spannable$Factory;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->n:Landroid/text/Spannable$Factory;

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTabWidth(Ljava/lang/String;I)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->Z0:Ljava/lang/String;

    .line 2
    iput p2, p0, Ljoa/zipper/editor/text/TextView;->Y0:I

    return-void
.end method

.method public final setText(I)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 15
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setText(ILjoa/zipper/editor/text/TextView$BufferType;)V
    .registers 4

    .line 16
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    return-void
.end method

.method public final setText(Ljava/lang/CharSequence;)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->N:Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-virtual {p0, p1, v0}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2
    invoke-direct {p0, p1, p2, v0, v1}, Ljoa/zipper/editor/text/TextView;->a(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;ZI)V

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->y:Ljoa/zipper/editor/text/TextView$CharWrapper;

    if-eqz p1, :cond_d

    const/4 p2, 0x0

    .line 4
    invoke-static {p1, p2}, Ljoa/zipper/editor/text/TextView$CharWrapper;->a(Ljoa/zipper/editor/text/TextView$CharWrapper;[C)[C

    :cond_d
    return-void
.end method

.method public final setText([CII)V
    .registers 7

    if-ltz p2, :cond_35

    if-ltz p3, :cond_35

    add-int v0, p2, p3

    .line 5
    array-length v1, p1

    if-gt v0, v1, :cond_35

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 7
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 8
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-direct {p0, v2, v1, v0, p3}, Ljoa/zipper/editor/text/TextView;->d(Ljava/lang/CharSequence;III)V

    goto :goto_1e

    :cond_18
    const-string v0, ""

    .line 9
    invoke-direct {p0, v0, v1, v1, p3}, Ljoa/zipper/editor/text/TextView;->d(Ljava/lang/CharSequence;III)V

    const/4 v0, 0x0

    .line 10
    :goto_1e
    iget-object v2, p0, Ljoa/zipper/editor/text/TextView;->y:Ljoa/zipper/editor/text/TextView$CharWrapper;

    if-nez v2, :cond_2a

    .line 11
    new-instance v2, Ljoa/zipper/editor/text/TextView$CharWrapper;

    invoke-direct {v2, p1, p2, p3}, Ljoa/zipper/editor/text/TextView$CharWrapper;-><init>([CII)V

    iput-object v2, p0, Ljoa/zipper/editor/text/TextView;->y:Ljoa/zipper/editor/text/TextView$CharWrapper;

    goto :goto_2d

    .line 12
    :cond_2a
    invoke-virtual {v2, p1, p2, p3}, Ljoa/zipper/editor/text/TextView$CharWrapper;->a([CII)V

    .line 13
    :goto_2d
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->y:Ljoa/zipper/editor/text/TextView$CharWrapper;

    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->N:Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-direct {p0, p1, p2, v1, v0}, Ljoa/zipper/editor/text/TextView;->a(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;ZI)V

    return-void

    .line 14
    :cond_35
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .registers 5

    .line 1
    sget-object v0, Landroid/R$styleable;->TextAppearance:[I

    .line 2
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x4

    .line 3
    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    if-eqz v0, :cond_11

    .line 4
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->setHighlightColor(I)V

    :cond_11
    const/4 v0, 0x3

    .line 5
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 6
    invoke-virtual {p0, v0}, Ljoa/zipper/editor/text/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 7
    :cond_1b
    invoke-virtual {p1, p2, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    if-eqz p2, :cond_25

    int-to-float p2, p2

    .line 8
    invoke-direct {p0, p2}, Ljoa/zipper/editor/text/TextView;->setRawTextSize(F)V

    :cond_25
    const/4 p2, 0x5

    .line 9
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    if-eqz p2, :cond_2f

    .line 10
    invoke-virtual {p0, p2}, Ljoa/zipper/editor/text/TextView;->setHintTextColor(Landroid/content/res/ColorStateList;)V

    :cond_2f
    const/4 p2, 0x6

    .line 11
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    if-eqz p2, :cond_39

    .line 12
    invoke-virtual {p0, p2}, Ljoa/zipper/editor/text/TextView;->setLinkTextColor(Landroid/content/res/ColorStateList;)V

    :cond_39
    const/4 p2, 0x1

    const/4 v0, -0x1

    .line 13
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    const/4 v1, 0x2

    .line 14
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    .line 15
    invoke-direct {p0, p2, v0}, Ljoa/zipper/editor/text/TextView;->d(II)V

    .line 16
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public setTextColor(I)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/text/TextView;->c:Landroid/content/res/ColorStateList;

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->d1:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->e1:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->K()V

    return-void
.end method

.method public setTextColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    if-eqz p1, :cond_8

    .line 5
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->c:Landroid/content/res/ColorStateList;

    .line 6
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->K()V

    return-void

    :cond_8
    const/4 p1, 0x0

    .line 7
    throw p1
.end method

.method public final setTextKeepState(Ljava/lang/CharSequence;)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->N:Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-virtual {p0, p1, v0}, Ljoa/zipper/editor/text/TextView;->setTextKeepState(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    return-void
.end method

.method public final setTextKeepState(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V
    .registers 6

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 3
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    .line 4
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 5
    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;Ljoa/zipper/editor/text/TextView$BufferType;)V

    if-gez v0, :cond_13

    if-ltz v1, :cond_2f

    .line 6
    :cond_13
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of p2, p1, Landroid/text/Spannable;

    if-eqz p2, :cond_2f

    .line 7
    check-cast p1, Landroid/text/Spannable;

    .line 8
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 9
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 10
    invoke-static {p1, p2, v0}, Ljoa/zipper/editor/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    :cond_2f
    return-void
.end method

.method public setTextScaleX(F)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextScaleX()F

    move-result v0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_1f

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->a0:Z

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTextScaleX(F)V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_1f

    .line 5
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1f
    return-void
.end method

.method public setTextSize(F)V
    .registers 3
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    const/4 v0, 0x2

    .line 1
    invoke-virtual {p0, v0, p1}, Ljoa/zipper/editor/text/TextView;->setTextSize(IF)V

    return-void
.end method

.method public setTextSize(IF)V
    .registers 4

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_b

    .line 3
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    goto :goto_f

    .line 4
    :cond_b
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 5
    :goto_f
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 6
    invoke-static {p1, p2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-direct {p0, p1}, Ljoa/zipper/editor/text/TextView;->setRawTextSize(F)V

    return-void
.end method

.method public final setTransformationMethod(Landroid/text/method/TransformationMethod;)V
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    if-eqz v0, :cond_12

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    instance-of v2, v1, Landroid/text/Spannable;

    if-eqz v2, :cond_12

    .line 3
    check-cast v1, Landroid/text/Spannable;

    invoke-interface {v1, v0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    .line 4
    :cond_12
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->T:Landroid/text/method/TransformationMethod;

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->L:Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .registers 3

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eq v0, p1, :cond_1a

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->d0:Ljoa/zipper/editor/text/Layout;

    if-eqz p1, :cond_1a

    .line 13
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->D()V

    .line 14
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 15
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1a
    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;I)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-lez p2, :cond_33

    if-nez p1, :cond_b

    .line 1
    invoke-static {p2}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_f

    .line 2
    :cond_b
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 3
    :goto_f
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p1, :cond_19

    .line 4
    invoke-virtual {p1}, Landroid/graphics/Typeface;->getStyle()I

    move-result p1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p1, p2

    .line 5
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_24

    const/4 v1, 0x1

    :cond_24
    invoke-virtual {p2, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 6
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_2f

    const/high16 v0, -0x41800000    # -0.25f

    :cond_2f
    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTextSkewX(F)V

    goto :goto_40

    .line 7
    :cond_33
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {p2, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 8
    iget-object p2, p0, Ljoa/zipper/editor/text/TextView;->W:Landroid/text/TextPaint;

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTextSkewX(F)V

    .line 9
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_40
    return-void
.end method

.method public setUnderlineColor(I)V
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/TextView;->U0:I

    if-eq v0, p1, :cond_19

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->U0:I

    .line 3
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->V0:Z

    if-eqz v0, :cond_10

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/text/TextView;->S0:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_16

    .line 5
    :cond_10
    iget-object p1, p0, Ljoa/zipper/editor/text/TextView;->S0:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 6
    :goto_16
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_19
    return-void
.end method

.method public setWidth(I)V
    .registers 2
    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .line 1
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->B0:I

    iput p1, p0, Ljoa/zipper/editor/text/TextView;->z0:I

    const/4 p1, 0x2

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/TextView;->C0:I

    iput p1, p0, Ljoa/zipper/editor/text/TextView;->A0:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setWrapWidth(Ljava/lang/String;I)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView;->X0:Ljava/lang/String;

    .line 2
    iput p2, p0, Ljoa/zipper/editor/text/TextView;->W0:I

    return-void
.end method

.method public showIme(Z)V
    .registers 6

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 2
    iget-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->n1:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 p1, 0x0

    :cond_20
    :goto_20
    if-eqz p1, :cond_35

    const p1, 0x20001

    .line 3
    iget-boolean v1, p0, Ljoa/zipper/editor/text/TextView;->k1:Z

    if-eqz v1, :cond_2c

    const p1, 0x24001

    .line 4
    :cond_2c
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextView;->setInputType(I)V

    if-eqz v0, :cond_41

    .line 5
    invoke-virtual {v0, p0, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    goto :goto_41

    .line 6
    :cond_35
    invoke-virtual {p0, v2}, Ljoa/zipper/editor/text/TextView;->setRawInputType(I)V

    if-eqz v0, :cond_41

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {v0, p1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_41
    :goto_41
    return-void
.end method

.method public startTextSelectionMode()V
    .registers 3

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->n0:Z

    if-nez v0, :cond_2a

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->c()Z

    move-result v0

    if-nez v0, :cond_12

    .line 3
    sget-object v0, Ljoa/zipper/editor/text/TextView;->r1:Ljava/lang/String;

    const-string v1, "TextView has no selection controller. Action mode cancelled."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4
    :cond_12
    invoke-direct {p0}, Ljoa/zipper/editor/text/TextView;->p()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    move-result v0

    if-nez v0, :cond_1f

    goto :goto_2a

    .line 5
    :cond_1f
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getSelectionController()Ljoa/zipper/editor/text/TextView$CursorController;

    move-result-object v0

    invoke-interface {v0}, Ljoa/zipper/editor/text/TextView$CursorController;->show()V

    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Ljoa/zipper/editor/text/TextView;->n0:Z

    nop

    :cond_2a
    :goto_2a
    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 4

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/TextView;->t:Ljoa/zipper/editor/text/TextView$Drawables;

    if-eqz v1, :cond_1f

    .line 3
    iget-object v0, v1, Ljoa/zipper/editor/text/TextView$Drawables;->d:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_1d

    iget-object v0, v1, Ljoa/zipper/editor/text/TextView$Drawables;->b:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_1d

    iget-object v0, v1, Ljoa/zipper/editor/text/TextView$Drawables;->e:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_1d

    iget-object v0, v1, Ljoa/zipper/editor/text/TextView$Drawables;->c:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 p1, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 p1, 0x1

    :goto_1e
    return p1

    :cond_1f
    return v0
.end method
