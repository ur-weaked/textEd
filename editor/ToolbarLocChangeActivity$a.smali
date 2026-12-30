.class Ljoa/zipper/editor/ToolbarLocChangeActivity$a;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/ToolbarLocChangeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/ToolbarLocChangeActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/ToolbarLocChangeActivity;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->a:Ljoa/zipper/editor/ToolbarLocChangeActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->a:Ljoa/zipper/editor/ToolbarLocChangeActivity;

    invoke-static {v0}, Ljoa/zipper/editor/ToolbarLocChangeActivity;->a(Ljoa/zipper/editor/ToolbarLocChangeActivity;)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    if-ltz p1, :cond_19

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->a:Ljoa/zipper/editor/ToolbarLocChangeActivity;

    invoke-static {v0}, Ljoa/zipper/editor/ToolbarLocChangeActivity;->a(Ljoa/zipper/editor/ToolbarLocChangeActivity;)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge p1, v0, :cond_19

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->a:Ljoa/zipper/editor/ToolbarLocChangeActivity;

    invoke-static {v0}, Ljoa/zipper/editor/ToolbarLocChangeActivity;->a(Ljoa/zipper/editor/ToolbarLocChangeActivity;)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_19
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

    if-nez p2, :cond_4c

    .line 1
    iget-object p2, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->a:Ljoa/zipper/editor/ToolbarLocChangeActivity;

    invoke-static {p2}, Ljoa/zipper/editor/ToolbarLocChangeActivity;->b(Ljoa/zipper/editor/ToolbarLocChangeActivity;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0063

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 2
    new-instance p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;

    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->a:Ljoa/zipper/editor/ToolbarLocChangeActivity;

    invoke-direct {p3, v0}, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;-><init>(Ljoa/zipper/editor/ToolbarLocChangeActivity;)V

    const v0, 0x7f090163

    .line 3
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->a:Landroid/widget/ImageView;

    const v0, 0x7f090164

    .line 4
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->b:Landroid/widget/TextView;

    const v0, 0x7f090165

    .line 5
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->c:Landroid/widget/TextView;

    const v0, 0x7f090161

    .line 6
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->d:Landroid/widget/CheckBox;

    .line 7
    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 8
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->setTag(Ljava/lang/Object;)V

    goto :goto_54

    .line 9
    :cond_4c
    check-cast p2, Landroid/view/ViewGroup;

    .line 10
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;

    .line 11
    :goto_54
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/b;

    if-eqz p1, :cond_92

    .line 12
    iget-boolean v0, p1, Ljoa/zipper/editor/q/b;->h:Z

    if-eqz v0, :cond_67

    const v0, 0x7f0801a2

    .line 13
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setBackgroundResource(I)V

    goto :goto_6d

    :cond_67
    const v0, 0x7f0801a1

    .line 14
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setBackgroundResource(I)V

    .line 15
    :goto_6d
    iget-object v0, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->a:Landroid/widget/ImageView;

    iget v1, p1, Ljoa/zipper/editor/q/b;->g:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 16
    iget-object v0, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->b:Landroid/widget/TextView;

    iget-object v1, p1, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 17
    iget-object v0, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->c:Landroid/widget/TextView;

    iget v1, p1, Ljoa/zipper/editor/q/b;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 18
    iget-object v0, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->d:Landroid/widget/CheckBox;

    iget-boolean v1, p1, Ljoa/zipper/editor/q/b;->c:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 19
    iget-object p3, p3, Ljoa/zipper/editor/ToolbarLocChangeActivity$b;->d:Landroid/widget/CheckBox;

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    :cond_92
    return-object p2
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f090161

    if-eq v0, v1, :cond_a

    goto :goto_1e

    .line 2
    :cond_a
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 3
    instance-of v1, v0, Ljoa/zipper/editor/q/b;

    if-eqz v1, :cond_1e

    .line 4
    check-cast v0, Ljoa/zipper/editor/q/b;

    .line 5
    check-cast p1, Landroid/widget/CheckBox;

    .line 6
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Ljoa/zipper/editor/q/b;->c:Z

    :cond_1e
    :goto_1e
    return-void
.end method
