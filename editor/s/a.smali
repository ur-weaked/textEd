.class public abstract Ljoa/zipper/editor/s/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final a:Ljava/lang/Object;

.field private static final b:Ljava/lang/Object;

.field private static final c:Ljava/lang/Object;

.field private static final d:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/text/NoCopySpan$Concrete;

    invoke-direct {v0}, Landroid/text/NoCopySpan$Concrete;-><init>()V

    sput-object v0, Ljoa/zipper/editor/s/a;->a:Ljava/lang/Object;

    .line 2
    new-instance v0, Landroid/text/NoCopySpan$Concrete;

    invoke-direct {v0}, Landroid/text/NoCopySpan$Concrete;-><init>()V

    sput-object v0, Ljoa/zipper/editor/s/a;->b:Ljava/lang/Object;

    .line 3
    new-instance v0, Landroid/text/NoCopySpan$Concrete;

    invoke-direct {v0}, Landroid/text/NoCopySpan$Concrete;-><init>()V

    sput-object v0, Ljoa/zipper/editor/s/a;->c:Ljava/lang/Object;

    .line 4
    new-instance v0, Landroid/text/NoCopySpan$Concrete;

    invoke-direct {v0}, Landroid/text/NoCopySpan$Concrete;-><init>()V

    sput-object v0, Ljoa/zipper/editor/s/a;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(Ljava/lang/CharSequence;I)I
    .registers 5

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_24

    if-eq p1, v0, :cond_1d

    const/4 v2, 0x4

    if-eq p1, v2, :cond_16

    const/high16 v2, 0x10000

    if-eq p1, v2, :cond_f

    const/4 p0, 0x0

    return p0

    .line 1
    :cond_f
    sget-object p1, Ljoa/zipper/editor/s/a;->d:Ljava/lang/Object;

    invoke-static {p0, p1, v1, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;Ljava/lang/Object;II)I

    move-result p0

    return p0

    .line 2
    :cond_16
    sget-object p1, Ljoa/zipper/editor/s/a;->c:Ljava/lang/Object;

    invoke-static {p0, p1, v1, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;Ljava/lang/Object;II)I

    move-result p0

    return p0

    .line 3
    :cond_1d
    sget-object p1, Ljoa/zipper/editor/s/a;->b:Ljava/lang/Object;

    invoke-static {p0, p1, v1, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;Ljava/lang/Object;II)I

    move-result p0

    return p0

    .line 4
    :cond_24
    sget-object p1, Ljoa/zipper/editor/s/a;->a:Ljava/lang/Object;

    invoke-static {p0, p1, v1, v0}, Ljoa/zipper/editor/s/a;->a(Ljava/lang/CharSequence;Ljava/lang/Object;II)I

    move-result p0

    return p0
.end method

.method private static a(Ljava/lang/CharSequence;Ljava/lang/Object;II)I
    .registers 6

    .line 5
    instance-of v0, p0, Landroid/text/Spanned;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 6
    :cond_6
    check-cast p0, Landroid/text/Spanned;

    .line 7
    invoke-interface {p0, p1}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result p0

    const p1, 0x4000011

    if-ne p0, p1, :cond_12

    return p3

    :cond_12
    if-eqz p0, :cond_15

    return p2

    :cond_15
    return v1
.end method

.method public static a(Landroid/text/Spannable;)V
    .registers 2

    .line 8
    sget-object v0, Ljoa/zipper/editor/s/a;->a:Ljava/lang/Object;

    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->a(Landroid/text/Spannable;Ljava/lang/Object;)V

    .line 9
    sget-object v0, Ljoa/zipper/editor/s/a;->b:Ljava/lang/Object;

    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->a(Landroid/text/Spannable;Ljava/lang/Object;)V

    .line 10
    sget-object v0, Ljoa/zipper/editor/s/a;->c:Ljava/lang/Object;

    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->a(Landroid/text/Spannable;Ljava/lang/Object;)V

    return-void
.end method

