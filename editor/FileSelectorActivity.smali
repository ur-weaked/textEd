.class public Ljoa/zipper/editor/FileSelectorActivity;
.super Landroid/app/ListActivity;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/FileSelectorActivity$f;,
        Ljoa/zipper/editor/FileSelectorActivity$g;,
        Ljoa/zipper/editor/FileSelectorActivity$e;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:I

.field private e:Landroid/content/res/ColorStateList;

.field private f:Ljava/lang/String;

.field private g:Landroid/widget/Button;

.field private h:Landroid/widget/Button;

.field private i:Landroid/widget/TextView;

.field private j:Landroid/widget/EditText;

.field private k:[Ljava/lang/String;

.field private l:Landroid/widget/Spinner;

.field private m:Landroid/widget/Spinner;

.field private n:Landroid/widget/Spinner;

.field private o:Landroid/graphics/drawable/BitmapDrawable;

.field private p:Landroid/graphics/drawable/BitmapDrawable;

.field private q:I

.field private r:I

.field private s:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lj/b/a/b/b;",
            ">;"
        }
    .end annotation
.end field

.field private t:Ljoa/zipper/editor/FileSelectorActivity$f;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    .line 3
    iput-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->k:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->q:I

    .line 5
    iput v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->r:I

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/FileSelectorActivity;Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->e:Landroid/content/res/ColorStateList;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Ljoa/zipper/editor/FileSelectorActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    return-object p1
.end method

.method private a()V
    .registers 3

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->t:Ljoa/zipper/editor/FileSelectorActivity$f;

    if-eqz v0, :cond_7

    .line 5
    invoke-virtual {v0}, Ljoa/zipper/editor/FileSelectorActivity$f;->b()V

    .line 6
    :cond_7
    new-instance v0, Ljoa/zipper/editor/FileSelectorActivity$f;

    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljoa/zipper/editor/FileSelectorActivity$f;-><init>(Ljoa/zipper/editor/FileSelectorActivity;Ljava/lang/String;)V

    iput-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->t:Ljoa/zipper/editor/FileSelectorActivity$f;

    .line 7
    invoke-virtual {v0}, Ljoa/zipper/editor/FileSelectorActivity$f;->a()V

    return-void
.end method

