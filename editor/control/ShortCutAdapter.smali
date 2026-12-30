.class public Ljoa/zipper/editor/control/ShortCutAdapter;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"

# interfaces
.implements Landroid/widget/SpinnerAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/control/ShortCutAdapter$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/view/LayoutInflater;

.field private c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/q/f;",
            ">;"
        }
    .end annotation
.end field

.field private d:I

.field private e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->d:I

    .line 4
    iput-boolean v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->e:Z

    .line 5
    iput-object p1, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->a:Landroid/content/Context;

    const-string v0, "layout_inflater"

    .line 6
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->b:Landroid/view/LayoutInflater;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IZ)V
    .registers 4

    .line 7
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/ShortCutAdapter;-><init>(Landroid/content/Context;)V

    .line 8
    iput p2, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->d:I

    .line 9
    iput-boolean p3, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->e:Z

    return-void
.end method


# virtual methods
.method public a()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/q/f;",
            ">;"
        }
    .end annotation

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->c:Ljava/util/ArrayList;

    return-object v0
.end method

.method public a(Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/q/f;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 3
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public a(Ljoa/zipper/editor/q/f;)V
    .registers 3

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public getCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    if-nez p2, :cond_4c

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->b:Landroid/view/LayoutInflater;

    const v0, 0x7f0c0037

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 2
    new-instance p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;

    invoke-direct {p3, p0}, Ljoa/zipper/editor/control/ShortCutAdapter$a;-><init>(Ljoa/zipper/editor/control/ShortCutAdapter;)V

    const v0, 0x7f09008d

    .line 3
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;->a:Landroid/widget/ImageView;

    const v0, 0x7f0900d5

    .line 4
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;->b:Landroid/widget/TextView;

    const v0, 0x7f0900ea

    .line 5
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;->c:Landroid/widget/TextView;

    const v0, 0x7f09005e

    .line 6
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;->d:Landroid/view/View;

    .line 7
    iget-boolean v2, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->e:Z

    if-eqz v2, :cond_43

    .line 8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_48

    :cond_43
    const/16 v1, 0x8

    .line 9
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 10
    :goto_48
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_52

    .line 11
    :cond_4c
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;

    .line 12
    :goto_52
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/ShortCutAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/f;

    if-eqz p1, :cond_7b

    if-eqz p3, :cond_7b

    .line 13
    iget-object v0, p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p1, Ljoa/zipper/editor/q/f;->e:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 14
    iget-object v0, p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;->b:Landroid/widget/TextView;

    iget-object v1, p1, Ljoa/zipper/editor/q/f;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 15
    iget-object p3, p3, Ljoa/zipper/editor/control/ShortCutAdapter$a;->c:Landroid/widget/TextView;

    iget-object p1, p1, Ljoa/zipper/editor/q/f;->b:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7b
    return-object p2
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    if-ltz p1, :cond_11

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_11

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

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
    .registers 6

    if-nez p2, :cond_17

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->b:Landroid/view/LayoutInflater;

    const v0, 0x1090008

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 2
    iget p3, p0, Ljoa/zipper/editor/control/ShortCutAdapter;->d:I

    const/4 v0, 0x1

    if-le p3, v0, :cond_19

    .line 3
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    goto :goto_19

    .line 4
    :cond_17
    check-cast p2, Landroid/widget/TextView;

    .line 5
    :cond_19
    :goto_19
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/ShortCutAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/f;

    if-eqz p1, :cond_26

    .line 6
    iget-object p1, p1, Ljoa/zipper/editor/q/f;->b:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_26
    return-object p2
.end method