.method private static a(Landroid/text/Spannable;Ljava/lang/Object;)V
    .registers 4

    .line 12
    invoke-interface {p0, p1}, Landroid/text/Spannable;->getSpanFlags(Ljava/lang/Object;)I

    move-result v0

    const v1, 0x1000011

    if-ne v0, v1, :cond_11

    const v0, 0x3000011

    const/4 v1, 0x0

    .line 13
    invoke-interface {p0, p1, v1, v1, v0}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_19

    :cond_11
    const v1, 0x2000011

    if-ne v0, v1, :cond_19

    .line 14
    invoke-interface {p0, p1}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    :cond_19
    :goto_19
    return-void
.end method

.method public static a(Landroid/view/View;Landroid/text/Spannable;)V
    .registers 4

    .line 15
    sget-object p0, Ljoa/zipper/editor/s/a;->d:Ljava/lang/Object;

    const/4 v0, 0x0

    const v1, 0x1000011

    invoke-interface {p1, p0, v0, v0, v1}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method public static a(Ljava/lang/CharSequence;Ljava/lang/Object;)Z
    .registers 2

    .line 11
    sget-object p0, Ljoa/zipper/editor/s/a;->a:Ljava/lang/Object;

    if-eq p1, p0, :cond_13

    sget-object p0, Ljoa/zipper/editor/s/a;->b:Ljava/lang/Object;

    if-eq p1, p0, :cond_13

    sget-object p0, Ljoa/zipper/editor/s/a;->c:Ljava/lang/Object;

    if-eq p1, p0, :cond_13

    sget-object p0, Ljoa/zipper/editor/s/a;->d:Ljava/lang/Object;

    if-ne p1, p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method protected static b(Landroid/text/Spannable;)V
    .registers 2

    .line 2
    sget-object v0, Ljoa/zipper/editor/s/a;->a:Ljava/lang/Object;

    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->b(Landroid/text/Spannable;Ljava/lang/Object;)V

    .line 3
    sget-object v0, Ljoa/zipper/editor/s/a;->b:Ljava/lang/Object;

    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->b(Landroid/text/Spannable;Ljava/lang/Object;)V

    .line 4
    sget-object v0, Ljoa/zipper/editor/s/a;->c:Ljava/lang/Object;

    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->b(Landroid/text/Spannable;Ljava/lang/Object;)V

    .line 5
    sget-object v0, Ljoa/zipper/editor/s/a;->d:Ljava/lang/Object;

    invoke-static {p0, v0}, Ljoa/zipper/editor/s/a;->b(Landroid/text/Spannable;Ljava/lang/Object;)V

    return-void
.end method

.method private static b(Landroid/text/Spannable;Ljava/lang/Object;)V
    .registers 4

    .line 6
    invoke-interface {p0, p1}, Landroid/text/Spannable;->getSpanFlags(Ljava/lang/Object;)I

    move-result v0

    const v1, 0x4000011

    if-ne v0, v1, :cond_c

    .line 7
    invoke-interface {p0, p1}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    :cond_c
    return-void
.end method

.method public static b(Landroid/view/View;Landroid/text/Spannable;)V
    .registers 2

    .line 8
    sget-object p0, Ljoa/zipper/editor/s/a;->d:Ljava/lang/Object;

    invoke-interface {p1, p0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    return-void
.end method

.method public static b(Ljava/lang/CharSequence;Ljava/lang/Object;)Z
    .registers 2

    .line 1
    sget-object p0, Ljoa/zipper/editor/s/a;->d:Ljava/lang/Object;

    if-ne p1, p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method public static c(Landroid/text/Spannable;)V
    .registers 2

    .line 1
    sget-object v0, Ljoa/zipper/editor/s/a;->a:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    .line 2
    sget-object v0, Ljoa/zipper/editor/s/a;->b:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    .line 3
    sget-object v0, Ljoa/zipper/editor/s/a;->c:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    .line 4
    sget-object v0, Ljoa/zipper/editor/s/a;->d:Ljava/lang/Object;

    invoke-interface {p0, v0}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    return-void
.end method
