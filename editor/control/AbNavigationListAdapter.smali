.class public Ljoa/zipper/editor/control/AbNavigationListAdapter;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/control/AbNavigationListAdapter$b;
    }
.end annotation


# instance fields
.field private a:[Landroid/graphics/drawable/Drawable;

.field private b:[Ljava/lang/String;

.field private c:Landroid/view/LayoutInflater;


# virtual methods
.method public getCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/AbNavigationListAdapter;->b:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    if-nez p2, :cond_2c

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/control/AbNavigationListAdapter;->c:Landroid/view/LayoutInflater;

    const v0, 0x7f0c0001

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 2
    new-instance p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;

    const/4 v0, 0x0

    invoke-direct {p3, p0, v0}, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;-><init>(Ljoa/zipper/editor/control/AbNavigationListAdapter;Ljoa/zipper/editor/control/AbNavigationListAdapter$a;)V

    const v0, 0x7f09008c

    .line 3
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;->a:Landroid/widget/ImageView;

    const v0, 0x7f09015c

    .line 4
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;->b:Landroid/widget/TextView;

    .line 5
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_32

    .line 6
    :cond_2c
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;

    .line 7
    :goto_32
    iget-object v0, p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;->b:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/AbNavigationListAdapter;->b:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    iget-object p3, p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Ljoa/zipper/editor/control/AbNavigationListAdapter;->a:[Landroid/graphics/drawable/Drawable;

    aget-object p1, v0, p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object p2
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/AbNavigationListAdapter;->b:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    if-nez p2, :cond_2c

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/control/AbNavigationListAdapter;->c:Landroid/view/LayoutInflater;

    const v0, 0x7f0c0002

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 2
    new-instance p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;

    const/4 v0, 0x0

    invoke-direct {p3, p0, v0}, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;-><init>(Ljoa/zipper/editor/control/AbNavigationListAdapter;Ljoa/zipper/editor/control/AbNavigationListAdapter$a;)V

    const v0, 0x7f09008c

    .line 3
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;->a:Landroid/widget/ImageView;

    const v0, 0x7f09015c

    .line 4
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;->b:Landroid/widget/TextView;

    .line 5
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_32

    .line 6
    :cond_2c
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;

    .line 7
    :goto_32
    iget-object v0, p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;->b:Landroid/widget/TextView;

    iget-object v1, p0, Ljoa/zipper/editor/control/AbNavigationListAdapter;->b:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    iget-object p3, p3, Ljoa/zipper/editor/control/AbNavigationListAdapter$b;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Ljoa/zipper/editor/control/AbNavigationListAdapter;->a:[Landroid/graphics/drawable/Drawable;

    aget-object p1, v0, p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object p2
.end method
