.class Ljoa/zipper/editor/control/FileOpenDialog$h;
.super Ljoa/zipper/editor/control/FileOpenDialog$g;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/control/FileOpenDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "h"
.end annotation


# instance fields
.field private e:Landroid/widget/ImageView;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/ImageView;

.field final synthetic h:Ljoa/zipper/editor/control/FileOpenDialog;


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/io/File;)V
    .registers 10

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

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

    invoke-static {p1}, Ljoa/zipper/editor/control/FileOpenDialog;->v(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/GridView;

    move-result-object v0

    invoke-direct {p2, p1, v0, p0}, Ljoa/zipper/editor/control/FileOpenDialog$j;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;Landroid/widget/GridView;Ljoa/zipper/editor/control/FileOpenDialog$g;)V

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
    .registers 9

    if-nez p2, :cond_13

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p2}, Ljoa/zipper/editor/control/FileOpenDialog;->f(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0035

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    goto :goto_15

    .line 2
    :cond_13
    check-cast p2, Landroid/widget/RelativeLayout;

    .line 3
    :goto_15
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog$h;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj/b/a/a/b;

    if-eqz p1, :cond_17d

    .line 4
    iget-boolean p3, p1, Lj/b/a/a/b;->a:Z

    if-nez p3, :cond_2a

    .line 5
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->d(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, p1}, Lj/b/a/d/c;->a(Landroid/content/Context;Lj/b/a/a/b;)V

    :cond_2a
    const p3, 0x7f09007b

    .line 6
    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    const p3, 0x7f09007d

    .line 7
    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->f:Landroid/widget/TextView;

    const p3, 0x7f090072

    .line 8
    invoke-virtual {p2, p3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->g:Landroid/widget/ImageView;

    .line 9
    iget-object p3, p1, Lj/b/a/a/b;->e:Ljava/lang/String;

    .line 10
    invoke-virtual {p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->B(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->f:Landroid/widget/TextView;

    const-string v2, "#323232"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->B(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x21

    if-eqz v1, :cond_9a

    if-ltz v0, :cond_9a

    .line 13
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v1}, Ljoa/zipper/editor/control/FileOpenDialog;->B(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v0

    .line 14
    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-direct {v3, p3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 15
    new-instance p3, Landroid/text/style/BackgroundColorSpan;

    iget-object v4, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {v4}, Ljoa/zipper/editor/control/FileOpenDialog;->g(Ljoa/zipper/editor/control/FileOpenDialog;)I

    move-result v4

    invoke-direct {p3, v4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-virtual {v3, p3, v0, v1, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 16
    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->f:Landroid/widget/TextView;

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9f

    .line 17
    :cond_9a
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->f:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 18
    :goto_9f
    iget p3, p1, Lj/b/a/a/b;->h:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_15c

    .line 19
    iget p1, p1, Lj/b/a/a/b;->g:I

    and-int/lit16 p3, p1, 0xf0

    const/16 v0, 0x20

    if-ne p1, v0, :cond_b9

    .line 20
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->h(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_176

    :cond_b9
    const/16 v0, 0x10

    if-ne p3, v0, :cond_ca

    .line 21
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->i(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_176

    :cond_ca
    const/16 v0, 0x30

    if-ne p3, v0, :cond_db

    .line 22
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->j(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_176

    :cond_db
    const/16 v0, 0x40

    if-ne p3, v0, :cond_ec

    .line 23
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->k(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_176

    :cond_ec
    const/16 v0, 0x50

    if-eq p3, v0, :cond_150

    const/16 v0, 0x80

    if-ne p3, v0, :cond_f5

    goto :goto_150

    :cond_f5
    const/16 v0, 0x60

    if-ne p3, v0, :cond_106

    .line 24
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->m(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_176

    :cond_106
    if-ne p1, v2, :cond_114

    .line 25
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->n(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_176

    :cond_114
    const/16 p3, 0x23

    if-ne p1, p3, :cond_124

    .line 26
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->o(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_176

    :cond_124
    const/16 p3, 0x24

    if-ne p1, p3, :cond_134

    .line 27
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->p(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_176

    :cond_134
    const/16 p3, 0x71

    if-ne p1, p3, :cond_144

    .line 28
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->q(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_176

    .line 29
    :cond_144
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->r(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_176

    .line 30
    :cond_150
    :goto_150
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->l(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_176

    :cond_15c
    const/4 p1, 0x2

    if-ne p3, p1, :cond_16b

    .line 31
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->t(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_176

    .line 32
    :cond_16b
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->e:Landroid/widget/ImageView;

    iget-object p3, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->h:Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-static {p3}, Ljoa/zipper/editor/control/FileOpenDialog;->u(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 33
    :goto_176
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog$h;->g:Landroid/widget/ImageView;

    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_17d
    return-object p2
.end method
