.class public Ljoa/zipper/editor/control/FileOpenDialog;
.super Landroid/app/Dialog;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/control/FileOpenDialog$l;,
        Ljoa/zipper/editor/control/FileOpenDialog$m;,
        Ljoa/zipper/editor/control/FileOpenDialog$k;,
        Ljoa/zipper/editor/control/FileOpenDialog$j;,
        Ljoa/zipper/editor/control/FileOpenDialog$h;,
        Ljoa/zipper/editor/control/FileOpenDialog$i;,
        Ljoa/zipper/editor/control/FileOpenDialog$g;
    }
.end annotation


# instance fields
.field private A:I

.field private B:Ljava/lang/String;

.field private C:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private D:I

.field private E:[Ljava/lang/String;

.field private F:[Ljava/lang/String;

.field private G:Landroid/graphics/drawable/BitmapDrawable;

.field private H:Landroid/graphics/drawable/BitmapDrawable;

.field private I:Landroid/graphics/drawable/BitmapDrawable;

.field private J:Landroid/graphics/drawable/BitmapDrawable;

.field private K:Landroid/graphics/drawable/BitmapDrawable;

.field private L:Landroid/graphics/drawable/BitmapDrawable;

.field private M:Landroid/graphics/drawable/BitmapDrawable;

.field private N:Landroid/graphics/drawable/BitmapDrawable;

.field private O:Landroid/graphics/drawable/BitmapDrawable;

.field private P:Landroid/graphics/drawable/BitmapDrawable;

.field private Q:Landroid/graphics/drawable/BitmapDrawable;

.field private R:Landroid/graphics/drawable/BitmapDrawable;

.field private S:Landroid/graphics/drawable/BitmapDrawable;

.field private T:I

.field private U:Ljoa/zipper/editor/control/FileOpenDialog$k;

.field private V:Ljoa/zipper/editor/control/FileOpenDialog$m;

.field private a:Lj/b/a/a/d/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj/b/a/a/d/a<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/widget/Button;

.field private c:Landroid/widget/Button;

.field private d:Landroid/widget/ImageButton;

.field private e:Landroid/widget/ImageButton;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/Spinner;

.field private h:Landroid/widget/ListView;

.field private i:Landroid/widget/GridView;

.field private j:Landroid/widget/Spinner;

.field private k:Ljoa/zipper/editor/control/ShortCutAdapter;

.field private l:Landroid/widget/EditText;

.field private m:Landroid/widget/ImageView;

.field private n:Ljava/io/File;

.field private o:Ljava/io/File;

.field private p:Ljava/lang/String;

.field private q:Z

.field private r:Ljava/lang/String;

.field private s:Z

.field private t:Ljava/lang/String;

.field private u:Ljoa/zipper/editor/control/FileOpenDialog$l;

.field private v:Z

.field private w:Landroid/content/Context;

.field private x:Ljoa/zipper/editor/control/FileOpenDialog$i;

.field private y:Ljoa/zipper/editor/control/FileOpenDialog$h;

.field private z:Landroid/view/LayoutInflater;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->A:I

    const-string v0, ""

    .line 3
    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->B:Ljava/lang/String;

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    const v0, -0x1519ba

    .line 5
    iput v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->D:I

    const/16 v0, 0xe

    .line 6
    iput v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->T:I

    .line 7
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    .line 8
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->n:Ljava/io/File;

    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->s:Z

    const v0, 0x7f0e0105

    .line 10
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->t:Ljava/lang/String;

    return-void
.end method

.method static synthetic A(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$m;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->V:Ljoa/zipper/editor/control/FileOpenDialog$m;

    return-object p0
.end method

.method static synthetic B(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->B:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic C(Ljoa/zipper/editor/control/FileOpenDialog;)Ljava/util/ArrayList;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic D(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/Spinner;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    return-object p0
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileOpenDialog;I)I
    .registers 2

    .line 6
    iput p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->A:I

    return p1
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->n:Ljava/io/File;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 5
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->B:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileOpenDialog;Ljoa/zipper/editor/control/FileOpenDialog$m;)Ljoa/zipper/editor/control/FileOpenDialog$m;
    .registers 2

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->V:Ljoa/zipper/editor/control/FileOpenDialog$m;

    return-object p1
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLj/b/a/a/d/a;)Ljoa/zipper/editor/control/FileOpenDialog;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lj/b/a/a/d/a<",
            "[",
            "Ljava/lang/String;",
            ">;)",
            "Ljoa/zipper/editor/control/FileOpenDialog;"
        }
    .end annotation

    .line 7
    :try_start_0
    new-instance v0, Ljoa/zipper/editor/control/FileOpenDialog;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/FileOpenDialog;-><init>(Landroid/content/Context;)V

    .line 8
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/view/Window;->requestFeature(I)Z

    .line 9
    iput-object p2, v0, Ljoa/zipper/editor/control/FileOpenDialog;->p:Ljava/lang/String;

    .line 10
    iput-object p7, v0, Ljoa/zipper/editor/control/FileOpenDialog;->a:Lj/b/a/a/d/a;

    .line 11
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 12
    invoke-virtual {v0, p3}, Ljoa/zipper/editor/control/FileOpenDialog;->a(I)V

    .line 13
    iput-object p4, v0, Ljoa/zipper/editor/control/FileOpenDialog;->r:Ljava/lang/String;

    .line 14
    iput-boolean p6, v0, Ljoa/zipper/editor/control/FileOpenDialog;->s:Z

    .line 15
    iput-object p5, v0, Ljoa/zipper/editor/control/FileOpenDialog;->t:Ljava/lang/String;

    .line 16
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_20} :catch_21

    return-object v0

    :catch_21
    move-exception p1

    .line 17
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 18
    :try_start_25
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_40

    .line 19
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_3b} :catch_3c

    goto :goto_40

    :catch_3c
    move-exception p0

    .line 20
    invoke-static {p0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_40
    :goto_40
    const/4 p0, 0x0

    return-object p0
.end method

.method private a()V
    .registers 5

    .line 21
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->q:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->q:Z

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_36

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->i:Landroid/widget/GridView;

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setVisibility(I)V

    .line 23
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->h:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setVisibility(I)V

    .line 24
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->e:Landroid/widget/ImageButton;

    const v2, 0x7f080123

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 25
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->x:Ljoa/zipper/editor/control/FileOpenDialog$i;

    if-eqz v0, :cond_30

    .line 26
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    if-eqz v2, :cond_30

    iget-object v0, v0, Ljoa/zipper/editor/control/FileOpenDialog$g;->c:Ljava/io/File;

    if-eqz v0, :cond_30

    .line 27
    invoke-virtual {v2, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const/4 v1, 0x0

    :cond_30
    if-eqz v1, :cond_60

    .line 28
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog;->d()V

    goto :goto_60

    .line 29
    :cond_36
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->h:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 30
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->i:Landroid/widget/GridView;

    invoke-virtual {v0, v3}, Landroid/widget/GridView;->setVisibility(I)V

    .line 31
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->e:Landroid/widget/ImageButton;

    const v2, 0x7f080127

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 32
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->y:Ljoa/zipper/editor/control/FileOpenDialog$h;

    if-eqz v0, :cond_5b

    .line 33
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    if-eqz v2, :cond_5b

    iget-object v0, v0, Ljoa/zipper/editor/control/FileOpenDialog$g;->c:Ljava/io/File;

    if-eqz v0, :cond_5b

    .line 34
    invoke-virtual {v2, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    const/4 v1, 0x0

    :cond_5b
    if-eqz v1, :cond_60

    .line 35
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog;->d()V

    :cond_60
    :goto_60
    return-void
.end method

.method private a(Landroid/widget/Spinner;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 61
    :goto_1
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->E:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_15

    .line 62
    aget-object v1, v1, v0

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 63
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_15

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    :goto_15
    return-void
.end method

.method private a(Lj/b/a/a/b;)V
    .registers 6

    .line 64
    iget-object v0, p1, Lj/b/a/a/b;->b:Ljava/io/File;

    .line 65
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 66
    iget p1, p1, Lj/b/a/a/b;->h:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_11

    .line 67
    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/FileOpenDialog;->b(Ljava/io/File;)V

    goto :goto_4c

    :cond_11
    const/4 v2, 0x1

    if-ne p1, v2, :cond_4c

    .line 68
    iget p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->T:I

    and-int/2addr p1, v1

    if-ne p1, v1, :cond_4c

    new-array p1, v1, [Ljava/lang/String;

    .line 69
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->g:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    if-lez v1, :cond_2e

    .line 70
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->E:[Ljava/lang/String;

    iget-object v3, p0, Ljoa/zipper/editor/control/FileOpenDialog;->g:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    aget-object v1, v1, v3

    goto :goto_30

    :cond_2e
    const-string v1, ""

    :goto_30
    const/4 v3, 0x0

    .line 71
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v3

    aput-object v1, p1, v2

    .line 72
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->a:Lj/b/a/a/d/a;

    invoke-virtual {v0, p1}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 73
    :try_start_3e
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 74
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_47} :catch_48

    goto :goto_4c

    :catch_48
    move-exception p1

    .line 75
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_4c
    :goto_4c
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 10

    .line 37
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 38
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_94

    const/4 p1, -0x1

    const/4 v1, 0x0

    .line 39
    :goto_d
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v2}, Ljoa/zipper/editor/control/ShortCutAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_2e

    .line 40
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v2, v1}, Ljoa/zipper/editor/control/ShortCutAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljoa/zipper/editor/q/f;

    .line 41
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    iget-object v2, v2, Ljoa/zipper/editor/q/f;->b:Ljava/lang/String;

    invoke-static {v3, v2}, Ld/a/a;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2b

    move p1, v1

    goto :goto_2e

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_2e
    :goto_2e
    if-ltz p1, :cond_3f

    .line 42
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setTag(Ljava/lang/Object;)V

    .line 43
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_94

    .line 44
    :cond_3f
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {p1}, Ljoa/zipper/editor/control/ShortCutAdapter;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljoa/zipper/editor/control/ShortCutAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/f;

    .line 45
    iget-object v1, p1, Ljoa/zipper/editor/q/f;->d:Ljoa/zipper/editor/q/f$a;

    sget-object v2, Ljoa/zipper/editor/q/f$a;->f:Ljoa/zipper/editor/q/f$a;

    if-ne v1, v2, :cond_5c

    .line 46
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v1}, Ljoa/zipper/editor/control/ShortCutAdapter;->a()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 47
    :cond_5c
    new-instance p1, Ljoa/zipper/editor/q/f;

    sget-object v3, Ljoa/zipper/editor/q/f$a;->f:Ljoa/zipper/editor/q/f$a;

    .line 48
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f080148

    iget-object v7, p0, Ljoa/zipper/editor/control/FileOpenDialog;->n:Ljava/io/File;

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, Ljoa/zipper/editor/q/f;-><init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;ILjava/io/File;)V

    .line 49
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/ShortCutAdapter;->a(Ljoa/zipper/editor/q/f;)V

    .line 50
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/ShortCutAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setTag(Ljava/lang/Object;)V

    .line 51
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/ShortCutAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_94
    :goto_94
    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileOpenDialog;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog;->c()V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileOpenDialog;Lj/b/a/a/b;)V
    .registers 2

    .line 3
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Lj/b/a/a/b;)V

    return-void
