.class public Ljoa/zipper/editor/v/g;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 4
    .param p0    # I
        .annotation build Landroidx/annotation/AttrRes;
        .end annotation
    .end param
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p0, v0, v1

    .line 49
    invoke-virtual {p1, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 50
    :try_start_a
    invoke-virtual {p0, v1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-eqz v0, :cond_18

    .line 51
    invoke-static {p1, v0}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_1d

    .line 52
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object p1

    :cond_18
    const/4 p1, 0x0

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object p1

    :catchall_1d
    move-exception p1

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 53
    throw p1
.end method

.method public static a(Landroid/content/Context;Landroid/widget/Spinner;Landroid/widget/Spinner;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1
    invoke-static {}, Lj/b/a/d/h/a;->b()Ljava/lang/String;

    move-result-object v3

    .line 2
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_12

    const-string v3, ""

    .line 3
    :cond_12
    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    const-string v5, ")"

    const/high16 v6, 0x41200000    # 10.0f

    const-string v7, "("

    const/16 v10, 0x21

    if-eqz v1, :cond_8d

    .line 4
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f030002

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v11

    .line 5
    array-length v12, v11

    new-array v12, v12, [Ljava/lang/CharSequence;

    const/4 v13, 0x0

    .line 6
    :goto_2f
    array-length v14, v11

    if-ge v13, v14, :cond_82

    .line 7
    new-instance v14, Landroid/text/SpannableStringBuilder;

    aget-object v15, v11, v13

    invoke-direct {v14, v15}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 8
    aget-object v15, v11, v13

    invoke-virtual {v15, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v15

    if-lez v15, :cond_7d

    .line 9
    aget-object v16, v11, v13

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v9

    .line 10
    new-instance v8, Landroid/text/style/AbsoluteSizeSpan;

    invoke-static {v0, v6}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result v4

    float-to-int v4, v4

    invoke-direct {v8, v4}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v14, v8, v15, v9, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 11
    invoke-static {v3}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7d

    .line 12
    aget-object v4, v11, v13

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7d

    .line 13
    aget-object v4, v11, v13

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_7d

    if-le v4, v15, :cond_7d

    .line 14
    new-instance v8, Landroid/text/style/BackgroundColorSpan;

    const v9, -0x890140

    invoke-direct {v8, v9}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v14, v8, v15, v4, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 15
    :cond_7d
    aput-object v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_2f

    .line 16
    :cond_82
    new-instance v4, Landroid/widget/ArrayAdapter;

    const v8, 0x7f0c0021

    invoke-direct {v4, v0, v8, v12}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 17
    invoke-virtual {v1, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    :cond_8d
    if-eqz v2, :cond_100

    .line 18
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f030004

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 19
    array-length v4, v1

    new-array v4, v4, [Ljava/lang/CharSequence;

    const/4 v9, 0x0

    .line 20
    :goto_9e
    array-length v8, v1

    if-ge v9, v8, :cond_f5

    .line 21
    new-instance v8, Landroid/text/SpannableStringBuilder;

    aget-object v11, v1, v9

    invoke-direct {v8, v11}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 22
    aget-object v11, v1, v9

    invoke-virtual {v11, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    if-lez v11, :cond_ed

    .line 23
    aget-object v12, v1, v9

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    .line 24
    new-instance v13, Landroid/text/style/AbsoluteSizeSpan;

    invoke-static {v0, v6}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result v14

    float-to-int v14, v14

    invoke-direct {v13, v14}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v8, v13, v11, v12, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 25
    invoke-static {v3}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_ed

    .line 26
    aget-object v12, v1, v9

    invoke-virtual {v12}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_ed

    .line 27
    aget-object v12, v1, v9

    invoke-virtual {v12, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v12

    if-lez v12, :cond_ed

    if-le v12, v11, :cond_ed

    .line 28
    new-instance v13, Landroid/text/style/BackgroundColorSpan;

    const v14, -0x890140

    invoke-direct {v13, v14}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v8, v13, v11, v12, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_f0

    :cond_ed
    const v14, -0x890140

    .line 29
    :goto_f0
    aput-object v8, v4, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_9e

    .line 30
    :cond_f5
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v3, 0x7f0c0021

    invoke-direct {v1, v0, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 31
    invoke-virtual {v2, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    :cond_100
    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/widget/Spinner;[Ljava/lang/String;Z)V
    .registers 13

    .line 32
    invoke-static {}, Lj/b/a/d/h/a;->b()Ljava/lang/String;

    move-result-object v0

    .line 33
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string v0, ""

    .line 34
    :cond_c
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_85

    .line 35
    array-length v1, p2

    new-array v1, v1, [Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, -0x1

    .line 36
    :goto_17
    array-length v4, p2

    if-ge v2, v4, :cond_73

    .line 37
    new-instance v4, Landroid/text/SpannableStringBuilder;

    aget-object v5, p2, v2

    invoke-direct {v4, v5}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 38
    aget-object v5, p2, v2

    const-string v6, "("

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_6e

    .line 39
    aget-object v6, p2, v2

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    .line 40
    new-instance v7, Landroid/text/style/AbsoluteSizeSpan;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {p0, v8}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result v8

    float-to-int v8, v8

    invoke-direct {v7, v8}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    const/16 v8, 0x21

    invoke-virtual {v4, v7, v5, v6, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 41
    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6e

    .line 42
    aget-object v6, p2, v2

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6e

    .line 43
    aget-object v3, p2, v2

    const-string v6, ")"

    invoke-virtual {v3, v6}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_6d

    if-le v3, v5, :cond_6d

    .line 44
    new-instance v6, Landroid/text/style/BackgroundColorSpan;

    const v7, -0x890140

    invoke-direct {v6, v7}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v6, v5, v3, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_6d
    move v3, v2

    .line 45
    :cond_6e
    aput-object v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 46
    :cond_73
    new-instance p2, Landroid/widget/ArrayAdapter;

    const v0, 0x7f0c0021

    invoke-direct {p2, p0, v0, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 47
    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    if-ltz v3, :cond_85

    if-nez p3, :cond_85

    .line 48
    invoke-virtual {p1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_85
    return-void
.end method

.method public static a(Landroid/view/View;Landroid/content/Context;)V
    .registers 4

    const v0, 0x7f040161

    .line 54
    invoke-static {v0, p1}, Ljoa/zipper/editor/v/g;->a(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_13

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_13

    .line 56
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_19

    :cond_13
    const p1, 0x1080062

    .line 57
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_19
    return-void
.end method