.method private a(Landroid/widget/Spinner;Ljava/lang/String;)V
    .registers 7

    .line 8
    invoke-virtual {p1}, Landroid/widget/Spinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v0

    .line 9
    invoke-interface {v0}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_1e

    .line 10
    invoke-interface {v0, v2}, Landroid/widget/SpinnerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 11
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 12
    invoke-virtual {p1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_1e

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_1e
    :goto_1e
    return-void
.end method

.method static synthetic b(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Ljoa/zipper/editor/FileSelectorActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->c:Ljava/lang/String;

    return-object p1
.end method

.method private b()V
    .registers 2

    const/4 v0, -0x1

    .line 3
    iput v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->q:I

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->r:I

    return-void
.end method

.method static synthetic c(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->p:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method private c()V
    .registers 5

    .line 2
    invoke-virtual {p0}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    .line 3
    invoke-virtual {p0}, Landroid/app/ListActivity;->getListView()Landroid/widget/ListView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_14

    goto :goto_18

    .line 4
    :cond_14
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v2

    .line 5
    :goto_18
    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity;->s:Ljava/util/Stack;

    new-instance v3, Lj/b/a/b/b;

    invoke-direct {v3, v0, v2}, Lj/b/a/b/b;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic d(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/TextView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->i:Landroid/widget/TextView;

    return-object p0
.end method

.method private d()V
    .registers 4

    .line 2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    const-string v2, "DIRPATH"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, -0x1

    .line 4
    invoke-virtual {p0, v1, v0}, Landroid/app/ListActivity;->setResult(ILandroid/content/Intent;)V

    .line 5
    invoke-virtual {p0}, Landroid/app/ListActivity;->finish()V

    return-void
.end method

.method private e()V
    .registers 7

    .line 2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FILENAME"

    .line 4
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 5
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    const-string v3, "DIRPATH"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 6
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->m:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    const-string v3, "CHARSET"

    const/4 v4, -0x1

    if-eqz v2, :cond_3a

    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->m:Landroid/widget/Spinner;

    .line 7
    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    if-eq v2, v4, :cond_3a

    .line 8
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->m:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_3f

    :cond_3a
    const-string v2, ""

    .line 9
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 10
    :goto_3f
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->n:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    const-string v3, "LINEBREAK"

    if-eq v2, v4, :cond_55

    .line 11
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->n:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_58

    .line 12
    :cond_55
    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 13
    :goto_58
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_72

    .line 14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_86

    .line 15
    :cond_72
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_86
    const-string v2, "FILEPATH"

    .line 16
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 17
    invoke-virtual {p0, v4, v0}, Landroid/app/ListActivity;->setResult(ILandroid/content/Intent;)V

    .line 18
    invoke-virtual {p0}, Landroid/app/ListActivity;->finish()V

    return-void
.end method

.method static synthetic e(Ljoa/zipper/editor/FileSelectorActivity;)[Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->k:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic f(Ljoa/zipper/editor/FileSelectorActivity;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->q:I

    return p0
.end method

.method static synthetic g(Ljoa/zipper/editor/FileSelectorActivity;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->r:I

    return p0
.end method

.method static synthetic h(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/Button;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->g:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic i(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/widget/EditText;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic j(Ljoa/zipper/editor/FileSelectorActivity;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->e()V

    return-void
.end method

.method static synthetic k(Ljoa/zipper/editor/FileSelectorActivity;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->d()V

    return-void
.end method

.method static synthetic l(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/content/res/ColorStateList;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->e:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method static synthetic m(Ljoa/zipper/editor/FileSelectorActivity;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic n(Ljoa/zipper/editor/FileSelectorActivity;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->d:I

    return p0
.end method

.method static synthetic o(Ljoa/zipper/editor/FileSelectorActivity;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/FileSelectorActivity;->o:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 1
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0039

    .line 2
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->setContentView(I)V

    const p1, 0x7f090031

    .line 3
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->g:Landroid/widget/Button;

    const p1, 0x7f09002e

    .line 4
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->h:Landroid/widget/Button;

    const p1, 0x7f090171

    .line 5
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->i:Landroid/widget/TextView;

    const p1, 0x7f090062

    .line 6
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    const p1, 0x7f090134

    .line 7
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->l:Landroid/widget/Spinner;

    const p1, 0x7f090135

    .line 8
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->m:Landroid/widget/Spinner;

    const p1, 0x7f090136

    .line 9
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->n:Landroid/widget/Spinner;

    .line 10
    invoke-virtual {p0}, Landroid/app/ListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    .line 11
    invoke-virtual {p0, v0, p1}, Landroid/app/ListActivity;->setResult(ILandroid/content/Intent;)V

    .line 12
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v1, 0x1

    if-eqz p1, :cond_9e

    const-string v2, "MODE"

    .line 13
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    const-string v2, "EXT"

    .line 14
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    iput-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->k:[Ljava/lang/String;

    const-string v2, "INIPATH"

    .line 15
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    const-string v2, "CHARSET"

    .line 16
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_91

    .line 17
    iget-object v3, p0, Ljoa/zipper/editor/FileSelectorActivity;->l:Landroid/widget/Spinner;

    invoke-direct {p0, v3, v2}, Ljoa/zipper/editor/FileSelectorActivity;->a(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 18
    iget-object v3, p0, Ljoa/zipper/editor/FileSelectorActivity;->m:Landroid/widget/Spinner;

    invoke-direct {p0, v3, v2}, Ljoa/zipper/editor/FileSelectorActivity;->a(Landroid/widget/Spinner;Ljava/lang/String;)V

    :cond_91
    const/4 v2, -0x1

    const-string v3, "LINEBREAK"

    .line 19
    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 20
    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->n:Landroid/widget/Spinner;

    add-int/2addr p1, v1

    invoke-virtual {v2, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 21
    :cond_9e
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_aa

    .line 22
    invoke-virtual {p0}, Landroid/app/ListActivity;->finish()V

    return-void

    .line 23
    :cond_aa
    new-instance p1, Ljava/io/File;

    iget-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    invoke-direct {p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 24
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_c3

    .line 25
    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    .line 26
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->f:Ljava/lang/String;

    .line 27
    :cond_c3
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    const-string v2, "JotaFileSelector"

    if-nez p1, :cond_d2

    const-string p1, "No MODE parameter specified"

    .line 28
    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    invoke-virtual {p0}, Landroid/app/ListActivity;->finish()V

    return-void

    :cond_d2
    const-string v3, "OPEN"

    .line 30
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/16 v3, 0x8

    if-eqz p1, :cond_101

    const p1, 0x7f0e0071

    .line 31
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->setTitle(I)V

    .line 32
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->g:Landroid/widget/Button;

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 33
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setVisibility(I)V

    .line 34
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 35
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->l:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 36
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->m:Landroid/widget/Spinner;

    invoke-virtual {p1, v3}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 37
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->n:Landroid/widget/Spinner;

    invoke-virtual {p1, v3}, Landroid/widget/Spinner;->setVisibility(I)V

    goto :goto_156

    .line 38
    :cond_101
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    const-string v4, "SAVE"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12d

    const p1, 0x7f0e0072

    .line 39
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->setTitle(I)V

    .line 40
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 41
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/FileSelectorActivity;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 42
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->l:Landroid/widget/Spinner;

    invoke-virtual {p1, v3}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 43
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->m:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 44
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->n:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setVisibility(I)V

    goto :goto_156

    .line 45
    :cond_12d
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    const-string v1, "DIR"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1ab

    const p1, 0x7f0e0070

    .line 46
    invoke-virtual {p0, p1}, Landroid/app/ListActivity;->setTitle(I)V

    .line 47
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 48
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setVisibility(I)V

    .line 49
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->l:Landroid/widget/Spinner;

    invoke-virtual {p1, v3}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 50
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->m:Landroid/widget/Spinner;

    invoke-virtual {p1, v3}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 51
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->n:Landroid/widget/Spinner;

    invoke-virtual {p1, v3}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 52
    :goto_156
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    new-instance v0, Ljoa/zipper/editor/FileSelectorActivity$a;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/FileSelectorActivity$a;-><init>(Ljoa/zipper/editor/FileSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 53
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->j:Landroid/widget/EditText;

    new-instance v0, Ljoa/zipper/editor/FileSelectorActivity$b;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/FileSelectorActivity$b;-><init>(Ljoa/zipper/editor/FileSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 54
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->g:Landroid/widget/Button;

    new-instance v0, Ljoa/zipper/editor/FileSelectorActivity$c;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/FileSelectorActivity$c;-><init>(Ljoa/zipper/editor/FileSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->h:Landroid/widget/Button;

    new-instance v0, Ljoa/zipper/editor/FileSelectorActivity$d;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/FileSelectorActivity$d;-><init>(Ljoa/zipper/editor/FileSelectorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    invoke-virtual {p0}, Landroid/app/ListActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f080115

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->o:Landroid/graphics/drawable/BitmapDrawable;

    .line 57
    invoke-virtual {p0}, Landroid/app/ListActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f08010b

    .line 58
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->p:Landroid/graphics/drawable/BitmapDrawable;

    .line 59
    new-instance p1, Ljava/util/Stack;

    invoke-direct {p1}, Ljava/util/Stack;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->s:Ljava/util/Stack;

    const/16 p1, -0x8000

    .line 60
    iput p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->d:I

    .line 61
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->a()V

    return-void

    :cond_1ab
    const-string p1, "MODE parameter must be OPEN , SAVE or DIR."

    .line 62
    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    invoke-virtual {p0}, Landroid/app/ListActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/app/ListActivity;->onDestroy()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/FileSelectorActivity;->t:Ljoa/zipper/editor/FileSelectorActivity$f;

    if-eqz v0, :cond_a

    .line 3
    invoke-virtual {v0}, Ljoa/zipper/editor/FileSelectorActivity$f;->b()V

    :cond_a
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-ne p1, v0, :cond_52

    .line 1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_4d

    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4d

    .line 2
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_49

    .line 4
    iget-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    iput-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity;->c:Ljava/lang/String;

    .line 5
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    .line 6
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->b()V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->s:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_45

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->s:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj/b/a/b/b;

    .line 9
    iget p2, p1, Lj/b/a/b/b;->a:I

    iput p2, p0, Ljoa/zipper/editor/FileSelectorActivity;->q:I

    .line 10
    iget p1, p1, Lj/b/a/b/b;->b:I

    iput p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->r:I

    .line 11
    :cond_45
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->a()V

    goto :goto_50

    .line 12
    :cond_49
    invoke-virtual {p0}, Landroid/app/ListActivity;->finish()V

    goto :goto_50

    .line 13
    :cond_4d
    invoke-virtual {p0}, Landroid/app/ListActivity;->finish()V

    :goto_50
    const/4 p1, 0x1

    return p1

    .line 14
    :cond_52
    invoke-super {p0, p1, p2}, Landroid/app/ListActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .registers 6

    .line 1
    invoke-super/range {p0 .. p5}, Landroid/app/ListActivity;->onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V

    .line 2
    invoke-virtual {p0}, Landroid/app/ListActivity;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 3
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    const-string p3, ".."

    .line 4
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string p3, "/"

    if-eqz p2, :cond_55

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->c:Ljava/lang/String;

    .line 6
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_33

    .line 8
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    goto :goto_35

    .line 9
    :cond_33
    iput-object p3, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    .line 10
    :goto_35
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->b()V

    .line 11
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->s:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_50

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->s:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj/b/a/b/b;

    .line 13
    iget p2, p1, Lj/b/a/b/b;->a:I

    iput p2, p0, Ljoa/zipper/editor/FileSelectorActivity;->q:I

    .line 14
    iget p1, p1, Lj/b/a/b/b;->b:I

    iput p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->r:I

    .line 15
    :cond_50
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->a()V

    goto/16 :goto_e8

    .line 16
    :cond_55
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_6c

    .line 17
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->c()V

    .line 18
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->b()V

    .line 19
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    .line 20
    invoke-direct {p0}, Ljoa/zipper/editor/FileSelectorActivity;->a()V

    goto/16 :goto_e8

    .line 21
    :cond_6c
    iget-object p2, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    const-string p4, "OPEN"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d6

    .line 22
    invoke-virtual {p0}, Landroid/app/ListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    .line 23
    iget-object p4, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_92

    .line 24
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_a6

    .line 25
    :cond_92
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Ljoa/zipper/editor/FileSelectorActivity;->b:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_a6
    const-string p3, "FILEPATH"

    .line 26
    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 27
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->l:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/4 p3, -0x1

    const-string p4, "CHARSET"

    if-eqz p1, :cond_ca

    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->l:Landroid/widget/Spinner;

    .line 28
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-eq p1, p3, :cond_ca

    .line 29
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->l:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_cf

    :cond_ca
    const-string p1, ""

    .line 30
    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 31
    :goto_cf
    invoke-virtual {p0, p3, p2}, Landroid/app/ListActivity;->setResult(ILandroid/content/Intent;)V

    .line 32
    invoke-virtual {p0}, Landroid/app/ListActivity;->finish()V

    goto :goto_e8

    .line 33
    :cond_d6
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    const-string p2, "SAVE"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e1

    goto :goto_e8

    .line 34
    :cond_e1
    iget-object p1, p0, Ljoa/zipper/editor/FileSelectorActivity;->a:Ljava/lang/String;

    const-string p2, "DIR"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :goto_e8
    return-void
.end method
