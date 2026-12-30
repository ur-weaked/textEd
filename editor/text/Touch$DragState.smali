.class Ljoa/zipper/editor/text/Touch$DragState;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/NoCopySpan;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/Touch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DragState"
.end annotation


# instance fields
.field public a:F

.field public b:F

.field public c:I

.field public d:I

.field public e:Z

.field public f:Z

.field public g:Landroid/view/VelocityTracker;

.field public h:Ljoa/zipper/editor/text/Touch$FlingRunnable;


# direct methods
.method public constructor <init>(FFII)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/Touch$DragState;->a:F

    .line 3
    iput p2, p0, Ljoa/zipper/editor/text/Touch$DragState;->b:F

    .line 4
    iput p3, p0, Ljoa/zipper/editor/text/Touch$DragState;->c:I

    .line 5
    iput p4, p0, Ljoa/zipper/editor/text/Touch$DragState;->d:I

    const/4 p1, 0x0

    .line 6
    iput-object p1, p0, Ljoa/zipper/editor/text/Touch$DragState;->g:Landroid/view/VelocityTracker;

    .line 7
    iput-object p1, p0, Ljoa/zipper/editor/text/Touch$DragState;->h:Ljoa/zipper/editor/text/Touch$FlingRunnable;

    return-void
.end method
