.class Ljoa/zipper/editor/text/TextView$InputMethodState;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "InputMethodState"
.end annotation


# instance fields
.field a:Landroid/graphics/Rect;

.field b:Landroid/graphics/RectF;

.field c:[F

.field d:Landroid/view/inputmethod/ExtractedTextRequest;

.field final e:Landroid/view/inputmethod/ExtractedText;

.field f:I

.field g:Z

.field h:Z

.field i:Z

.field j:I

.field k:I

.field l:I


# direct methods
.method constructor <init>(Ljoa/zipper/editor/text/TextView;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$InputMethodState;->a:Landroid/graphics/Rect;

    .line 3
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$InputMethodState;->b:Landroid/graphics/RectF;

    const/4 p1, 0x2

    new-array p1, p1, [F

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$InputMethodState;->c:[F

    .line 5
    new-instance p1, Landroid/view/inputmethod/ExtractedText;

    invoke-direct {p1}, Landroid/view/inputmethod/ExtractedText;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/text/TextView$InputMethodState;->e:Landroid/view/inputmethod/ExtractedText;

    return-void
.end method
