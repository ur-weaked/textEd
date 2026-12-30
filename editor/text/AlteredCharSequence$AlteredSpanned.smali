.class Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;
.super Ljoa/zipper/editor/text/AlteredCharSequence;
.source "SourceFile"

# interfaces
.implements Landroid/text/Spanned;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/AlteredCharSequence;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AlteredSpanned"
.end annotation


# instance fields
.field private e:Landroid/text/Spanned;


# direct methods
.method private constructor <init>(Ljava/lang/CharSequence;[CII)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 2
    invoke-direct/range {v0 .. v5}, Ljoa/zipper/editor/text/AlteredCharSequence;-><init>(Ljava/lang/CharSequence;[CIILjoa/zipper/editor/text/AlteredCharSequence$1;)V

    .line 3
    check-cast p1, Landroid/text/Spanned;

    iput-object p1, p0, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;->e:Landroid/text/Spanned;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/CharSequence;[CIILjoa/zipper/editor/text/AlteredCharSequence$1;)V
    .registers 6

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;-><init>(Ljava/lang/CharSequence;[CII)V

    return-void
.end method


# virtual methods
.method public getSpanEnd(Ljava/lang/Object;)I
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;->e:Landroid/text/Spanned;

    invoke-interface {v0, p1}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getSpanFlags(Ljava/lang/Object;)I
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;->e:Landroid/text/Spanned;

    invoke-interface {v0, p1}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getSpanStart(Ljava/lang/Object;)I
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;->e:Landroid/text/Spanned;

    invoke-interface {v0, p1}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getSpans(IILjava/lang/Class;)[Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(II",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;->e:Landroid/text/Spanned;

    invoke-interface {v0, p1, p2, p3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public nextSpanTransition(IILjava/lang/Class;)I
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/AlteredCharSequence$AlteredSpanned;->e:Landroid/text/Spanned;

    invoke-interface {v0, p1, p2, p3}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result p1

    return p1
.end method
