.class public Ljoa/zipper/editor/t/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/t/b$f;,
        Ljoa/zipper/editor/t/b$e;
    }
.end annotation


# instance fields
.field private a:Landroid/app/AlertDialog;

.field private b:Lj/b/a/a/d/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj/b/a/a/d/a<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private d:Landroid/widget/Spinner;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/t/b;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/t/b;->b()V

    return-void
.end method

.method static synthetic b(Ljoa/zipper/editor/t/b;)Ljava/util/HashMap;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    return-object p0
.end method

.method private b()V
    .registers 4

    .line 2
    :try_start_0
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    iget-object v1, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    .line 3
    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v1

    .line 4
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 5
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_33

    .line 6
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->g:Landroid/widget/EditText;

    .line 9
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 10
    invoke-static {v1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_3f

    .line 11
    :cond_33
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->g:Landroid/widget/EditText;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;I)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3a} :catch_3b

    goto :goto_3f

    :catch_3b
    move-exception v0

    .line 12
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method static synthetic c(Ljoa/zipper/editor/t/b;)Landroid/widget/Spinner;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    return-object p0
.end method

.method private c()V
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->a:Landroid/app/AlertDialog;

    if-eqz v0, :cond_a

    .line 3
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/t/b;->a:Landroid/app/AlertDialog;

    .line 5
    :cond_a
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    if-eqz v0, :cond_11

    .line 6
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_11
    return-void
.end method

.method static synthetic d(Ljoa/zipper/editor/t/b;)Landroid/widget/EditText;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/t/b;->g:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic e(Ljoa/zipper/editor/t/b;)Lj/b/a/a/d/a;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/t/b;->b:Lj/b/a/a/d/a;

    return-object p0
.end method

.method static synthetic f(Ljoa/zipper/editor/t/b;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/t/b;->c()V

    return-void
.end method


# virtual methods
.method public synthetic a()V
    .registers 3

    .line 42
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->g:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Lj/b/a/a/d/a;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lj/b/a/a/d/a<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2
    iput-object p5, p0, Ljoa/zipper/editor/t/b;->b:Lj/b/a/a/d/a;

    .line 3
    iput-object p4, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    const-string p4, "layout_inflater"

    .line 4
    invoke-virtual {p1, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/view/LayoutInflater;

    const/4 p5, 0x0

    const v0, 0x7f0c0068

    const/4 v1, 0x0

    .line 5
    invoke-virtual {p4, v0, v1, p5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/view/ViewGroup;

    const v0, 0x7f09007f

    .line 6
    invoke-virtual {p4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    const v0, 0x7f0900a1

    .line 7
    invoke-virtual {p4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/t/b;->e:Landroid/widget/TextView;

    const v0, 0x7f0900ff

    .line 8
    invoke-virtual {p4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/t/b;->f:Landroid/widget/TextView;

    const v0, 0x7f09007e

    .line 9
    invoke-virtual {p4, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Ljoa/zipper/editor/t/b;->g:Landroid/widget/EditText;

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->e:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 11
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->f:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    new-instance v1, Ljoa/zipper/editor/t/b$a;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/t/b$a;-><init>(Ljoa/zipper/editor/t/b;)V

    .line 13
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    if-eqz v0, :cond_d6

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_d6

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 16
    iget-object v1, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_86

    .line 17
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_86

    .line 18
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 19
    :goto_78
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_86

    .line 20
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_78

    .line 21
    :cond_86
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    const v1, 0x7f0e005c

    .line 22
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 23
    invoke-virtual {v0, p5, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 24
    iget-object v2, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    const-string v3, ""

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, -0x1

    .line 25
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c0

    .line 26
    :goto_a1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p5, v2, :cond_c0

    .line 27
    iget-object v2, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_bd

    .line 28
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bd

    move v1, p5

    goto :goto_c0

    :cond_bd
    add-int/lit8 p5, p5, 0x1

    goto :goto_a1

    .line 29
    :cond_c0
    :goto_c0
    iget-object p2, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    new-instance p5, Ljoa/zipper/editor/t/b$e;

    iget-object v2, p0, Ljoa/zipper/editor/t/b;->c:Ljava/util/HashMap;

    invoke-direct {p5, p0, p1, v0, v2}, Ljoa/zipper/editor/t/b$e;-><init>(Ljoa/zipper/editor/t/b;Landroid/content/Context;Ljava/util/List;Ljava/util/Map;)V

    invoke-virtual {p2, p5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    if-ltz v1, :cond_d3

    .line 30
    iget-object p2, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    invoke-virtual {p2, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 31
    :cond_d3
    invoke-direct {p0}, Ljoa/zipper/editor/t/b;->b()V

    .line 32
    :cond_d6
    iget-object p2, p0, Ljoa/zipper/editor/t/b;->g:Landroid/widget/EditText;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 33
    iget-object p2, p0, Ljoa/zipper/editor/t/b;->g:Landroid/widget/EditText;

    new-instance p3, Ljoa/zipper/editor/t/a;

    invoke-direct {p3, p0}, Ljoa/zipper/editor/t/a;-><init>(Ljoa/zipper/editor/t/b;)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    .line 34
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p1, "Select a font"

    .line 35
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 36
    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f0e0105

    .line 37
    new-instance p3, Ljoa/zipper/editor/t/b$b;

    invoke-direct {p3, p0}, Ljoa/zipper/editor/t/b$b;-><init>(Ljoa/zipper/editor/t/b;)V

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f0e0033

    .line 38
    new-instance p3, Ljoa/zipper/editor/t/b$c;

    invoke-direct {p3, p0}, Ljoa/zipper/editor/t/b$c;-><init>(Ljoa/zipper/editor/t/b;)V

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 39
    new-instance p1, Ljoa/zipper/editor/t/b$d;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/t/b$d;-><init>(Ljoa/zipper/editor/t/b;)V

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f08011e

    .line 40
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 41
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/t/b;->a:Landroid/app/AlertDialog;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->e:Landroid/widget/TextView;

    const/4 v1, -0x1

    if-ne v0, p1, :cond_1f

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getCount()I

    move-result p1

    if-lez p1, :cond_46

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-eq p1, v1, :cond_46

    if-lez p1, :cond_46

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_46

    .line 5
    :cond_1f
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->f:Landroid/widget/TextView;

    if-ne v0, p1, :cond_46

    .line 6
    iget-object p1, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getCount()I

    move-result p1

    if-lez p1, :cond_46

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-eq p1, v1, :cond_46

    if-ltz p1, :cond_46

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    .line 9
    invoke-virtual {v0}, Landroid/widget/Spinner;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_46

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/t/b;->d:Landroid/widget/Spinner;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_46
    :goto_46
    return-void
.end method
