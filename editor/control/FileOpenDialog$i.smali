.class Ljoa/zipper/editor/control/FileOpenDialog$i;
.super Ljoa/zipper/editor/control/FileOpenDialog$g;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/FileOpenDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "i"
.end annotation


# instance fields
.field private e:Landroid/widget/ImageView;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/widget/TextView;

.field final synthetic i:Ljoa/zipper/editor/control/FileOpenDialog;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/io/File;)V
    .registers 10

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/control/FileOpenDialog$g;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljoa/zipper/editor/control/FileOpenDialog$a;)V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->d:Z

    .line 3
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x96

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->b:Ljava/util/ArrayList;

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showDirectory( "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " )"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BrowserDialog"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    iput-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->c:Ljava/io/File;

    .line 7
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_51

    .line 8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Attepted traversing to non-existing path: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 9
    :cond_51
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->c:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_6e

    .line 10
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Attempted traversing to non-directory path: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 11
    :cond_6e
    iget-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->c:Ljava/io/File;

    invoke-static {p1, p2}, Ljoa/zipper/editor/control/FileOpenDialog;->c(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/io/File;)Z

    move-result p2

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    if-ne p2, v0, :cond_8e

    .line 12
    iget-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    new-instance v6, Lj/b/a/a/b;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->c:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, ".."

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lj/b/a/a/b;-><init>(Ljava/io/File;IIZLjava/lang/String;)V

    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 13
    :cond_8e
    new-instance p2, Ljoa/zipper/editor/control/FileOpenDialog$j;

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->e(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/ListView;

    move-result-object v0

    invoke-direct {p2, p1, v0, p0}, Ljoa/zipper/editor/control/FileOpenDialog$j;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;Landroid/widget/ListView;Ljoa/zipper/editor/control/FileOpenDialog$g;)V

    invoke-virtual {p2}, Ljoa/zipper/editor/control/FileOpenDialog$j;->a()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->d:Z

    return-void
.end method

.method public getCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_13

    if-ltz p1, :cond_13

    .line 2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_13

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_13
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 10

    const/4 v0, 0x0

    if-nez p2, :cond_13

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p2}, Ljoa/zipper/editor/control/FileOpenDialog;->f(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0c0036

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    goto :goto_15

    .line 2
    :cond_13
    check-cast p2, Landroid/widget/RelativeLayout;

    .line 3
    :goto_15
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog$i;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj/b/a/a/b;

    if-eqz p1, :cond_1c8

    .line 4
    iget-boolean p3, p1, Lj/b/a/a/b;->a:Z

    if-nez p3, :cond_2a

    .line 5
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->d(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, p1}, Lj/b/a/d/c;->a(Landroid/content/Context;Lj/b/a/a/b;)V

    :cond_2a
    const p3, 0x7f09006f

    .line 6
    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    const p3, 0x7f090073

    .line 7
    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->f:Landroid/widget/TextView;

    const p3, 0x7f090071

    .line 8
    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->g:Landroid/widget/TextView;

    const p3, 0x7f090070

    .line 9
    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->h:Landroid/widget/TextView;

    .line 10
    iget-object p3, p1, Lj/b/a/a/b;->e:Ljava/lang/String;

    .line 11
    invoke-virtual {p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v2}, Ljoa/zipper/editor/control/FileOpenDialog;->B(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 12
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->g:Landroid/widget/TextView;

    const-string v3, "#323232"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 13
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v2}, Ljoa/zipper/editor/control/FileOpenDialog;->B(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v2

    const/16 v3, 0x21

    if-eqz v2, :cond_a5

    if-ltz v1, :cond_a5

    .line 14
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v2}, Ljoa/zipper/editor/control/FileOpenDialog;->B(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    .line 15
    new-instance v4, Landroid/text/SpannableStringBuilder;

    invoke-direct {v4, p3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 16
    new-instance p3, Landroid/text/style/BackgroundColorSpan;

    iget-object v5, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v5}, Ljoa/zipper/editor/control/FileOpenDialog;->g(Ljoa/zipper/editor/control/FileOpenDialog;)I

    move-result v5

    invoke-direct {p3, v5}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-virtual {v4, p3, v1, v2, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 17
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->g:Landroid/widget/TextView;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_aa

    .line 18
    :cond_a5
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->g:Landroid/widget/TextView;

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 19
    :goto_aa
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->h:Landroid/widget/TextView;

    const-string v1, "#a8a8a8"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 20
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->f:Landroid/widget/TextView;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 21
    iget p3, p1, Lj/b/a/a/b;->h:I

    const/4 v1, 0x1

    if-ne p3, v1, :cond_192

    .line 22
    iget p3, p1, Lj/b/a/a/b;->g:I

    and-int/lit16 v1, p3, 0xf0

    const/16 v2, 0x20

    if-ne p3, v2, :cond_d8

    .line 23
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->h(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_179

    :cond_d8
    const/16 v2, 0x10

    if-ne v1, v2, :cond_e9

    .line 24
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->i(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_179

    :cond_e9
    const/16 v2, 0x30

    if-ne v1, v2, :cond_fa

    .line 25
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->j(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_179

    :cond_fa
    const/16 v2, 0x40

    if-ne v1, v2, :cond_10b

    .line 26
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->k(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_179

    :cond_10b
    const/16 v2, 0x50

    if-eq v1, v2, :cond_16e

    const/16 v2, 0x80

    if-ne v1, v2, :cond_114

    goto :goto_16e

    :cond_114
    const/16 v2, 0x60

    if-ne v1, v2, :cond_124

    .line 27
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->m(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_179

    :cond_124
    if-ne p3, v3, :cond_132

    .line 28
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->n(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_179

    :cond_132
    const/16 v1, 0x23

    if-ne p3, v1, :cond_142

    .line 29
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->o(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_179

    :cond_142
    const/16 v1, 0x24

    if-ne p3, v1, :cond_152

    .line 30
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->p(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_179

    :cond_152
    const/16 v1, 0x71

    if-ne p3, v1, :cond_162

    .line 31
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->q(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_179

    .line 32
    :cond_162
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->r(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_179

    .line 33
    :cond_16e
    :goto_16e
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->l(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 34
    :goto_179
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->f:Landroid/widget/TextView;

    iget-object v1, p1, Lj/b/a/a/b;->d:Ljava/lang/String;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 35
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->f:Landroid/widget/TextView;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 36
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->h:Landroid/widget/TextView;

    iget-object p1, p1, Lj/b/a/a/b;->c:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->h:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1c8

    :cond_192
    const/4 v1, 0x2

    const/4 v2, 0x4

    if-ne p3, v1, :cond_1b3

    .line 38
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->t(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 39
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->h:Landroid/widget/TextView;

    iget-object p1, p1, Lj/b/a/a/b;->c:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->h:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 41
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->f:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1c8

    .line 42
    :cond_1b3
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->i:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->u(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 43
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->f:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 44
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$i;->h:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1c8
    :goto_1c8
    return-object p2
.end method
