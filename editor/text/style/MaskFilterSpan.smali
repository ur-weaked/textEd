.class public Ljoa/zipper/editor/text/style/MaskFilterSpan;
.super Landroid/text/style/CharacterStyle;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/UpdateAppearance;


# instance fields
.field private a:Landroid/graphics/MaskFilter;


# direct methods
.method public constructor <init>(Landroid/graphics/MaskFilter;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/style/MaskFilterSpan;->a:Landroid/graphics/MaskFilter;

    return-void
.end method


# virtual methods
.method public getMaskFilter()Landroid/graphics/MaskFilter;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/MaskFilterSpan;->a:Landroid/graphics/MaskFilter;

    return-object v0
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/MaskFilterSpan;->a:Landroid/graphics/MaskFilter;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    return-void
.end method
