.class public Ljoa/zipper/editor/control/EmoticonDialog;
.super Landroid/app/Dialog;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Ljoa/zipper/editor/Main;

.field private b:Landroid/widget/TableLayout;

.field private c:Landroid/widget/ImageView;

.field private d:Landroid/widget/ImageView;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/Button;

.field private g:Landroid/widget/Button;

.field private h:Z

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private l:I

.field private m:Landroid/content/DialogInterface$OnCancelListener;

.field private n:Landroid/content/DialogInterface$OnClickListener;

.field private o:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->l:I

    const/4 v0, 0x1

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 4
    check-cast p1, Ljoa/zipper/editor/Main;

    iput-object p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    const/4 v1, 0x0

    .line 5
    iput-object v1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->m:Landroid/content/DialogInterface$OnCancelListener;

    .line 6
    iput-boolean v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->h:Z

    const v0, 0x104000a

    .line 7
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->i:Ljava/lang/String;

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    const/high16 v0, 0x1040000

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->j:Ljava/lang/String;

    .line 9
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->k:Ljava/util/ArrayList;

    return-void
.end method

.method private a()V
    .registers 3

    const v0, 0x7f0c0034

    .line 1
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    const v0, 0x7f090065

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableLayout;

    iput-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->b:Landroid/widget/TableLayout;

    const v0, 0x7f0900e2

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->f:Landroid/widget/Button;

    const v0, 0x7f090037

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->g:Landroid/widget/Button;

    const v0, 0x7f090027

    .line 5
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->c:Landroid/widget/ImageView;

    const v0, 0x7f090081

    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->d:Landroid/widget/ImageView;

    const v0, 0x7f0900e5

    .line 7
    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->e:Landroid/widget/TextView;

    .line 8
    iget-boolean v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->h:Z

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 9
    iget-boolean v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->h:Z

    if-eqz v0, :cond_54

    .line 10
    invoke-virtual {p0, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 11
    :cond_54
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->f:Landroid/widget/Button;

    iget-object v1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 12
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->g:Landroid/widget/Button;

    iget-object v1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 13
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->f:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->g:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->c:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 16
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->d:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->k:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/EmoticonDialog;->a(Ljava/util/ArrayList;)V

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, v0}, Ljoa/zipper/editor/control/EmoticonDialog;->a(I)V

    return-void
.end method

.method private a(I)V
    .registers 7

    mul-int/lit8 v0, p1, 0x10

    .line 63
    iget-object v1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_b

    return-void

    :cond_b
    if-gez p1, :cond_e

    return-void

    :cond_e
    add-int/lit8 v1, v0, 0x10

    .line 64
    iget-object v2, p0, Ljoa/zipper/editor/control/EmoticonDialog;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v1, v2, :cond_1e

    .line 65
    iget-object v1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_1e
    sub-int v2, v1, v0

    .line 66
    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_23
    if-ge v0, v1, :cond_34

    .line 67
    iget-object v4, p0, Ljoa/zipper/editor/control/EmoticonDialog;->k:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    aput-object v4, v2, v3

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 68
    :cond_34
    invoke-direct {p0, v2}, Ljoa/zipper/editor/control/EmoticonDialog;->a([Ljava/lang/String;)V

    .line 69
    iput p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->l:I

    .line 70
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->e:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private a(Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 19
    :try_start_1
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    iget-object v3, p0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v3}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "emoticon.txt"

    .line 20
    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_19} :catch_48
    .catchall {:try_start_1 .. :try_end_19} :catchall_41

    .line 21
    :goto_19
    :try_start_19
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_38

    .line 22
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 23
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2a

    goto :goto_19

    :cond_2a
    const/4 v2, 0x0

    .line 24
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x23

    if-ne v2, v3, :cond_34

    goto :goto_19

    .line 25
    :cond_34
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_37} :catch_3f
    .catchall {:try_start_19 .. :try_end_37} :catchall_3c

    goto :goto_19

    .line 26
    :cond_38
    :try_start_38
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3b} :catch_4e

    goto :goto_4e

    :catchall_3c
    move-exception p1

    move-object v0, v1

    goto :goto_42

    :catch_3f
    move-object v0, v1

    goto :goto_49

    :catchall_41
    move-exception p1

    :goto_42
    if-eqz v0, :cond_47

    :try_start_44
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_47

    .line 27
    :catch_47
    :cond_47
    throw p1

    :catch_48
    nop

    :goto_49
    if-eqz v0, :cond_4e

    .line 28
    :try_start_4b
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_4e} :catch_4e

    :catch_4e
    :cond_4e
    :goto_4e
    return-void
.end method

