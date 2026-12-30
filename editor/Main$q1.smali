.class Ljoa/zipper/editor/Main$q1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/appcompat/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->A()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    const v1, 0x7f040161

    invoke-static {v1, v0}, Ljoa/zipper/editor/v/g;->a(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 2
    new-instance v1, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    iget-object v2, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    invoke-direct {v1, v2}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;-><init>(Landroid/content/Context;)V

    if-eqz v0, :cond_1b

    .line 3
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x10

    if-lt v2, v3, :cond_1b

    .line 4
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5
    :cond_1b
    invoke-virtual {v1, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 6
    sget-object p3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, p3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7
    new-instance p3, Ljoa/zipper/editor/Main$q1$a;

    invoke-direct {p3, p0, p1, p2}, Ljoa/zipper/editor/Main$q1$a;-><init>(Ljoa/zipper/editor/Main$q1;Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)V

    invoke-virtual {v1, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 8
    new-instance p1, Ljoa/zipper/editor/Main$q1$b;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/Main$q1$b;-><init>(Ljoa/zipper/editor/Main$q1;)V

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-static {p1, p2}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    .line 10
    invoke-virtual {v1, p1, p1, p1, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    return-object v1
.end method


# virtual methods
.method public onActionItemClicked(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;)Z
    .registers 4

    .line 1
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_22

    :pswitch_9
    goto :goto_21

    .line 2
    :pswitch_a
    iget-object p1, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, v0, p2}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;ZZ)V

    goto :goto_21

    .line 3
    :pswitch_10
    iget-object p1, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, v0, v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;ZZ)V

    goto :goto_21

    .line 4
    :pswitch_16
    iget-object p1, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, p2, p2}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;ZZ)V

    goto :goto_21

    .line 5
    :pswitch_1c
    iget-object p1, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1, p2, v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;ZZ)V

    :goto_21
    return v0

    :pswitch_data_22
    .packed-switch 0x7f0900bf
        :pswitch_1c
        :pswitch_16
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_10
        :pswitch_a
    .end packed-switch
.end method

.method public onCreateActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .registers 7

    .line 1
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/high16 v1, 0x7f0d0000

    .line 2
    invoke-virtual {v0, v1, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->M(Ljoa/zipper/editor/Main;)Z

    move-result v0

    if-eqz v0, :cond_4f

    const v0, 0x7f0900bf

    .line 4
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x7f0800d2

    .line 5
    invoke-direct {p0, p1, v0, v1}, Ljoa/zipper/editor/Main$q1;->a(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    move-result-object v2

    .line 6
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setActionView(Landroid/view/View;)Landroid/view/MenuItem;

    const v0, 0x7f0900c0

    .line 7
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const v2, 0x7f0800d3

    .line 8
    invoke-direct {p0, p1, v0, v2}, Ljoa/zipper/editor/Main$q1;->a(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    move-result-object v3

    .line 9
    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setActionView(Landroid/view/View;)Landroid/view/MenuItem;

    const v0, 0x7f0900c4

    .line 10
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 11
    invoke-direct {p0, p1, v0, v1}, Ljoa/zipper/editor/Main$q1;->a(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    move-result-object v1

    .line 12
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setActionView(Landroid/view/View;)Landroid/view/MenuItem;

    const v0, 0x7f0900c5

    .line 13
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p2

    .line 14
    invoke-direct {p0, p1, p2, v2}, Ljoa/zipper/editor/Main$q1;->a(Landroidx/appcompat/view/ActionMode;Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    move-result-object p1

    .line 15
    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setActionView(Landroid/view/View;)Landroid/view/MenuItem;

    :cond_4f
    const/4 p1, 0x1

    return p1
.end method

.method public onDestroyActionMode(Landroidx/appcompat/view/ActionMode;)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$q1;->a:Ljoa/zipper/editor/Main;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Landroidx/appcompat/view/ActionMode;)Landroidx/appcompat/view/ActionMode;

    return-void
.end method

.method public onPrepareActionMode(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method
