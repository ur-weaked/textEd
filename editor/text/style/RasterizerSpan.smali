.class public Ljoa/zipper/editor/text/style/RasterizerSpan;
.super Landroid/text/style/CharacterStyle;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/UpdateAppearance;


# instance fields
.field private a:Landroid/graphics/Rasterizer;


# direct methods
.method public constructor <init>(Landroid/graphics/Rasterizer;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/style/RasterizerSpan;->a:Landroid/graphics/Rasterizer;

    return-void
.end method


# virtual methods
.method public getRasterizer()Landroid/graphics/Rasterizer;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/RasterizerSpan;->a:Landroid/graphics/Rasterizer;

    return-object v0
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/RasterizerSpan;->a:Landroid/graphics/Rasterizer;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setRasterizer(Landroid/graphics/Rasterizer;)Landroid/graphics/Rasterizer;

    return-void
.end method
