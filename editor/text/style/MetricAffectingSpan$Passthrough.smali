.class Ljoa/zipper/editor/text/style/MetricAffectingSpan$Passthrough;
.super Ljoa/zipper/editor/text/style/MetricAffectingSpan;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/style/MetricAffectingSpan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Passthrough"
.end annotation


# instance fields
.field private a:Ljoa/zipper/editor/text/style/MetricAffectingSpan;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/text/style/MetricAffectingSpan;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/style/MetricAffectingSpan$Passthrough;->a:Ljoa/zipper/editor/text/style/MetricAffectingSpan;

    return-void
.end method


# virtual methods
.method public bridge synthetic getUnderlying()Landroid/text/style/CharacterStyle;
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan$Passthrough;->getUnderlying()Ljoa/zipper/editor/text/style/MetricAffectingSpan;

    move-result-object v0

    return-object v0
.end method

.method public getUnderlying()Ljoa/zipper/editor/text/style/MetricAffectingSpan;
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/style/MetricAffectingSpan$Passthrough;->a:Ljoa/zipper/editor/text/style/MetricAffectingSpan;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;->getUnderlying()Ljoa/zipper/editor/text/style/MetricAffectingSpan;

    move-result-object v0

    return-object v0
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/MetricAffectingSpan$Passthrough;->a:Ljoa/zipper/editor/text/style/MetricAffectingSpan;

    invoke-virtual {v0, p1}, Landroid/text/style/CharacterStyle;->updateDrawState(Landroid/text/TextPaint;)V

    return-void
.end method

.method public updateMeasureState(Landroid/text/TextPaint;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/style/MetricAffectingSpan$Passthrough;->a:Ljoa/zipper/editor/text/style/MetricAffectingSpan;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;->updateMeasureState(Landroid/text/TextPaint;)V

    return-void
.end method