.end method

.method private a(Ljava/io/File;)Z
    .registers 7

    .line 52
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    return v2

    .line 54
    :cond_c
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->n:Ljava/io/File;

    const/4 v3, 0x1

    if-eqz v1, :cond_18

    .line 55
    invoke-virtual {p1, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_52

    return v3

    .line 56
    :cond_18
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v1, "/mnt/"

    .line 57
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v1, 0x4

    .line 58
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3d

    .line 59
    :cond_2e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 60
    :goto_3d
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_53

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_53

    const-string p1, "//"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_52

    goto :goto_53

    :cond_52
    return v2

    :cond_53
    :goto_53
    return v3
.end method

.method static synthetic b(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$i;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->x:Ljoa/zipper/editor/control/FileOpenDialog$i;

    return-object p0
.end method

.method private b()V
    .registers 8

    .line 3
    new-instance v0, Ljoa/zipper/editor/control/ShortCutAdapter;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Ljoa/zipper/editor/control/ShortCutAdapter;-><init>(Landroid/content/Context;IZ)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 7
    new-instance v2, Ljoa/zipper/editor/q/f;

    sget-object v3, Ljoa/zipper/editor/q/f$a;->a:Ljoa/zipper/editor/q/f$a;

    .line 8
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f08017f

    invoke-direct {v2, v3, v4, v5, v6}, Ljoa/zipper/editor/q/f;-><init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;I)V

    .line 9
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 10
    sget-object v2, Lj/b/a/b/a;->e:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lez v2, :cond_6a

    .line 11
    sget-object v2, Lj/b/a/b/a;->e:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3c
    :goto_3c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 12
    invoke-static {v3, v1}, Ld/a/a;->a(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_4f

    goto :goto_3c

    .line 13
    :cond_4f
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 14
    new-instance v1, Ljoa/zipper/editor/q/f;

    sget-object v2, Ljoa/zipper/editor/q/f$a;->b:Ljoa/zipper/editor/q/f$a;

    .line 15
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const v5, 0x7f080170

    invoke-direct {v1, v2, v4, v3, v5}, Ljoa/zipper/editor/q/f;-><init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;I)V

    .line 16
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17
    :cond_6a
    new-instance v1, Ljava/io/File;

    const-string v2, "/"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 18
    new-instance v2, Ljoa/zipper/editor/q/f;

    sget-object v3, Ljoa/zipper/editor/q/f$a;->d:Ljoa/zipper/editor/q/f$a;

    .line 19
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const v4, 0x7f0800de

    const-string v5, "Root"

    invoke-direct {v2, v3, v5, v1, v4}, Ljoa/zipper/editor/q/f;-><init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;I)V

    .line 20
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/control/ShortCutAdapter;->a(Ljava/util/ArrayList;)V

    .line 22
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_95

    .line 23
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 24
    :cond_95
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 25
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    new-instance v1, Ljoa/zipper/editor/control/FileOpenDialog$f;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/FileOpenDialog$f;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private b(Ljava/io/File;)V
    .registers 3

    .line 26
    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    .line 27
    iget-boolean p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->q:Z

    if-eqz p1, :cond_1c

    .line 28
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->x:Ljoa/zipper/editor/control/FileOpenDialog$i;

    if-eqz p1, :cond_d

    .line 29
    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileOpenDialog$i;->a()V

    .line 30
    :cond_d
    new-instance p1, Ljoa/zipper/editor/control/FileOpenDialog$i;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-direct {p1, p0, v0}, Ljoa/zipper/editor/control/FileOpenDialog$i;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/io/File;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->x:Ljoa/zipper/editor/control/FileOpenDialog$i;

    .line 31
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->h:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_31

    .line 32
    :cond_1c
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->y:Ljoa/zipper/editor/control/FileOpenDialog$h;

    if-eqz p1, :cond_23

    .line 33
    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileOpenDialog$h;->a()V

    .line 34
    :cond_23
    new-instance p1, Ljoa/zipper/editor/control/FileOpenDialog$h;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-direct {p1, p0, v0}, Ljoa/zipper/editor/control/FileOpenDialog$h;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/io/File;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->y:Ljoa/zipper/editor/control/FileOpenDialog$h;

    .line 35
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->i:Landroid/widget/GridView;

    invoke-virtual {v0, p1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 36
    :goto_31
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/io/File;)V
    .registers 2

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog;->b(Ljava/io/File;)V

    return-void
