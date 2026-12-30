.class public abstract Ljoa/zipper/editor/text/style/MetricAffectingSpan;
.super Landroid/text/style/CharacterStyle;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/UpdateLayout;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/style/MetricAffectingSpan$Passthrough;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getUnderlying()Landroid/text/style/CharacterStyle;
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/style/MetricAffectingSpan;->getUnderlying()Ljoa/zipper/editor/text/style/MetricAffectingSpan;

    move-result-object v0

    return-object v0
.end method

.method public getUnderlying()Ljoa/zipper/editor/text/style/MetricAffectingSpan;
    .registers 1

    return-object p0
.end method

.method public abstract updateMeasureState(Landroid/text/TextPaint;)V
.end method
