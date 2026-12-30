.class Ljoa/zipper/editor/t/b$e;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/t/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "e"
.end annotation


# instance fields
.field private final a:I

.field private final b:I

.field private c:Landroid/view/LayoutInflater;

.field private d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic f:Ljoa/zipper/editor/t/b;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/t/b;Landroid/content/Context;Ljava/util/List;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/t/b$e;->f:Ljoa/zipper/editor/t/b;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 2
    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/t/b$e;->c:Landroid/view/LayoutInflater;

    .line 3
    iput-object p3, p0, Ljoa/zipper/editor/t/b$e;->d:Ljava/util/List;

    .line 4
    iput-object p4, p0, Ljoa/zipper/editor/t/b$e;->e:Ljava/util/Map;

    const/high16 p1, 0x41200000    # 10.0f

    .line 5
    invoke-static {p2, p1}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Ljoa/zipper/editor/t/b$e;->a:I

    const/high16 p1, 0x42480000    # 50.0f

    .line 6
    invoke-static {p2, p1}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Ljoa/zipper/editor/t/b$e;->b:I

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/t/b$e;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    if-ltz p1, :cond_11

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/t/b$e;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_11

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/t/b$e;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_11
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    const/4 p3, 0x0

    if-nez p2, :cond_2e

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/t/b$e;->c:Landroid/view/LayoutInflater;

    const v0, 0x1090009

    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 2
    new-instance v0, Ljoa/zipper/editor/t/b$f;

    iget-object v1, p0, Ljoa/zipper/editor/t/b$e;->f:Ljoa/zipper/editor/t/b;

    invoke-direct {v0, v1}, Ljoa/zipper/editor/t/b$f;-><init>(Ljoa/zipper/editor/t/b;)V

    const v1, 0x1020014

    .line 3
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Ljoa/zipper/editor/t/b$f;->a:Landroid/widget/TextView;

    .line 4
    iget v2, p0, Ljoa/zipper/editor/t/b$e;->a:I

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 5
    iget-object v1, v0, Ljoa/zipper/editor/t/b$f;->a:Landroid/widget/TextView;

    iget v2, p0, Ljoa/zipper/editor/t/b$e;->b:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 6
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_34

    .line 7
    :cond_2e
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/t/b$f;

    .line 8
    :goto_34
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/t/b$e;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 9
    iget-object v1, v0, Ljoa/zipper/editor/t/b$f;->a:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    invoke-static {p1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_78

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/t/b$e;->e:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 12
    invoke-static {p1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_78

    .line 13
    :try_start_54
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 14
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_78

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_78

    .line 15
    iget-object p1, v0, Ljoa/zipper/editor/t/b$f;->a:Landroid/widget/TextView;

    .line 16
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 17
    invoke-static {v1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_72
    .catchall {:try_start_54 .. :try_end_72} :catchall_74

    const/4 p1, 0x1

    goto :goto_79

    :catchall_74
    move-exception p1

    .line 18
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_78
    const/4 p1, 0x0

    :goto_79
    if-nez p1, :cond_80

    .line 19
    iget-object p1, v0, Ljoa/zipper/editor/t/b$f;->a:Landroid/widget/TextView;

    invoke-virtual {p1, p3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_80
    return-object p2
.end method
