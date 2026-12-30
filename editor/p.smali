.class public Ljoa/zipper/editor/p;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/p$a;
    }
.end annotation


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/CharSequence;)I
    .registers 4

    .line 1
    invoke-static {p0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p0

    .line 2
    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const/4 p1, 0x0

    .line 3
    :goto_9
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 4
    new-instance v0, Ljoa/zipper/editor/l$b;

    invoke-direct {v0}, Ljoa/zipper/editor/l$b;-><init>()V

    .line 5
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->start()I

    move-result v1

    iput v1, v0, Ljoa/zipper/editor/l$b;->a:I

    .line 6
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    iput v1, v0, Ljoa/zipper/editor/l$b;->b:I

    add-int/lit8 p1, p1, 0x1

    goto :goto_9

    :cond_23
    return p1
.end method

.method public static a(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/p$a;
    .registers 4

    .line 7
    new-instance v0, Ljoa/zipper/editor/p$a;

    invoke-direct {v0}, Ljoa/zipper/editor/p$a;-><init>()V

    .line 8
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    check-cast v1, Landroid/text/Editable;

    .line 9
    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v2

    iput v2, v0, Ljoa/zipper/editor/p$a;->b:I

    .line 10
    invoke-virtual {p0}, Ljoa/zipper/editor/text/TextView;->getLineCount()I

    move-result p0

    iput p0, v0, Ljoa/zipper/editor/p$a;->c:I

    const-string p0, "\n"

    .line 11
    invoke-static {p0, v1}, Ljoa/zipper/editor/p;->a(Ljava/lang/String;Ljava/lang/CharSequence;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Ljoa/zipper/editor/p$a;->d:I

    const-string p0, "\\w+"

    .line 12
    invoke-static {p0, v1}, Ljoa/zipper/editor/p;->a(Ljava/lang/String;Ljava/lang/CharSequence;)I

    move-result p0

    iput p0, v0, Ljoa/zipper/editor/p$a;->a:I

    return-object v0
.end method
