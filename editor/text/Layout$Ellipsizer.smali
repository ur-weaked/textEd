.class Ljoa/zipper/editor/text/Layout$Ellipsizer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/CharSequence;
.implements Landroid/text/GetChars;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/Layout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Ellipsizer"
.end annotation


# instance fields
.field a:Ljava/lang/CharSequence;

.field b:Ljoa/zipper/editor/text/Layout;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/text/Layout$Ellipsizer;->a:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public charAt(I)C
    .registers 5

    const/4 v0, 0x1

    .line 1
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a(I)[C

    move-result-object v0

    add-int/lit8 v1, p1, 0x1

    const/4 v2, 0x0

    .line 2
    invoke-virtual {p0, p1, v1, v0, v2}, Ljoa/zipper/editor/text/Layout$Ellipsizer;->getChars(II[CI)V

    .line 3
    aget-char p1, v0, v2

    .line 4
    invoke-static {v0}, Ljoa/zipper/editor/text/TextUtils;->a([C)V

    return p1
.end method

.method public getChars(II[CI)V
    .registers 14

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout$Ellipsizer;->b:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v0

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/text/Layout$Ellipsizer;->b:Ljoa/zipper/editor/text/Layout;

    invoke-virtual {v1, p2}, Ljoa/zipper/editor/text/Layout;->getLineForOffset(I)I

    move-result v1

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/text/Layout$Ellipsizer;->a:Ljava/lang/CharSequence;

    invoke-static {v2, p1, p2, p3, p4}, Ljoa/zipper/editor/text/TextUtils;->getChars(Ljava/lang/CharSequence;II[CI)V

    :goto_11
    if-gt v0, v1, :cond_20

    .line 4
    iget-object v3, p0, Ljoa/zipper/editor/text/Layout$Ellipsizer;->b:Ljoa/zipper/editor/text/Layout;

    move v4, p1

    move v5, p2

    move v6, v0

    move-object v7, p3

    move v8, p4

    invoke-static/range {v3 .. v8}, Ljoa/zipper/editor/text/Layout;->a(Ljoa/zipper/editor/text/Layout;III[CI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_20
    return-void
.end method

.method public length()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout$Ellipsizer;->a:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 5

    sub-int v0, p2, p1

    .line 1
    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p0, p1, p2, v0, v1}, Ljoa/zipper/editor/text/Layout$Ellipsizer;->getChars(II[CI)V

    .line 3
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout$Ellipsizer;->length()I

    move-result v0

    new-array v0, v0, [C

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/text/Layout$Ellipsizer;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1, v0, v2}, Ljoa/zipper/editor/text/Layout$Ellipsizer;->getChars(II[CI)V

    .line 3
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    return-object v1
.end method
