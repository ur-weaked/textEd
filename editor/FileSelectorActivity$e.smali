.class Ljoa/zipper/editor/FileSelectorActivity$e;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/FileSelectorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "e"
.end annotation


# instance fields
.field a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic b:Ljoa/zipper/editor/FileSelectorActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/FileSelectorActivity;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->a:Ljava/util/ArrayList;

    .line 3
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_f

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_f
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    if-nez p2, :cond_48

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    const-string v0, "layout_inflater"

    invoke-virtual {p2, v0}, Landroid/app/ListActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v0, 0x7f0c0038

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 3
    new-instance p3, Ljoa/zipper/editor/FileSelectorActivity$g;

    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-direct {p3, v0}, Ljoa/zipper/editor/FileSelectorActivity$g;-><init>(Ljoa/zipper/editor/FileSelectorActivity;)V

    const v0, 0x7f090074

    .line 4
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ljoa/zipper/editor/FileSelectorActivity$g;->a:Landroid/widget/TextView;

    const v0, 0x7f09006f

    .line 5
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Ljoa/zipper/editor/FileSelectorActivity$g;->b:Landroid/widget/ImageView;

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v0}, Ljoa/zipper/editor/FileSelectorActivity;->l(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-nez v0, :cond_44

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    iget-object v1, p3, Ljoa/zipper/editor/FileSelectorActivity$g;->a:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-static {v0, v1}, Ljoa/zipper/editor/FileSelectorActivity;->a(Ljoa/zipper/editor/FileSelectorActivity;Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;

    .line 8
    :cond_44
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_4e

    .line 9
    :cond_48
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljoa/zipper/editor/FileSelectorActivity$g;

    .line 10
    :goto_4e
    iget-object v0, p3, Ljoa/zipper/editor/FileSelectorActivity$g;->a:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v1}, Ljoa/zipper/editor/FileSelectorActivity;->l(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 11
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/FileSelectorActivity$e;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    if-eqz p1, :cond_ae

    .line 12
    iget-object v0, p3, Ljoa/zipper/editor/FileSelectorActivity$g;->a:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v0}, Ljoa/zipper/editor/FileSelectorActivity;->m(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_91

    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v0}, Ljoa/zipper/editor/FileSelectorActivity;->m(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    .line 14
    iget-object v0, p3, Ljoa/zipper/editor/FileSelectorActivity$g;->a:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {v1}, Ljoa/zipper/editor/FileSelectorActivity;->n(Ljoa/zipper/editor/FileSelectorActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 15
    :cond_91
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_a3

    .line 16
    iget-object p1, p3, Ljoa/zipper/editor/FileSelectorActivity$g;->b:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p3}, Ljoa/zipper/editor/FileSelectorActivity;->o(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_ae

    .line 17
    :cond_a3
    iget-object p1, p3, Ljoa/zipper/editor/FileSelectorActivity$g;->b:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/FileSelectorActivity$e;->b:Ljoa/zipper/editor/FileSelectorActivity;

    invoke-static {p3}, Ljoa/zipper/editor/FileSelectorActivity;->c(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_ae
    :goto_ae
    return-object p2
.end method