.method private a([Ljava/lang/String;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 29
    iget-object v2, v0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-static {v2, v3}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result v2

    float-to-int v2, v2

    .line 30
    iget-object v3, v0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    const/high16 v4, 0x42480000    # 50.0f

    invoke-static {v3, v4}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result v3

    float-to-int v3, v3

    .line 31
    iget-object v4, v0, Ljoa/zipper/editor/control/EmoticonDialog;->b:Landroid/widget/TableLayout;

    invoke-virtual {v4}, Landroid/widget/TableLayout;->removeAllViewsInLayout()V

    .line 32
    array-length v4, v1

    new-array v4, v4, [Landroid/widget/TextView;

    const/4 v6, 0x0

    .line 33
    :goto_1f
    array-length v7, v1

    if-ge v6, v7, :cond_117

    .line 34
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aput-object v7, v4, v6

    .line 35
    aget-object v7, v4, v6

    aget-object v8, v1, v6

    invoke-virtual {v8}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 36
    aget-object v7, v4, v6

    const-string v8, "#7F7F7F"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 37
    aget-object v7, v4, v6

    const v9, 0x7f080103

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 38
    aget-object v7, v4, v6

    const/16 v10, 0x11

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 39
    aget-object v7, v4, v6

    const-string v11, "#AFFFFFFF"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v7, v13, v13, v13, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 40
    aget-object v7, v4, v6

    aget-object v12, v1, v6

    invoke-virtual {v12}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 41
    aget-object v7, v4, v6

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v7, -0x2

    const/4 v12, -0x1

    if-eqz v6, :cond_a1

    .line 42
    rem-int/lit8 v14, v6, 0x4

    const/4 v15, 0x3

    if-ne v14, v15, :cond_a1

    .line 43
    new-instance v8, Landroid/widget/TableRow;

    iget-object v9, v0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    invoke-direct {v8, v9}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance v9, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v9, v2, v7}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/widget/TableRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_85
    if-ltz v15, :cond_96

    sub-int v7, v6, v15

    .line 45
    aget-object v7, v4, v7

    new-instance v9, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v9, v2, v3, v13}, Landroid/widget/TableRow$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v7, v9}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v15, v15, -0x1

    goto :goto_85

    .line 46
    :cond_96
    iget-object v7, v0, Ljoa/zipper/editor/control/EmoticonDialog;->b:Landroid/widget/TableLayout;

    new-instance v9, Landroid/widget/TableLayout$LayoutParams;

    invoke-direct {v9, v12, v12}, Landroid/widget/TableLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/TableLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_113

    .line 47
    :cond_a1
    array-length v14, v1

    add-int/lit8 v14, v14, -0x1

    if-ne v6, v14, :cond_113

    .line 48
    div-int/lit8 v14, v6, 0x4

    mul-int/lit8 v14, v14, 0x4

    .line 49
    new-instance v15, Landroid/widget/TableRow;

    iget-object v5, v0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    invoke-direct {v15, v5}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 50
    new-instance v5, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v5, v2, v7}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v5}, Landroid/widget/TableRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x0

    :goto_ba
    if-gt v14, v6, :cond_cc

    .line 51
    aget-object v7, v4, v14

    new-instance v12, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v12, v2, v3, v13}, Landroid/widget/TableRow$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v7, v12}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v14, v14, 0x1

    const/4 v12, -0x1

    goto :goto_ba

    :cond_cc
    const/4 v7, 0x0

    :goto_cd
    rsub-int/lit8 v12, v5, 0x4

    if-ge v7, v12, :cond_108

    .line 52
    new-instance v12, Landroid/widget/TextView;

    iget-object v14, v0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    invoke-direct {v12, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, ""

    .line 53
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 55
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 56
    invoke-virtual {v12, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 57
    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v12, v13, v13, v13, v14}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 58
    aget-object v14, v1, v6

    invoke-virtual {v14}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 59
    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    new-instance v14, Landroid/widget/TableRow$LayoutParams;

    invoke-direct {v14, v2, v3, v13}, Landroid/widget/TableRow$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v12, v14}, Landroid/widget/TableRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_cd

    .line 61
    :cond_108
    iget-object v5, v0, Ljoa/zipper/editor/control/EmoticonDialog;->b:Landroid/widget/TableLayout;

    new-instance v7, Landroid/widget/TableLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/TableLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v15, v7}, Landroid/widget/TableLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_113
    :goto_113
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1f

    :cond_117
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljoa/zipper/editor/control/EmoticonDialog;
    .registers 2

    return-object p0
.end method

.method public a(Z)Ljoa/zipper/editor/control/EmoticonDialog;
    .registers 2

    .line 62
    iput-boolean p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->h:Z

    return-object p0
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->m:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_7
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->f:Landroid/widget/Button;

    if-ne p1, v0, :cond_14

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->n:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_10

    const/4 v0, -0x1

    .line 3
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 4
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_55

    .line 5
    :cond_10
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_55

    .line 6
    :cond_14
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->g:Landroid/widget/Button;

    if-ne p1, v0, :cond_28

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->o:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_24

    const/4 v0, -0x2

    .line 8
    invoke-interface {p1, p0, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 9
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_55

    .line 10
    :cond_24
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_55

    .line 11
    :cond_28
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->d:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_34

    .line 12
    iget p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->l:I

    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/EmoticonDialog;->a(I)V

    goto :goto_55

    .line 13
    :cond_34
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->c:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_40

    .line 14
    iget p1, p0, Ljoa/zipper/editor/control/EmoticonDialog;->l:I

    add-int/lit8 p1, p1, -0x1

    invoke-direct {p0, p1}, Ljoa/zipper/editor/control/EmoticonDialog;->a(I)V

    goto :goto_55

    .line 15
    :cond_40
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_55

    .line 16
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_55

    .line 17
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_55

    .line 18
    check-cast p1, Ljava/lang/String;

    .line 19
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->a:Ljoa/zipper/editor/Main;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;)V

    :cond_55
    :goto_55
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/control/EmoticonDialog;->a()V

    return-void
.end method

.method protected onStop()V
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/control/EmoticonDialog;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
