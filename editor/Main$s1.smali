.class Ljoa/zipper/editor/Main$s1;
.super Landroidx/appcompat/app/ActionBarDrawerToggle;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;II)V
    .registers 6

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$s1;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0, p2, p3, p4, p5}, Landroidx/appcompat/app/ActionBarDrawerToggle;-><init>(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;II)V

    return-void
.end method


# virtual methods
.method public onDrawerClosed(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$s1;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    iget-object v0, p0, Ljoa/zipper/editor/Main$s1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->e(Ljoa/zipper/editor/Main;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/Main$s1;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->invalidateOptionsMenu()V

    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$s1;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    iget-object v0, p0, Ljoa/zipper/editor/Main$s1;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->f(Ljoa/zipper/editor/Main;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/Main$s1;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->invalidateOptionsMenu()V

    return-void
.end method
