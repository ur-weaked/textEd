.class Ljoa/zipper/editor/Main$g0;
.super Ljoa/zipper/editor/Main$v1;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field a:[Ljava/lang/String;

.field b:[Ljava/lang/String;

.field final synthetic c:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$g0;->c:Ljoa/zipper/editor/Main;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main$v1;-><init>(Ljoa/zipper/editor/Main;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$g0;->c:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object p1

    iget-object v0, p0, Ljoa/zipper/editor/Main$g0;->a:[Ljava/lang/String;

    aget-object p2, v0, p2

    const-string v0, "*"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    return-void
.end method

.method public run()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$g0;->c:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f030000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/Main$g0;->a:[Ljava/lang/String;

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main$g0;->c:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/Main$g0;->b:[Ljava/lang/String;

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main$g0;->c:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v2

    iget-object v2, v2, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Lj/b/a/d/a;->a(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/CharSequence;

    move-result-object v0

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/Main$g0;->c:Ljoa/zipper/editor/Main;

    const v2, 0x7f0e0038

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0, p0}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method
