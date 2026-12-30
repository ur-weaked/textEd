.class public Ljoa/zipper/editor/control/FileSaveDialog;
.super Landroid/app/Dialog;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/control/FileSaveDialog$l;,
        Ljoa/zipper/editor/control/FileSaveDialog$m;,
        Ljoa/zipper/editor/control/FileSaveDialog$k;,
        Ljoa/zipper/editor/control/FileSaveDialog$j;,
        Ljoa/zipper/editor/control/FileSaveDialog$h;,
        Ljoa/zipper/editor/control/FileSaveDialog$i;,
        Ljoa/zipper/editor/control/FileSaveDialog$g;
    }
.end annotation


# instance fields
.field private A:Landroid/content/Context;

.field private B:Ljoa/zipper/editor/control/FileSaveDialog$i;

.field private C:Ljoa/zipper/editor/control/FileSaveDialog$h;

.field private D:Landroid/view/LayoutInflater;

.field private E:I

.field private F:Ljava/lang/String;

.field private G:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private H:I

.field private I:[Ljava/lang/String;

.field private J:[Ljava/lang/String;

.field private K:Landroid/graphics/drawable/BitmapDrawable;

.field private L:Landroid/graphics/drawable/BitmapDrawable;

.field private M:Landroid/graphics/drawable/BitmapDrawable;

.field private N:Landroid/graphics/drawable/BitmapDrawable;

.field private O:Landroid/graphics/drawable/BitmapDrawable;

.field private P:Landroid/graphics/drawable/BitmapDrawable;

.field private Q:Landroid/graphics/drawable/BitmapDrawable;

.field private R:Landroid/graphics/drawable/BitmapDrawable;

.field private S:Landroid/graphics/drawable/BitmapDrawable;

.field private T:Landroid/graphics/drawable/BitmapDrawable;

.field private U:Landroid/graphics/drawable/BitmapDrawable;

.field private V:Landroid/graphics/drawable/BitmapDrawable;

.field private W:Landroid/graphics/drawable/BitmapDrawable;

.field private X:I

.field private Y:Ljoa/zipper/editor/control/FileSaveDialog$k;

.field private Z:Ljoa/zipper/editor/control/FileSaveDialog$m;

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

.field private f:Landroid/widget/EditText;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/widget/Spinner;

.field private i:Landroid/widget/TextView;

.field private j:Landroid/widget/Spinner;

.field private k:Landroid/widget/ListView;

.field private l:Landroid/widget/GridView;

.field private m:Landroid/widget/Spinner;

.field private n:Ljoa/zipper/editor/control/ShortCutAdapter;

.field private o:Landroid/widget/EditText;

.field private p:Landroid/widget/ImageView;

.field private q:Ljava/io/File;

.field private r:Ljava/io/File;

.field private s:Ljava/lang/String;

.field private t:Ljava/lang/String;

.field private u:I

.field private v:Z

.field private w:Z

.field private x:Ljava/lang/String;

.field private y:Ljoa/zipper/editor/control/FileSaveDialog$l;

.field private z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->E:I

    const-string v0, ""

    .line 3
    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->F:Ljava/lang/String;

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    const v0, -0x1519ba

    .line 5
    iput v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->H:I

    const/16 v0, 0xe

    .line 6
    iput v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->X:I

    .line 7
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    .line 8
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->q:Ljava/io/File;

    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->w:Z

    const v0, 0x7f0e0105

    .line 10
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->x:Ljava/lang/String;

    return-void
.end method

.method static synthetic A(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/FileSaveDialog$m;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->Z:Ljoa/zipper/editor/control/FileSaveDialog$m;

    return-object p0
.end method

.method static synthetic B(Ljoa/zipper/editor/control/FileSaveDialog;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->F:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic C(Ljoa/zipper/editor/control/FileSaveDialog;)Ljava/util/ArrayList;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic D(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/widget/Spinner;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    return-object p0
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileSaveDialog;I)I
    .registers 2

    .line 5
    iput p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->E:I

    return p1
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->q:Ljava/io/File;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->F:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileSaveDialog;Ljoa/zipper/editor/control/FileSaveDialog$m;)Ljoa/zipper/editor/control/FileSaveDialog$m;
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->Z:Ljoa/zipper/editor/control/FileSaveDialog$m;

    return-object p1
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ZLj/b/a/a/d/a;)Ljoa/zipper/editor/control/FileSaveDialog;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Z",
            "Lj/b/a/a/d/a<",
            "[",
            "Ljava/lang/String;",
            ">;)",
            "Ljoa/zipper/editor/control/FileSaveDialog;"
        }
    .end annotation

    .line 6
    new-instance v0, Ljoa/zipper/editor/control/FileSaveDialog;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/FileSaveDialog;-><init>(Landroid/content/Context;)V

    .line 7
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Landroid/view/Window;->requestFeature(I)Z

    .line 8
    iput-object p2, v0, Ljoa/zipper/editor/control/FileSaveDialog;->s:Ljava/lang/String;

    .line 9
    iput-object p4, v0, Ljoa/zipper/editor/control/FileSaveDialog;->t:Ljava/lang/String;

    .line 10
    iput p5, v0, Ljoa/zipper/editor/control/FileSaveDialog;->u:I

    .line 11
    iput-object p8, v0, Ljoa/zipper/editor/control/FileSaveDialog;->a:Lj/b/a/a/d/a;

    .line 12
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 13
    invoke-virtual {v0, p3}, Ljoa/zipper/editor/control/FileSaveDialog;->a(I)V

    .line 14
    iput-boolean p7, v0, Ljoa/zipper/editor/control/FileSaveDialog;->w:Z

    .line 15
    iput-object p6, v0, Ljoa/zipper/editor/control/FileSaveDialog;->x:Ljava/lang/String;

    .line 16
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-object v0
.end method

.method private a()V
    .registers 5

    .line 17
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->v:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->v:Z

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_36

    .line 18
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->l:Landroid/widget/GridView;

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setVisibility(I)V

    .line 19
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->k:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setVisibility(I)V

    .line 20
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->e:Landroid/widget/ImageButton;

    const v2, 0x7f080123

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->B:Ljoa/zipper/editor/control/FileSaveDialog$i;

    if-eqz v0, :cond_30

    .line 22
    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    if-eqz v2, :cond_30

    iget-object v0, v0, Ljoa/zipper/editor/control/FileSaveDialog$g;->c:Ljava/io/File;

    if-eqz v0, :cond_30

    .line 23
    invoke-virtual {v2, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const/4 v1, 0x0

    :cond_30
    if-eqz v1, :cond_60

    .line 24
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileSaveDialog;->d()V

    goto :goto_60

    .line 25
    :cond_36
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->k:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 26
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->l:Landroid/widget/GridView;

    invoke-virtual {v0, v3}, Landroid/widget/GridView;->setVisibility(I)V

    .line 27
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->e:Landroid/widget/ImageButton;

    const v2, 0x7f080127

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 28
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->C:Ljoa/zipper/editor/control/FileSaveDialog$h;

    if-eqz v0, :cond_5b

    .line 29
    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    if-eqz v2, :cond_5b

    iget-object v0, v0, Ljoa/zipper/editor/control/FileSaveDialog$g;->c:Ljava/io/File;

    if-eqz v0, :cond_5b

    .line 30
    invoke-virtual {v2, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    const/4 v1, 0x0

    :cond_5b
    if-eqz v1, :cond_60

    .line 31
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileSaveDialog;->d()V

    :cond_60
    :goto_60
    return-void
.end method

.method private a(Landroid/widget/Spinner;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 61
    :goto_1
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->I:[Ljava/lang/String;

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

.method private a(Ljava/lang/String;)V
    .registers 10

    .line 33
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 34
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_94

    const/4 p1, -0x1

    const/4 v1, 0x0

    .line 35
    :goto_d
    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v2}, Ljoa/zipper/editor/control/ShortCutAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_2e

    .line 36
    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    .line 37
    invoke-virtual {v2, v1}, Ljoa/zipper/editor/control/ShortCutAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljoa/zipper/editor/q/f;

    .line 38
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

    .line 39
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setTag(Ljava/lang/Object;)V

    .line 40
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_94

    .line 41
    :cond_3f
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    .line 42
    invoke-virtual {p1}, Ljoa/zipper/editor/control/ShortCutAdapter;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljoa/zipper/editor/control/ShortCutAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/f;

    .line 43
    iget-object v1, p1, Ljoa/zipper/editor/q/f;->d:Ljoa/zipper/editor/q/f$a;

    sget-object v2, Ljoa/zipper/editor/q/f$a;->f:Ljoa/zipper/editor/q/f$a;

    if-ne v1, v2, :cond_5c

    .line 44
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v1}, Ljoa/zipper/editor/control/ShortCutAdapter;->a()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 45
    :cond_5c
    new-instance p1, Ljoa/zipper/editor/q/f;

    sget-object v3, Ljoa/zipper/editor/q/f$a;->f:Ljoa/zipper/editor/q/f$a;

    .line 46
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f080148

    iget-object v7, p0, Ljoa/zipper/editor/control/FileSaveDialog;->q:Ljava/io/File;

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, Ljoa/zipper/editor/q/f;-><init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;ILjava/io/File;)V

    .line 47
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/ShortCutAdapter;->a(Ljoa/zipper/editor/q/f;)V

    .line 48
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/ShortCutAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setTag(Ljava/lang/Object;)V

    .line 49
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/ShortCutAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_94
    :goto_94
    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/FileSaveDialog;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileSaveDialog;->c()V

    return-void
.end method

.method private a(Ljava/io/File;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 50
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    return v0

    .line 52
    :cond_f
    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->q:Ljava/io/File;

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    .line 53
    invoke-virtual {p1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    return v3

    .line 54
    :cond_1b
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p1

    .line 55
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v2, "/mnt/"

    .line 56
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_31

    const/4 v2, 0x4

    .line 57
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_40

    .line 58
    :cond_31
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 59
    :goto_40
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_56

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_56

    const-string p1, "//"

    .line 60
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    goto :goto_56

    :cond_55
    return v0

    :cond_56
    :goto_56
    return v3
.end method

.method static synthetic b(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/FileSaveDialog$i;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->B:Ljoa/zipper/editor/control/FileSaveDialog$i;

    return-object p0
.end method

.method private b()V
    .registers 8

    .line 3
    new-instance v0, Ljoa/zipper/editor/control/ShortCutAdapter;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Ljoa/zipper/editor/control/ShortCutAdapter;-><init>(Landroid/content/Context;IZ)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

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

    .line 9
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f08017f

    invoke-direct {v2, v3, v4, v5, v6}, Ljoa/zipper/editor/q/f;-><init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;I)V

    .line 10
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    sget-object v2, Lj/b/a/b/a;->e:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lez v2, :cond_6a

    .line 12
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

    .line 13
    invoke-static {v3, v1}, Ld/a/a;->a(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_4f

    goto :goto_3c

    .line 14
    :cond_4f
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 15
    new-instance v1, Ljoa/zipper/editor/q/f;

    sget-object v2, Ljoa/zipper/editor/q/f$a;->b:Ljoa/zipper/editor/q/f$a;

    .line 16
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const v5, 0x7f080170

    invoke-direct {v1, v2, v4, v3, v5}, Ljoa/zipper/editor/q/f;-><init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;I)V

    .line 17
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 18
    :cond_6a
    new-instance v1, Ljava/io/File;

    const-string v2, "/"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 19
    new-instance v2, Ljoa/zipper/editor/q/f;

    sget-object v3, Ljoa/zipper/editor/q/f$a;->d:Ljoa/zipper/editor/q/f$a;

    .line 20
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const v4, 0x7f0800de

    const-string v5, "Root"

    invoke-direct {v2, v3, v5, v1, v4}, Ljoa/zipper/editor/q/f;-><init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;I)V

    .line 21
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 22
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/control/ShortCutAdapter;->a(Ljava/util/ArrayList;)V

    .line 23
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_95

    .line 24
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 25
    :cond_95
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 26
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    new-instance v1, Ljoa/zipper/editor/control/FileSaveDialog$f;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/FileSaveDialog$f;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;)V

    .line 27
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method private b(Ljava/io/File;)V
    .registers 3

    .line 28
    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    .line 29
    iget-boolean p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->v:Z

    if-eqz p1, :cond_1c

    .line 30
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->B:Ljoa/zipper/editor/control/FileSaveDialog$i;

    if-eqz p1, :cond_d

    .line 31
    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileSaveDialog$i;->a()V

    .line 32
    :cond_d
    new-instance p1, Ljoa/zipper/editor/control/FileSaveDialog$i;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-direct {p1, p0, v0}, Ljoa/zipper/editor/control/FileSaveDialog$i;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/io/File;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->B:Ljoa/zipper/editor/control/FileSaveDialog$i;

    .line 33
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->k:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_31

    .line 34
    :cond_1c
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->C:Ljoa/zipper/editor/control/FileSaveDialog$h;

    if-eqz p1, :cond_23

    .line 35
    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileSaveDialog$h;->a()V

    .line 36
    :cond_23
    new-instance p1, Ljoa/zipper/editor/control/FileSaveDialog$h;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-direct {p1, p0, v0}, Ljoa/zipper/editor/control/FileSaveDialog$h;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/io/File;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->C:Ljoa/zipper/editor/control/FileSaveDialog$h;

    .line 37
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->l:Landroid/widget/GridView;

    invoke-virtual {v0, p1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 38
    :goto_31
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/io/File;)Z
    .registers 2

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static synthetic c(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/ShortCutAdapter;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->n:Ljoa/zipper/editor/control/ShortCutAdapter;

    return-object p0
.end method

.method private c()V
    .registers 5

    .line 3
    invoke-static {}, Lj/b/a/b/a;->a()Lj/b/a/b/a;

    move-result-object v0

    iget v0, v0, Lj/b/a/b/a;->a:I

    const/4 v1, 0x0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->v:Z

    const v0, 0x7f0900e1

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->b:Landroid/widget/Button;

    const v0, 0x7f090036

    .line 5
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->c:Landroid/widget/Button;

    const v0, 0x7f0900d1

    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->d:Landroid/widget/ImageButton;

    const v0, 0x7f090140

    .line 7
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->e:Landroid/widget/ImageButton;

    const v0, 0x7f09003f

    .line 8
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->g:Landroid/widget/TextView;

    const v0, 0x7f0900a8

    .line 9
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->i:Landroid/widget/TextView;

    const v0, 0x7f090097

    .line 10
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->f:Landroid/widget/EditText;

    const v0, 0x7f09003e

    .line 11
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->h:Landroid/widget/Spinner;

    const v0, 0x7f0900a7

    .line 12
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->j:Landroid/widget/Spinner;

    const v0, 0x7f0900b1

    .line 13
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->k:Landroid/widget/ListView;

    const v0, 0x7f090084

    .line 14
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->l:Landroid/widget/GridView;

    const v0, 0x7f090128

    .line 15
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    const v0, 0x7f090113

    .line 16
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    const v0, 0x7f090112

    .line 17
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->p:Landroid/widget/ImageView;

    .line 18
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v2, 0x7f030000

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->I:[Ljava/lang/String;

    .line 19
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f030001

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->J:[Ljava/lang/String;

    .line 20
    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    iget-object v3, p0, Ljoa/zipper/editor/control/FileSaveDialog;->h:Landroid/widget/Spinner;

    invoke-static {v2, v3, v0, v1}, Ljoa/zipper/editor/v/g;->a(Landroid/content/Context;Landroid/widget/Spinner;[Ljava/lang/String;Z)V

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->t:Ljava/lang/String;

    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->h:Landroid/widget/Spinner;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->t:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 23
    :cond_db
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->k:Landroid/widget/ListView;

    new-instance v1, Ljoa/zipper/editor/control/FileSaveDialog$b;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/FileSaveDialog$b;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 24
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->l:Landroid/widget/GridView;

    new-instance v1, Ljoa/zipper/editor/control/FileSaveDialog$c;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/FileSaveDialog$c;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 25
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    new-instance v1, Ljoa/zipper/editor/control/FileSaveDialog$d;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/FileSaveDialog$d;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 26
    new-instance v0, Ljoa/zipper/editor/control/FileSaveDialog$e;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/FileSaveDialog$e;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;)V

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 27
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->v:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_115

    .line 28
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->l:Landroid/widget/GridView;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setVisibility(I)V

    .line 29
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->e:Landroid/widget/ImageButton;

    const v1, 0x7f080123

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_122

    .line 30
    :cond_115
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->k:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 31
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->e:Landroid/widget/ImageButton;

    const v1, 0x7f080127

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 32
    :goto_122
    invoke-virtual {p0, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 33
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->b:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 34
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->c:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 35
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->d:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 36
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->e:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 37
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->p:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 38
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->s:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    .line 39
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_16e

    .line 40
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_190

    .line 41
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->f:Landroid/widget/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 42
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    goto :goto_190

    .line 43
    :cond_16e
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_18a

    .line 44
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_18a

    .line 45
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->f:Landroid/widget/EditText;

    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 46
    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    goto :goto_190

    .line 47
    :cond_18a
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    .line 48
    :cond_190
    :goto_190
    new-instance v0, Ljoa/zipper/editor/control/FileSaveDialog$l;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljoa/zipper/editor/control/FileSaveDialog$l;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;Ljoa/zipper/editor/control/FileSaveDialog$a;)V

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->y:Ljoa/zipper/editor/control/FileSaveDialog$l;

    .line 49
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/FileSaveDialog$l;->a()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 50
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    const-string v1, "layout_inflater"

    .line 51
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->D:Landroid/view/LayoutInflater;

    .line 52
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080113

    .line 53
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->K:Landroid/graphics/drawable/BitmapDrawable;

    .line 54
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080110

    .line 55
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->L:Landroid/graphics/drawable/BitmapDrawable;

    .line 56
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080109

    .line 57
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->M:Landroid/graphics/drawable/BitmapDrawable;

    .line 58
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080111

    .line 59
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->N:Landroid/graphics/drawable/BitmapDrawable;

    .line 60
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080112

    .line 61
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->O:Landroid/graphics/drawable/BitmapDrawable;

    .line 62
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080107

    .line 63
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->P:Landroid/graphics/drawable/BitmapDrawable;

    .line 64
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080108

    .line 65
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->Q:Landroid/graphics/drawable/BitmapDrawable;

    .line 66
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08010f

    .line 67
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->R:Landroid/graphics/drawable/BitmapDrawable;

    .line 68
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08010e

    .line 69
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->S:Landroid/graphics/drawable/BitmapDrawable;

    .line 70
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080106

    .line 71
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->U:Landroid/graphics/drawable/BitmapDrawable;

    .line 72
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080115

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->V:Landroid/graphics/drawable/BitmapDrawable;

    .line 73
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08010b

    .line 74
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->T:Landroid/graphics/drawable/BitmapDrawable;

    .line 75
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080114

    .line 76
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->W:Landroid/graphics/drawable/BitmapDrawable;

    .line 77
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileSaveDialog;->b()V

    .line 78
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->b:Landroid/widget/Button;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->x:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 79
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->w:Z

    if-nez v0, :cond_29e

    .line 80
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->b:Landroid/widget/Button;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    :cond_29e
    const-string v0, "#000000"

    .line 81
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    .line 82
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->g:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 83
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->i:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 84
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->j:Landroid/widget/Spinner;

    iget v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->u:I

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 85
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileSaveDialog;->d()V

    return-void
.end method

.method static synthetic c(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/io/File;)V
    .registers 2

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/FileSaveDialog;->b(Ljava/io/File;)V

    return-void
.end method

.method static synthetic d(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/content/Context;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    return-object p0
.end method

.method private d()V
    .registers 2

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->z:Z

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/FileSaveDialog;->b(Ljava/io/File;)V

    return-void
.end method

.method static synthetic e(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/widget/ListView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->k:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic f(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/view/LayoutInflater;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->D:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic g(Ljoa/zipper/editor/control/FileSaveDialog;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->H:I

    return p0
.end method

.method static synthetic h(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->K:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic i(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->L:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic j(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->M:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic k(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->N:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic l(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->Q:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic m(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->S:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic n(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->O:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic o(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->P:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic p(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->R:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic q(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->U:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic r(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->T:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic s(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->V:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic t(Ljoa/zipper/editor/control/FileSaveDialog;)Ljoa/zipper/editor/control/FileSaveDialog$h;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->C:Ljoa/zipper/editor/control/FileSaveDialog$h;

    return-object p0
.end method

.method static synthetic u(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->W:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static synthetic v(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/widget/GridView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->l:Landroid/widget/GridView;

    return-object p0
.end method

.method static synthetic w(Ljoa/zipper/editor/control/FileSaveDialog;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->X:I

    return p0
.end method

.method static synthetic x(Ljoa/zipper/editor/control/FileSaveDialog;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->v:Z

    return p0
.end method

.method static synthetic y(Ljoa/zipper/editor/control/FileSaveDialog;)Landroid/widget/ImageView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->p:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic z(Ljoa/zipper/editor/control/FileSaveDialog;)Lj/b/a/a/d/a;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->a:Lj/b/a/a/d/a;

    return-object p0
.end method


# virtual methods
.method public a(I)V
    .registers 2

    .line 32
    iput p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->X:I

    return-void
.end method

.method public onBackPressed()V
    .registers 4

    .line 1
    iget-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->z:Z

    if-nez v0, :cond_15

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->z:Z

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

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
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->a:Lj/b/a/a/d/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->y:Ljoa/zipper/editor/control/FileSaveDialog$l;

    if-eqz p1, :cond_11

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->y:Ljoa/zipper/editor/control/FileSaveDialog$l;

    :cond_11
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 9

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    const v3, 0x7f0900e1

    if-ne p1, v3, :cond_86

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->f:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getEditableText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_39

    .line 5
    new-instance p1, Ljoa/zipper/editor/control/b;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    invoke-direct {p1, v0}, Ljoa/zipper/editor/control/b;-><init>(Landroid/content/Context;)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    const v1, 0x7f0e00f5

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/control/b;->a(Ljava/lang/String;)V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->f:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .line 8
    :cond_39
    iget-object v3, p0, Ljoa/zipper/editor/control/FileSaveDialog;->h:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    if-eq v3, v2, :cond_4c

    .line 9
    iget-object v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->I:[Ljava/lang/String;

    iget-object v3, p0, Ljoa/zipper/editor/control/FileSaveDialog;->h:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    aget-object v2, v2, v3

    goto :goto_4e

    :cond_4c
    const-string v2, "UTF-8"

    .line 10
    :goto_4e
    iget-object v3, p0, Ljoa/zipper/editor/control/FileSaveDialog;->j:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    .line 11
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v1

    aput-object v2, v4, v0

    const/4 p1, 0x2

    .line 12
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, p1

    .line 13
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->a:Lj/b/a/a/d/a;

    invoke-virtual {p1, v4}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 14
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto/16 :goto_14a

    :cond_86
    const v3, 0x7f090036

    if-ne p1, v3, :cond_96

    .line 15
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->a:Lj/b/a/a/d/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    .line 16
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto/16 :goto_14a

    :cond_96
    const v3, 0x7f0900d1

    if-ne p1, v3, :cond_a2

    .line 17
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->m:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->performClick()Z

    goto/16 :goto_14a

    :cond_a2
    const v3, 0x7f090140

    if-ne p1, v3, :cond_ac

    .line 18
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileSaveDialog;->a()V

    goto/16 :goto_14a

    :cond_ac
    const v3, 0x7f090112

    if-ne p1, v3, :cond_14a

    .line 19
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getVisibility()I

    move-result p1

    const v3, 0x7f080175

    const-string v4, ""

    if-nez p1, :cond_12b

    .line 20
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_102

    .line 21
    iget p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->E:I

    add-int/2addr p1, v0

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_d2

    goto :goto_d3

    :cond_d2
    move v1, p1

    .line 23
    :goto_d3
    iput v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->E:I

    .line 24
    :try_start_d5
    iget-boolean p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->v:Z

    if-eqz p1, :cond_eb

    .line 25
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->k:Landroid/widget/ListView;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    goto :goto_14a

    .line 26
    :cond_eb
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->l:Landroid/widget/GridView;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setSelection(I)V
    :try_end_fc
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_d5 .. :try_end_fc} :catch_fd

    goto :goto_14a

    :catch_fd
    move-exception p1

    .line 27
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    goto :goto_14a

    .line 28
    :cond_102
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 29
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lj/b/a/d/d;->a(Landroid/content/Context;Landroid/view/View;)V

    .line 30
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->Z:Ljoa/zipper/editor/control/FileSaveDialog$m;

    if-eqz p1, :cond_117

    .line 31
    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileSaveDialog$m;->b()V

    .line 32
    :cond_117
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    invoke-virtual {p1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 33
    iput-object v4, p0, Ljoa/zipper/editor/control/FileSaveDialog;->F:Ljava/lang/String;

    .line 34
    iput v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->E:I

    .line 35
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 36
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->p:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_14a

    .line 37
    :cond_12b
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 38
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lj/b/a/d/d;->b(Landroid/content/Context;Landroid/view/View;)V

    .line 39
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    invoke-virtual {p1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 40
    iput-object v4, p0, Ljoa/zipper/editor/control/FileSaveDialog;->F:Ljava/lang/String;

    .line 41
    iput v2, p0, Ljoa/zipper/editor/control/FileSaveDialog;->E:I

    .line 42
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 43
    iget-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->p:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_14a
    :goto_14a
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c005c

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
    new-instance p1, Ljoa/zipper/editor/control/FileSaveDialog$k;

    new-instance v0, Ljoa/zipper/editor/control/FileSaveDialog$a;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/FileSaveDialog$a;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;)V

    invoke-direct {p1, p0, v0}, Ljoa/zipper/editor/control/FileSaveDialog$k;-><init>(Ljoa/zipper/editor/control/FileSaveDialog;Ljava/lang/Runnable;)V

    iput-object p1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->Y:Ljoa/zipper/editor/control/FileSaveDialog$k;

    .line 7
    invoke-virtual {p1}, Ljoa/zipper/editor/control/FileSaveDialog$k;->a()V

    goto :goto_37

    .line 8
    :cond_34
    invoke-direct {p0}, Ljoa/zipper/editor/control/FileSaveDialog;->c()V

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

    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BrowserDialog"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    :try_start_28
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    const/4 v1, 0x1

    if-eqz v0, :cond_40

    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->o:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v0

    if-nez v0, :cond_40

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->G:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->p:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->performClick()Z

    return v1

    .line 5
    :cond_40
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    if-eqz v0, :cond_5d

    const/4 v0, 0x4

    if-ne p1, v0, :cond_5d

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_5d

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->r:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/FileSaveDialog;->b(Ljava/io/File;)V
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
    iput-boolean v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->z:Z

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
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->y:Ljoa/zipper/editor/control/FileSaveDialog$l;

    if-eqz v0, :cond_11

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->A:Landroid/content/Context;

    iget-object v1, p0, Ljoa/zipper/editor/control/FileSaveDialog;->y:Ljoa/zipper/editor/control/FileSaveDialog$l;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->y:Ljoa/zipper/editor/control/FileSaveDialog$l;

    .line 5
    :cond_11
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->B:Ljoa/zipper/editor/control/FileSaveDialog$i;

    if-eqz v0, :cond_22

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->B:Ljoa/zipper/editor/control/FileSaveDialog$i;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileSaveDialog$g;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_22

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->B:Ljoa/zipper/editor/control/FileSaveDialog$i;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileSaveDialog$g;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 8
    :cond_22
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->C:Ljoa/zipper/editor/control/FileSaveDialog$h;

    if-eqz v0, :cond_38

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->C:Ljoa/zipper/editor/control/FileSaveDialog$h;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileSaveDialog$g;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_38

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/control/FileSaveDialog;->C:Ljoa/zipper/editor/control/FileSaveDialog$h;

    iget-object v0, v0, Ljoa/zipper/editor/control/FileSaveDialog$g;->a:Ljava/util/ArrayList;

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
