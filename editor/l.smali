.class public Ljoa/zipper/editor/l;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/l$c;,
        Ljoa/zipper/editor/l$a;,
        Ljoa/zipper/editor/l$b;
    }
.end annotation


# instance fields
.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/l$b;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljoa/zipper/editor/l$c;

.field private c:Ljava/lang/String;

.field private d:Ljava/util/regex/Pattern;

.field private e:Landroid/app/Activity;

.field private f:Ljava/lang/CharSequence;

.field g:Ljoa/zipper/editor/l$a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;ZZLjoa/zipper/editor/l$a;)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/l;->a:Ljava/util/ArrayList;

    .line 3
    iput-object p2, p0, Ljoa/zipper/editor/l;->c:Ljava/lang/String;

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/l;->e:Landroid/app/Activity;

    .line 5
    iput-object p3, p0, Ljoa/zipper/editor/l;->f:Ljava/lang/CharSequence;

    .line 6
    iput-object p6, p0, Ljoa/zipper/editor/l;->g:Ljoa/zipper/editor/l$a;

    if-eqz p2, :cond_47

    .line 7
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_47

    if-nez p4, :cond_20

    .line 8
    invoke-static {p2}, Ljoa/zipper/editor/l;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_20
    if-eqz p5, :cond_2b

    const/16 p3, 0x4a

    .line 9
    :try_start_24
    invoke-static {p2, p3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p2

    iput-object p2, p0, Ljoa/zipper/editor/l;->d:Ljava/util/regex/Pattern;

    goto :goto_31

    .line 10
    :cond_2b
    invoke-static {p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p2

    iput-object p2, p0, Ljoa/zipper/editor/l;->d:Ljava/util/regex/Pattern;

    .line 11
    :goto_31
    new-instance p2, Ljoa/zipper/editor/l$c;

    invoke-direct {p2, p0}, Ljoa/zipper/editor/l$c;-><init>(Ljoa/zipper/editor/l;)V

    iput-object p2, p0, Ljoa/zipper/editor/l;->b:Ljoa/zipper/editor/l$c;

    .line 12
    invoke-virtual {p2}, Ljoa/zipper/editor/l$c;->a()V
    :try_end_3b
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_24 .. :try_end_3b} :catch_3c

    goto :goto_47

    :catch_3c
    const p2, 0x7f0e0132

    const/4 p3, 0x1

    .line 13
    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_47
    :goto_47
    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/l;)Landroid/app/Activity;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/l;->e:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic a(Ljoa/zipper/editor/l;Landroid/app/Activity;)Landroid/app/Activity;
    .registers 2

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/l;->e:Landroid/app/Activity;

    return-object p1
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_23

    .line 6
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const-string v4, ".^$[]*+?|()\\"

    .line 7
    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_1d

    const/16 v4, 0x5c

    .line 8
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 9
    :cond_1d
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 10
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Ljoa/zipper/editor/l;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/l;->a:Ljava/util/ArrayList;

    return-object p1
.end method

.method static synthetic b(Ljoa/zipper/editor/l;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/l;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Ljoa/zipper/editor/l;)Ljava/util/regex/Pattern;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/l;->d:Ljava/util/regex/Pattern;

    return-object p0
.end method

.method static synthetic d(Ljoa/zipper/editor/l;)Ljava/lang/CharSequence;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/l;->f:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static synthetic e(Ljoa/zipper/editor/l;)Ljava/util/ArrayList;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/l;->a:Ljava/util/ArrayList;

    return-object p0
.end method
