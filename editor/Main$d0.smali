.class Ljoa/zipper/editor/Main$d0;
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
.field a:[Ljava/io/File;

.field final synthetic b:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$d0;->b:Ljoa/zipper/editor/Main;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main$v1;-><init>(Ljoa/zipper/editor/Main;)V

    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/Main$d0;->a:[Ljava/io/File;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main$d0;->a:[Ljava/io/File;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 2
    iget-object p2, p0, Ljoa/zipper/editor/Main$d0;->b:Ljoa/zipper/editor/Main;

    invoke-static {p2}, Ljoa/zipper/editor/Main;->t(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljoa/zipper/editor/Main$d0$c;

    invoke-direct {v2, p0, p1}, Ljoa/zipper/editor/Main$d0$c;-><init>(Ljoa/zipper/editor/Main$d0;Ljava/lang/CharSequence;)V

    invoke-static {p2, v0, v1, v2}, Ljoa/zipper/editor/Main;->a(Ljoa/zipper/editor/Main;Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V

    return-void
.end method

.method public run()V
    .registers 6

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$d0;->b:Ljoa/zipper/editor/Main;

    invoke-virtual {v0}, Ljoa/zipper/editor/Main;->i()[Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/Main$d0;->a:[Ljava/io/File;

    if-eqz v0, :cond_60

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main$d0;->a:[Ljava/io/File;

    array-length v1, v1

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_34

    .line 4
    new-instance v3, Ljoa/zipper/editor/q/e;

    invoke-direct {v3}, Ljoa/zipper/editor/q/e;-><init>()V

    .line 5
    iget-object v4, p0, Ljoa/zipper/editor/Main$d0;->a:[Ljava/io/File;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ljoa/zipper/editor/q/e;->a:Ljava/lang/String;

    .line 6
    iget-object v4, p0, Ljoa/zipper/editor/Main$d0;->a:[Ljava/io/File;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Ljoa/zipper/editor/q/e;->b:Ljava/lang/String;

    .line 7
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 8
    :cond_34
    new-instance v1, Ljoa/zipper/editor/control/SkinSelectListDialog;

    iget-object v2, p0, Ljoa/zipper/editor/Main$d0;->b:Ljoa/zipper/editor/Main;

    invoke-direct {v1, v2}, Ljoa/zipper/editor/control/SkinSelectListDialog;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Ljoa/zipper/editor/Main$d0;->b:Ljoa/zipper/editor/Main;

    const v3, 0x7f0e007c

    .line 9
    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/control/SkinSelectListDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSelectListDialog;

    const/4 v2, 0x1

    .line 10
    invoke-virtual {v1, v2}, Ljoa/zipper/editor/control/SkinSelectListDialog;->a(Z)Ljoa/zipper/editor/control/SkinSelectListDialog;

    new-instance v2, Ljoa/zipper/editor/Main$d0$b;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/Main$d0$b;-><init>(Ljoa/zipper/editor/Main$d0;)V

    .line 11
    invoke-virtual {v1, v0, v2}, Ljoa/zipper/editor/control/SkinSelectListDialog;->a(Ljava/util/ArrayList;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSelectListDialog;

    const/high16 v0, 0x1040000

    new-instance v2, Ljoa/zipper/editor/Main$d0$a;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/Main$d0$a;-><init>(Ljoa/zipper/editor/Main$d0;)V

    .line 12
    invoke-virtual {v1, v0, v2}, Ljoa/zipper/editor/control/SkinSelectListDialog;->a(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSelectListDialog;

    .line 13
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    :cond_60
    return-void
.end method