.end method

.method static synthetic c(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/ShortCutAdapter;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->k:Ljoa/zipper/editor/control/ShortCutAdapter;

    return-object p0
.end method

.method private c()V
    .registers 5

    .line 3
    invoke-static {}, Lj/b/a/b/a;->a()Lj/b/a/b/a;

    move-result-object v0

    iget v0, v0, Lj/b/a/b/a;->a:I

    const/4 v1, 0x1

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->q:Z

    const v0, 0x7f0900e1

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->b:Landroid/widget/Button;

    const v0, 0x7f090036

    .line 5
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->c:Landroid/widget/Button;

    const v0, 0x7f0900d1

    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->d:Landroid/widget/ImageButton;

    const v0, 0x7f090140

    .line 7
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->e:Landroid/widget/ImageButton;

    const v0, 0x7f09003f

    .line 8
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->f:Landroid/widget/TextView;

    const v0, 0x7f09003d

    .line 9
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->g:Landroid/widget/Spinner;

    const v0, 0x7f0900b1

    .line 10
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->h:Landroid/widget/ListView;

    const v0, 0x7f090084

    .line 11
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->i:Landroid/widget/GridView;

    const v0, 0x7f090128

    .line 12
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    const v0, 0x7f090113

    .line 13
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    const v0, 0x7f090112

    .line 14
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->m:Landroid/widget/ImageView;

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->h:Landroid/widget/ListView;

    new-instance v2, Ljoa/zipper/editor/control/FileOpenDialog$b;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/control/FileOpenDialog$b;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 16
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->i:Landroid/widget/GridView;

    new-instance v2, Ljoa/zipper/editor/control/FileOpenDialog$c;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/control/FileOpenDialog$c;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    new-instance v2, Ljoa/zipper/editor/control/FileOpenDialog$d;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/control/FileOpenDialog$d;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 18
    new-instance v0, Ljoa/zipper/editor/control/FileOpenDialog$e;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/FileOpenDialog$e;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;)V

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 19
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->q:Z

    const/16 v2, 0x8

    if-eqz v0, :cond_c1

    .line 20
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->i:Landroid/widget/GridView;

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setVisibility(I)V

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->e:Landroid/widget/ImageButton;

    const v2, 0x7f080123

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_ce

    .line 22
    :cond_c1
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->h:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 23
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->e:Landroid/widget/ImageButton;

    const v2, 0x7f080127

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 24
    :goto_ce
    invoke-virtual {p0, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 25
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->b:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 26
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->c:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->d:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->e:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 29
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 30
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->p:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    .line 31
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_101

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_107

    .line 32
    :cond_101
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    .line 33
    :cond_107
    new-instance v0, Ljoa/zipper/editor/control/FileOpenDialog$l;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Ljoa/zipper/editor/control/FileOpenDialog$l;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljoa/zipper/editor/control/FileOpenDialog$a;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->u:Ljoa/zipper/editor/control/FileOpenDialog$l;

    .line 34
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/FileOpenDialog$l;->a()Landroid/content/IntentFilter;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 35
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    const-string v2, "layout_inflater"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->z:Landroid/view/LayoutInflater;

    .line 36
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080113

    .line 37
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->G:Landroid/graphics/drawable/BitmapDrawable;

    .line 38
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080110

    .line 39
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->H:Landroid/graphics/drawable/BitmapDrawable;

    .line 40
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080109

    .line 41
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->I:Landroid/graphics/drawable/BitmapDrawable;

    .line 42
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080111

    .line 43
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->J:Landroid/graphics/drawable/BitmapDrawable;

    .line 44
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080112

    .line 45
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->K:Landroid/graphics/drawable/BitmapDrawable;

    .line 46
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080107

    .line 47
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->L:Landroid/graphics/drawable/BitmapDrawable;

    .line 48
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080108

    .line 49
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->M:Landroid/graphics/drawable/BitmapDrawable;

    .line 50
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f08010f

    .line 51
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->N:Landroid/graphics/drawable/BitmapDrawable;

    .line 52
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f08010e

    .line 53
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->O:Landroid/graphics/drawable/BitmapDrawable;

    .line 54
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080106

    .line 55
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->Q:Landroid/graphics/drawable/BitmapDrawable;

    .line 56
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080115

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->R:Landroid/graphics/drawable/BitmapDrawable;

    .line 57
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f08010b

    .line 58
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->P:Landroid/graphics/drawable/BitmapDrawable;

    .line 59
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080114

    .line 60
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->S:Landroid/graphics/drawable/BitmapDrawable;

    .line 61
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog;->b()V

    .line 62
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->b:Landroid/widget/Button;

    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->t:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 63
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->s:Z

    if-nez v0, :cond_215

    .line 64
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->b:Landroid/widget/Button;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 65
    :cond_215
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->f:Landroid/widget/TextView;

    const-string v2, "#000000"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 66
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f030003

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->E:[Ljava/lang/String;

    .line 67
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f030002

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->F:[Ljava/lang/String;

    .line 68
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    iget-object v3, p0, Ljoa/zipper/editor/control/FileOpenDialog;->g:Landroid/widget/Spinner;

    invoke-static {v2, v3, v0, v1}, Ljoa/zipper/editor/v/g;->a(Landroid/content/Context;Landroid/widget/Spinner;[Ljava/lang/String;Z)V

    .line 69
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->r:Ljava/lang/String;

    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_254

    .line 70
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->g:Landroid/widget/Spinner;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->r:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 71
    :cond_254
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog;->d()V

    return-void
.end method

.method static synthetic c(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/io/File;)Z
    .registers 2

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static synthetic d(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/content/Context;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    return-object p0
.end method

.method private d()V
    .registers 2

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->v:Z

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/FileOpenDialog;->b(Ljava/io/File;)V

    return-void
.end method

.method static synthetic e(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/ListView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->h:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic f(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/view/LayoutInflater;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->z:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic g(Ljoa/zipper/editor/control/FileOpenDialog;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->D:I

    return p0
.end method

.method static synthetic h(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->G:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic i(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->H:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic j(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->I:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic k(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->J:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic l(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->M:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic m(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->O:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic n(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->K:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic o(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->L:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic p(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->N:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic q(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->Q:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic r(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->P:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic s(Ljoa/zipper/editor/control/FileOpenDialog;)Ljoa/zipper/editor/control/FileOpenDialog$h;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->y:Ljoa/zipper/editor/control/FileOpenDialog$h;

    return-object p0
.end method

.method static synthetic t(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->R:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic u(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->S:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic v(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/GridView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->i:Landroid/widget/GridView;

    return-object p0
.end method

.method static synthetic w(Ljoa/zipper/editor/control/FileOpenDialog;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->T:I

    return p0
.end method

.method static synthetic x(Ljoa/zipper/editor/control/FileOpenDialog;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->q:Z

    return p0
.end method

.method static synthetic y(Ljoa/zipper/editor/control/FileOpenDialog;)Landroid/widget/ImageView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->m:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic z(Ljoa/zipper/editor/control/FileOpenDialog;)Lj/b/a/a/d/a;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->a:Lj/b/a/a/d/a;

    return-object p0
.end method


# virtual methods
.method public a(I)V
    .registers 2

    .line 36
    iput p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->T:I

    return-void
.end method

.method public onBackPressed()V
    .registers 4

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->v:Z

    if-nez v0, :cond_15

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->v:Z

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    const v1, 0x7f0e00fa

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 5
    :cond_15
    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 4

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->a:Lj/b/a/a/d/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->u:Ljoa/zipper/editor/control/FileOpenDialog$l;

    if-eqz p1, :cond_11

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->u:Ljoa/zipper/editor/control/FileOpenDialog$l;

    :cond_11
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-string v2, ""

    const v3, 0x7f0900e1

    if-ne p1, v3, :cond_36

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/String;

    .line 2
    iget-object v3, p0, Ljoa/zipper/editor/control/FileOpenDialog;->g:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    if-lez v3, :cond_22

    .line 3
    iget-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->E:[Ljava/lang/String;

    iget-object v3, p0, Ljoa/zipper/editor/control/FileOpenDialog;->g:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    aget-object v2, v2, v3

    .line 4
    :cond_22
    iget-object v3, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, p1, v1

    aput-object v2, p1, v0

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->a:Lj/b/a/a/d/a;

    invoke-virtual {v0, p1}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 6
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto/16 :goto_f9

    :cond_36
    const v3, 0x7f090036

    if-ne p1, v3, :cond_46

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->a:Lj/b/a/a/d/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 8
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto/16 :goto_f9

    :cond_46
    const v3, 0x7f0900d1

    if-ne p1, v3, :cond_52

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->j:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    goto/16 :goto_f9

    :cond_52
    const v3, 0x7f090140

    if-ne p1, v3, :cond_5c

    .line 10
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog;->a()V

    goto/16 :goto_f9

    :cond_5c
    const v3, 0x7f090112

    if-ne p1, v3, :cond_f9

    .line 11
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getVisibility()I

    move-result p1

    const v3, 0x7f080175

    const/4 v4, -0x1

    if-nez p1, :cond_da

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_b1

    .line 13
    iget p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->A:I

    add-int/2addr p1, v0

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_81

    goto :goto_82

    :cond_81
    move v1, p1

    .line 15
    :goto_82
    iput v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->A:I

    .line 16
    :try_start_84
    iget-boolean p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->q:Z

    if-eqz p1, :cond_9a

    .line 17
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->h:Landroid/widget/ListView;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    goto :goto_f9

    .line 18
    :cond_9a
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->i:Landroid/widget/GridView;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setSelection(I)V
    :try_end_ab
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_84 .. :try_end_ab} :catch_ac

    goto :goto_f9

    :catch_ac
    move-exception p1

    .line 19
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    goto :goto_f9

    .line 20
    :cond_b1
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 21
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lj/b/a/d/d;->a(Landroid/content/Context;Landroid/view/View;)V

    .line 22
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->V:Ljoa/zipper/editor/control/FileOpenDialog$m;

    if-eqz p1, :cond_c6

    .line 23
    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileOpenDialog$m;->b()V

    .line 24
    :cond_c6
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 25
    iput-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->B:Ljava/lang/String;

    .line 26
    iput v4, p0, Ljoa/zipper/editor/control/FileOpenDialog;->A:I

    .line 27
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 28
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->m:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_f9

    .line 29
    :cond_da
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 30
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lj/b/a/d/d;->b(Landroid/content/Context;Landroid/view/View;)V

    .line 31
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 32
    iput-object v2, p0, Ljoa/zipper/editor/control/FileOpenDialog;->B:Ljava/lang/String;

    .line 33
    iput v4, p0, Ljoa/zipper/editor/control/FileOpenDialog;->A:I

    .line 34
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 35
    iget-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->m:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_f9
    :goto_f9
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c005b

    .line 2
    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setContentView(I)V

    .line 3
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x3

    const v1, 0x7f08011e

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setFeatureDrawableResource(II)V

    .line 4
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 5
    sget-object p1, Lj/b/a/b/a;->e:Ljava/util/Vector;

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result p1

    if-nez p1, :cond_34

    .line 6
    new-instance p1, Ljoa/zipper/editor/control/FileOpenDialog$k;

    new-instance v0, Ljoa/zipper/editor/control/FileOpenDialog$a;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/FileOpenDialog$a;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;)V

    invoke-direct {p1, p0, v0}, Ljoa/zipper/editor/control/FileOpenDialog$k;-><init>(Ljoa/zipper/editor/control/FileOpenDialog;Ljava/lang/Runnable;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->U:Ljoa/zipper/editor/control/FileOpenDialog$k;

    .line 7
    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileOpenDialog$k;->a()V

    goto :goto_37

    .line 8
    :cond_34
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileOpenDialog;->c()V

    :goto_37
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onKeyDown: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " | "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BrowserDialog"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    :try_start_28
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    const/4 v1, 0x1

    if-eqz v0, :cond_40

    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->l:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v0

    if-nez v0, :cond_40

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->C:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->m:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->performClick()Z

    return v1

    .line 5
    :cond_40
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    if-eqz v0, :cond_5d

    const/4 v0, 0x4

    if-ne p1, v0, :cond_5d

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_5d

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->o:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/FileOpenDialog;->b(Ljava/io/File;)V
    :try_end_58
    .catch Ljava/lang/NullPointerException; {:try_start_28 .. :try_end_58} :catch_59

    return v1

    :catch_59
    move-exception v0

    .line 8
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 9
    :cond_5d
    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_6

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->v:Z

    .line 2
    :cond_6
    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onStop()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    .line 2
    :try_start_3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->u:Ljoa/zipper/editor/control/FileOpenDialog$l;

    if-eqz v0, :cond_11

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->w:Landroid/content/Context;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileOpenDialog;->u:Ljoa/zipper/editor/control/FileOpenDialog$l;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->u:Ljoa/zipper/editor/control/FileOpenDialog$l;

    .line 5
    :cond_11
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->x:Ljoa/zipper/editor/control/FileOpenDialog$i;

    if-eqz v0, :cond_22

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->x:Ljoa/zipper/editor/control/FileOpenDialog$i;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_22

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->x:Ljoa/zipper/editor/control/FileOpenDialog$i;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 8
    :cond_22
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->y:Ljoa/zipper/editor/control/FileOpenDialog$h;

    if-eqz v0, :cond_38

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->y:Ljoa/zipper/editor/control/FileOpenDialog$h;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_38

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/control/FileOpenDialog;->y:Ljoa/zipper/editor/control/FileOpenDialog$h;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileOpenDialog$g;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_33} :catch_34

    goto :goto_38

    :catch_34
    move-exception v0

    .line 11
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_38
    :goto_38
    return-void
.end method
