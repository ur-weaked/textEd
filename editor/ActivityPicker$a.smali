.class Ljoa/zipper/editor/ActivityPicker$a;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/ActivityPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final a:I

.field private final b:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/ActivityPicker$a;->a:I

    .line 3
    iput p2, p0, Ljoa/zipper/editor/ActivityPicker$a;->b:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 2

    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/ActivityPicker$a;->b:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/ActivityPicker$a;->a:I

    return v0
.end method

.method public getMinimumHeight()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/ActivityPicker$a;->b:I

    return v0
.end method

.method public getMinimumWidth()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/ActivityPicker$a;->a:I

    return v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    return-void
.end method
