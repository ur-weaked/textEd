.class public Ljoa/zipper/editor/text/DynamicLayout;
.super Ljoa/zipper/editor/text/Layout;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;,
        Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;
    }
.end annotation


# static fields
.field private static H:Ljoa/zipper/editor/text/StaticLayout;

.field private static I:Ljava/lang/Object;


# instance fields
.field private A:Ljoa/zipper/editor/text/PackedIntVector;

.field private B:I

.field private C:I

.field private D:I

.field private E:I

.field private F:Z

.field private G:Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;

.field private t:Ljoa/zipper/editor/text/StaticLayout;

.field private u:Ljava/lang/CharSequence;

.field private v:Ljava/lang/CharSequence;

.field private w:Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

.field private x:Z

.field private y:I

.field private z:Ljoa/zipper/editor/text/TextUtils$TruncateAt;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/StaticLayout;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljoa/zipper/editor/text/StaticLayout;-><init>(Z)V

    sput-object v0, Ljoa/zipper/editor/text/DynamicLayout;->H:Ljoa/zipper/editor/text/StaticLayout;

    .line 2
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/DynamicLayout;->I:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZLjoa/zipper/editor/u/a;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Landroid/text/TextPaint;",
            "I",
            "Ljoa/zipper/editor/text/Layout$Alignment;",
            "FFZZ",
            "Ljoa/zipper/editor/u/a<",
            "Ljoa/zipper/editor/text/DynamicLayout;",
            ">;)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    .line 1
    invoke-direct/range {v0 .. v10}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZLjoa/zipper/editor/u/a;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;IZLjoa/zipper/editor/text/TextView;ZLjoa/zipper/editor/u/a;)V
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Landroid/text/TextPaint;",
            "I",
            "Ljoa/zipper/editor/text/Layout$Alignment;",
            "FFZ",
            "Ljoa/zipper/editor/text/TextUtils$TruncateAt;",
            "IZ",
            "Ljoa/zipper/editor/text/TextView;",
            "Z",
            "Ljoa/zipper/editor/u/a<",
            "Ljoa/zipper/editor/text/DynamicLayout;",
            ">;)V"
        }
    .end annotation

    move-object v7, p0

    move-object/from16 v8, p1

    move-object v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    .line 4
    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/text/Layout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FF)V

    const/4 v0, 0x0

    .line 5
    iput-object v0, v7, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    const/4 v0, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    cmpl-float v3, p6, v1

    if-nez v3, :cond_26

    const/4 v3, 0x0

    cmpl-float v3, p7, v3

    if-eqz v3, :cond_24

    goto :goto_26

    :cond_24
    const/4 v3, 0x0

    goto :goto_27

    :cond_26
    :goto_26
    const/4 v3, 0x1

    .line 6
    :goto_27
    iput-object v8, v7, Ljoa/zipper/editor/text/DynamicLayout;->u:Ljava/lang/CharSequence;

    move-object/from16 v4, p2

    .line 7
    iput-object v4, v7, Ljoa/zipper/editor/text/DynamicLayout;->v:Ljava/lang/CharSequence;

    .line 8
    new-instance v4, Ljoa/zipper/editor/text/PackedIntVector;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Ljoa/zipper/editor/text/PackedIntVector;-><init>(I)V

    iput-object v4, v7, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    move/from16 v4, p4

    .line 9
    iput v4, v7, Ljoa/zipper/editor/text/DynamicLayout;->y:I

    move-object/from16 v4, p9

    .line 10
    iput-object v4, v7, Ljoa/zipper/editor/text/DynamicLayout;->z:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    move/from16 v4, p11

    .line 11
    invoke-virtual {p0, v4}, Ljoa/zipper/editor/text/Layout;->setShowTab(Z)V

    move/from16 v4, p8

    .line 12
    iput-boolean v4, v7, Ljoa/zipper/editor/text/DynamicLayout;->x:Z

    move/from16 v4, p13

    .line 13
    iput-boolean v4, v7, Ljoa/zipper/editor/text/DynamicLayout;->F:Z

    new-array v4, v5, [I

    .line 14
    fill-array-data v4, :array_c0

    .line 15
    invoke-virtual/range {p3 .. p3}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v5

    .line 16
    iget v6, v5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 17
    iget v5, v5, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    if-eqz v3, :cond_79

    sub-int v3, v5, v6

    int-to-float v3, v3

    sub-float v1, p6, v1

    mul-float v3, v3, v1

    add-float v3, v3, p7

    float-to-double v9, v3

    const-wide/16 v11, 0x0

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    cmpl-double v1, v9, v11

    if-ltz v1, :cond_71

    .line 18
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v9, v13

    double-to-int v1, v9

    goto :goto_7a

    .line 19
    :cond_71
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    neg-double v9, v9

    add-double/2addr v9, v13

    double-to-int v1, v9

    neg-int v1, v1

    goto :goto_7a

    :cond_79
    const/4 v1, 0x0

    :goto_7a
    sub-int v3, v5, v6

    add-int/2addr v3, v1

    .line 20
    iput v3, v7, Ljoa/zipper/editor/text/DynamicLayout;->D:I

    add-int/2addr v5, v1

    .line 21
    iput v5, v7, Ljoa/zipper/editor/text/DynamicLayout;->E:I

    .line 22
    iget-object v1, v7, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v1, v2, v4}, Ljoa/zipper/editor/text/PackedIntVector;->insertAt(I[I)V

    .line 23
    iget-object v1, v7, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v1, v0, v4}, Ljoa/zipper/editor/text/PackedIntVector;->insertAt(I[I)V

    .line 24
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    invoke-virtual {v0}, Ljoa/zipper/editor/AbcTextEditor;->c()Ljoa/zipper/editor/Main;

    move-result-object v0

    if-eqz v0, :cond_be

    .line 25
    iget-object v1, v7, Ljoa/zipper/editor/text/DynamicLayout;->G:Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;

    if-eqz v1, :cond_9b

    .line 26
    invoke-virtual {v1}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->stopTask()V

    .line 27
    :cond_9b
    instance-of v1, v8, Landroid/text/Spannable;

    if-eqz v1, :cond_b2

    if-eqz v0, :cond_b2

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_b2

    if-eqz v8, :cond_b2

    .line 28
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_b2

    .line 29
    invoke-virtual {v0}, Ljoa/zipper/editor/Main;->l()V

    .line 30
    :cond_b2
    new-instance v0, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;

    move-object/from16 v1, p14

    invoke-direct {v0, p0, v8, p0, v1}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;-><init>(Ljoa/zipper/editor/text/DynamicLayout;Ljava/lang/CharSequence;Ljoa/zipper/editor/text/DynamicLayout;Ljoa/zipper/editor/u/a;)V

    iput-object v0, v7, Ljoa/zipper/editor/text/DynamicLayout;->G:Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;

    .line 31
    invoke-virtual {v0}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->startTask()V

    :cond_be
    return-void

    nop

    :array_c0
    .array-data 4
        0x40000000    # 2.0f
        0x1
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;IZZLjoa/zipper/editor/u/a;)V
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Landroid/text/TextPaint;",
            "I",
            "Ljoa/zipper/editor/text/Layout$Alignment;",
            "FFZ",
            "Ljoa/zipper/editor/text/TextUtils$TruncateAt;",
            "IZZ",
            "Ljoa/zipper/editor/u/a<",
            "Ljoa/zipper/editor/text/DynamicLayout;",
            ">;)V"
        }
    .end annotation

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v13, p12

    move-object/from16 v14, p13

    .line 3
    invoke-direct/range {v0 .. v14}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;IZLjoa/zipper/editor/text/TextView;ZLjoa/zipper/editor/u/a;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZLjoa/zipper/editor/u/a;)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Landroid/text/TextPaint;",
            "I",
            "Ljoa/zipper/editor/text/Layout$Alignment;",
            "FFZZ",
            "Ljoa/zipper/editor/u/a<",
            "Ljoa/zipper/editor/text/DynamicLayout;",
            ">;)V"
        }
    .end annotation

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v12, p9

    move-object/from16 v13, p10

    .line 2
    invoke-direct/range {v0 .. v13}, Ljoa/zipper/editor/text/DynamicLayout;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZLjoa/zipper/editor/text/TextUtils$TruncateAt;IZZLjoa/zipper/editor/u/a;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/text/DynamicLayout;)Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;
    .registers 1

    .line 2
    iget-object p0, p0, Ljoa/zipper/editor/text/DynamicLayout;->w:Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

    return-object p0
.end method

.method static synthetic a(Ljoa/zipper/editor/text/DynamicLayout;Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;)Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/text/DynamicLayout;->w:Ljoa/zipper/editor/text/DynamicLayout$ChangeWatcher;

    return-object p1
.end method

.method private a(Ljava/lang/CharSequence;III)V
    .registers 32

    move-object/from16 v1, p0

    .line 4
    iget-object v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->u:Ljava/lang/CharSequence;

    move-object/from16 v2, p1

    if-eq v2, v0, :cond_9

    return-void

    .line 5
    :cond_9
    iget-object v3, v1, Ljoa/zipper/editor/text/DynamicLayout;->v:Ljava/lang/CharSequence;

    .line 6
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/lit8 v2, p2, -0x1

    const/16 v4, 0xa

    .line 7
    invoke-static {v3, v4, v2}, Ljoa/zipper/editor/text/TextUtils;->lastIndexOf(Ljava/lang/CharSequence;CI)I

    move-result v2

    const/4 v14, 0x1

    if-gez v2, :cond_1c

    const/4 v2, 0x0

    goto :goto_1d

    :cond_1c
    add-int/2addr v2, v14

    :goto_1d
    sub-int v2, p2, v2

    add-int v5, p3, v2

    add-int v6, p4, v2

    sub-int v2, p2, v2

    add-int v7, v2, v6

    .line 8
    invoke-static {v3, v4, v7}, Ljoa/zipper/editor/text/TextUtils;->indexOf(Ljava/lang/CharSequence;CI)I

    move-result v4

    if-gez v4, :cond_2f

    move v4, v0

    goto :goto_30

    :cond_2f
    add-int/2addr v4, v14

    :goto_30
    sub-int/2addr v4, v7

    add-int/2addr v5, v4

    add-int/2addr v6, v4

    .line 9
    instance-of v4, v3, Landroid/text/Spanned;

    if-eqz v4, :cond_6c

    .line 10
    move-object v4, v3

    check-cast v4, Landroid/text/Spanned;

    :cond_3a
    add-int v7, v2, v6

    .line 11
    const-class v8, Ljoa/zipper/editor/text/style/WrapTogetherSpan;

    invoke-interface {v4, v2, v7, v8}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 12
    :goto_44
    array-length v10, v7

    if-ge v8, v10, :cond_6a

    iget-boolean v10, v1, Ljoa/zipper/editor/text/Layout;->a:Z

    if-nez v10, :cond_6a

    .line 13
    aget-object v10, v7, v8

    invoke-interface {v4, v10}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v10

    .line 14
    aget-object v11, v7, v8

    invoke-interface {v4, v11}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v11

    if-ge v10, v2, :cond_5f

    sub-int v9, v2, v10

    add-int/2addr v5, v9

    add-int/2addr v6, v9

    sub-int/2addr v2, v9

    const/4 v9, 0x1

    :cond_5f
    add-int v10, v2, v6

    if-le v11, v10, :cond_67

    sub-int/2addr v11, v10

    add-int/2addr v5, v11

    add-int/2addr v6, v11

    const/4 v9, 0x1

    :cond_67
    add-int/lit8 v8, v8, 0x1

    goto :goto_44

    :cond_6a
    if-nez v9, :cond_3a

    :cond_6c
    move v4, v2

    move/from16 v17, v5

    move/from16 v18, v6

    .line 15
    iget-boolean v2, v1, Ljoa/zipper/editor/text/Layout;->a:Z

    if-eqz v2, :cond_76

    return-void

    .line 16
    :cond_76
    invoke-virtual {v1, v4}, Ljoa/zipper/editor/text/DynamicLayout;->getLineForOffset(I)I

    move-result v13

    .line 17
    invoke-virtual {v1, v13}, Ljoa/zipper/editor/text/DynamicLayout;->getLineTop(I)I

    add-int v2, v4, v17

    .line 18
    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/DynamicLayout;->getLineForOffset(I)I

    move-result v2

    add-int v12, v4, v18

    if-ne v12, v0, :cond_8b

    .line 19
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/DynamicLayout;->getLineCount()I

    move-result v2

    :cond_8b
    move v11, v2

    .line 20
    invoke-virtual {v1, v11}, Ljoa/zipper/editor/text/DynamicLayout;->getLineTop(I)I

    .line 21
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/DynamicLayout;->getLineCount()I

    move-result v2

    if-ne v11, v2, :cond_98

    const/16 v19, 0x1

    goto :goto_9a

    :cond_98
    const/16 v19, 0x0

    .line 22
    :goto_9a
    iget-boolean v2, v1, Ljoa/zipper/editor/text/Layout;->a:Z

    if-eqz v2, :cond_9f

    return-void

    :cond_9f
    const/4 v10, 0x0

    .line 23
    :try_start_a0
    sget-object v2, Ljoa/zipper/editor/text/DynamicLayout;->I:Ljava/lang/Object;

    monitor-enter v2
    :try_end_a3
    .catchall {:try_start_a0 .. :try_end_a3} :catchall_1fd

    .line 24
    :try_start_a3
    sget-object v5, Ljoa/zipper/editor/text/DynamicLayout;->H:Ljoa/zipper/editor/text/StaticLayout;

    iput-object v5, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    .line 25
    sput-object v10, Ljoa/zipper/editor/text/DynamicLayout;->H:Ljoa/zipper/editor/text/StaticLayout;

    .line 26
    monitor-exit v2
    :try_end_aa
    .catchall {:try_start_a3 .. :try_end_aa} :catchall_1f5

    if-nez v5, :cond_b3

    .line 27
    :try_start_ac
    new-instance v2, Ljoa/zipper/editor/text/StaticLayout;

    invoke-direct {v2, v14}, Ljoa/zipper/editor/text/StaticLayout;-><init>(Z)V

    iput-object v2, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    .line 28
    :cond_b3
    iget-object v2, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    .line 29
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getWidth()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getAlignment()Ljoa/zipper/editor/text/Layout$Alignment;

    move-result-object v8

    .line 30
    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getSpacingMultiplier()F

    move-result v9

    invoke-virtual/range {p0 .. p0}, Ljoa/zipper/editor/text/Layout;->getSpacingAdd()F

    move-result v16

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v22, 0x0

    iget v5, v1, Ljoa/zipper/editor/text/DynamicLayout;->y:I

    int-to-float v5, v5

    iget-object v15, v1, Ljoa/zipper/editor/text/DynamicLayout;->z:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    move/from16 p2, v13

    iget-boolean v13, v1, Ljoa/zipper/editor/text/Layout;->l:Z
    :try_end_d8
    .catchall {:try_start_ac .. :try_end_d8} :catchall_1fd

    move/from16 v23, v5

    move v5, v12

    move/from16 v10, v16

    move/from16 v24, v11

    move/from16 v11, v20

    move/from16 v25, v12

    move/from16 v12, v21

    move/from16 v26, p2

    move/from16 v16, v13

    move/from16 v13, v22

    const/16 v20, 0x1

    move/from16 v14, v23

    .line 31
    :try_start_ef
    invoke-virtual/range {v2 .. v16}, Ljoa/zipper/editor/text/StaticLayout;->a(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILjoa/zipper/editor/text/Layout$Alignment;FFZZZFLjoa/zipper/editor/text/TextUtils$TruncateAt;Z)V

    .line 32
    iget-boolean v2, v1, Ljoa/zipper/editor/text/Layout;->a:Z
    :try_end_f4
    .catchall {:try_start_ef .. :try_end_f4} :catchall_1f2

    if-eqz v2, :cond_fa

    const/4 v3, 0x0

    .line 33
    iput-object v3, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    return-void

    :cond_fa
    const/4 v3, 0x0

    .line 34
    :try_start_fb
    iget-object v2, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v2}, Ljoa/zipper/editor/text/StaticLayout;->getLineCount()I

    move-result v2

    move/from16 v4, v25

    if-eq v4, v0, :cond_111

    .line 35
    iget-object v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    add-int/lit8 v5, v2, -0x1

    .line 36
    invoke-virtual {v0, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineStart(I)I

    move-result v0

    if-ne v0, v4, :cond_111

    add-int/lit8 v2, v2, -0x1

    .line 37
    :cond_111
    iget-object v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    move/from16 v4, v26

    sub-int v11, v24, v4

    invoke-virtual {v0, v4, v11}, Ljoa/zipper/editor/text/PackedIntVector;->deleteAt(II)V

    .line 38
    iget-boolean v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->x:Z

    if-eqz v0, :cond_128

    if-nez v4, :cond_128

    .line 39
    iget-object v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/StaticLayout;->getTopPadding()I

    move-result v0

    .line 40
    iput v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->B:I

    .line 41
    :cond_128
    iget-boolean v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->x:Z

    if-eqz v0, :cond_136

    if-eqz v19, :cond_136

    .line 42
    iget-object v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/StaticLayout;->getBottomPadding()I

    move-result v0

    .line 43
    iput v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->C:I

    .line 44
    :cond_136
    iget-object v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    sub-int v5, v18, v17

    const/4 v6, 0x0

    invoke-virtual {v0, v4, v6, v5}, Ljoa/zipper/editor/text/PackedIntVector;->adjustValuesBelow(III)V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 46
    iget-boolean v5, v1, Ljoa/zipper/editor/text/DynamicLayout;->F:Z

    const/high16 v15, 0x20000000

    const/4 v7, 0x2

    if-nez v5, :cond_184

    const/4 v5, 0x0

    :goto_14b
    if-ge v5, v2, :cond_1cb

    .line 47
    iget-boolean v8, v1, Ljoa/zipper/editor/text/Layout;->a:Z

    if-nez v8, :cond_1cb

    new-array v8, v7, [I

    .line 48
    iget-object v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v9, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineStart(I)I

    move-result v9

    iget-object v10, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    .line 49
    invoke-virtual {v10, v5}, Ljoa/zipper/editor/text/StaticLayout;->getParagraphDirection(I)I

    move-result v10

    shl-int/lit8 v10, v10, 0x1e

    or-int/2addr v9, v10

    iget-object v10, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    .line 50
    invoke-virtual {v10, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineContainsTab(I)Z

    move-result v10

    if-eqz v10, :cond_16d

    const/high16 v10, 0x20000000

    goto :goto_16e

    :cond_16d
    const/4 v10, 0x0

    :goto_16e
    or-int/2addr v9, v10

    aput v9, v8, v6

    .line 51
    iget-object v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v9, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineDescent(I)I

    move-result v9

    .line 52
    iput v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->E:I

    .line 53
    iget-object v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v9, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;

    .line 54
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_14b

    :cond_184
    const/4 v5, 0x0

    :goto_185
    if-ge v5, v2, :cond_1cb

    .line 55
    iget-boolean v8, v1, Ljoa/zipper/editor/text/Layout;->a:Z

    if-nez v8, :cond_1cb

    new-array v8, v7, [I

    .line 56
    iget-object v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v9, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineStart(I)I

    move-result v9

    iget-object v10, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    .line 57
    invoke-virtual {v10, v5}, Ljoa/zipper/editor/text/StaticLayout;->getParagraphDirection(I)I

    move-result v10

    shl-int/lit8 v10, v10, 0x1e

    or-int/2addr v9, v10

    iget-object v10, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    .line 58
    invoke-virtual {v10, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineContainsTab(I)Z

    move-result v10

    if-eqz v10, :cond_1a7

    const/high16 v10, 0x20000000

    goto :goto_1a8

    :cond_1a7
    const/4 v10, 0x0

    :goto_1a8
    or-int/2addr v9, v10

    aput v9, v8, v6

    .line 59
    iget-object v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v9, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineDescent(I)I

    move-result v9

    .line 60
    iput v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->E:I

    .line 61
    iget-object v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v9, v5}, Ljoa/zipper/editor/text/StaticLayout;->getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;

    .line 62
    iget-object v9, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    invoke-virtual {v9, v5}, Ljoa/zipper/editor/text/StaticLayout;->isRealNewLine(I)Z

    move-result v9

    if-eqz v9, :cond_1c2

    const/4 v9, 0x1

    goto :goto_1c3

    :cond_1c2
    const/4 v9, 0x0

    :goto_1c3
    aput v9, v8, v20

    .line 63
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_185

    .line 64
    :cond_1cb
    iget-boolean v2, v1, Ljoa/zipper/editor/text/Layout;->a:Z

    if-eqz v2, :cond_1d5

    .line 65
    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_1d2
    .catchall {:try_start_fb .. :try_end_1d2} :catchall_1f9

    .line 66
    iput-object v3, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    return-void

    .line 67
    :cond_1d5
    :try_start_1d5
    iget-object v2, v1, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v2, v4, v0}, Ljoa/zipper/editor/text/PackedIntVector;->insertAllAt(ILjava/util/List;)V

    .line 68
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 69
    iget-boolean v0, v1, Ljoa/zipper/editor/text/Layout;->a:Z
    :try_end_1df
    .catchall {:try_start_1d5 .. :try_end_1df} :catchall_1f9

    if-eqz v0, :cond_1e4

    .line 70
    iput-object v3, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    return-void

    .line 71
    :cond_1e4
    :try_start_1e4
    sget-object v2, Ljoa/zipper/editor/text/DynamicLayout;->I:Ljava/lang/Object;

    monitor-enter v2
    :try_end_1e7
    .catchall {:try_start_1e4 .. :try_end_1e7} :catchall_1f9

    .line 72
    :try_start_1e7
    iget-object v0, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    sput-object v0, Ljoa/zipper/editor/text/DynamicLayout;->H:Ljoa/zipper/editor/text/StaticLayout;

    .line 73
    monitor-exit v2
    :try_end_1ec
    .catchall {:try_start_1e7 .. :try_end_1ec} :catchall_1ef

    .line 74
    iput-object v3, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    return-void

    :catchall_1ef
    move-exception v0

    .line 75
    :try_start_1f0
    monitor-exit v2
    :try_end_1f1
    .catchall {:try_start_1f0 .. :try_end_1f1} :catchall_1ef

    :try_start_1f1
    throw v0
    :try_end_1f2
    .catchall {:try_start_1f1 .. :try_end_1f2} :catchall_1f9

    :catchall_1f2
    move-exception v0

    const/4 v3, 0x0

    goto :goto_1ff

    :catchall_1f5
    move-exception v0

    move-object v3, v10

    .line 76
    :goto_1f7
    :try_start_1f7
    monitor-exit v2
    :try_end_1f8
    .catchall {:try_start_1f7 .. :try_end_1f8} :catchall_1fb

    :try_start_1f8
    throw v0
    :try_end_1f9
    .catchall {:try_start_1f8 .. :try_end_1f9} :catchall_1f9

    :catchall_1f9
    move-exception v0

    goto :goto_1ff

    :catchall_1fb
    move-exception v0

    goto :goto_1f7

    :catchall_1fd
    move-exception v0

    move-object v3, v10

    .line 77
    :goto_1ff
    iput-object v3, v1, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    .line 78
    goto :goto_203

    :goto_202
    throw v0

    :goto_203
    goto :goto_202
.end method

.method static synthetic a(Ljoa/zipper/editor/text/DynamicLayout;Ljava/lang/CharSequence;III)V
    .registers 5

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Ljoa/zipper/editor/text/DynamicLayout;->a(Ljava/lang/CharSequence;III)V

    return-void
.end method


# virtual methods
.method protected a(III)I
    .registers 7

    .line 79
    iget-object v0, p0, Ljoa/zipper/editor/text/Layout;->d:Ljava/lang/CharSequence;

    .line 80
    iget-object v1, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_f

    return p3

    :cond_f
    :goto_f
    if-le p3, p2, :cond_2c

    add-int/lit8 p1, p3, -0x1

    .line 81
    :try_start_13
    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1
    :try_end_17
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_13 .. :try_end_17} :catch_28

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1c

    return p1

    :cond_1c
    const/16 p1, 0x20

    if-eq v1, p1, :cond_25

    const/16 p1, 0x9

    if-eq v1, p1, :cond_25

    goto :goto_2c

    :cond_25
    add-int/lit8 p3, p3, -0x1

    goto :goto_f

    :catch_28
    move-exception p1

    .line 82
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_2c
    :goto_2c
    return p3
.end method

.method public dispose()V
    .registers 2

    .line 1
    invoke-super {p0}, Ljoa/zipper/editor/text/Layout;->dispose()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->G:Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;

    if-eqz v0, :cond_a

    .line 3
    invoke-virtual {v0}, Ljoa/zipper/editor/text/DynamicLayout$ReflowAsyncTask;->stopTask()V

    .line 4
    :cond_a
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->t:Ljoa/zipper/editor/text/StaticLayout;

    if-eqz v0, :cond_11

    .line 5
    invoke-virtual {v0}, Ljoa/zipper/editor/text/Layout;->dispose()V

    :cond_11
    return-void
.end method

.method public getBottomPadding()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->C:I

    return v0
.end method

.method public getEllipsisCount(I)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public getEllipsisStart(I)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public getEllipsizedWidth()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->y:I

    return v0
.end method

.method public getLineContainsTab(I)Z
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljoa/zipper/editor/text/PackedIntVector;->getValue(II)I

    move-result p1

    const/high16 v0, 0x20000000

    and-int/2addr p1, v0

    if-eqz p1, :cond_d

    const/4 v1, 0x1

    :cond_d
    return v1
.end method

.method public getLineCount()I
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public getLineDescent(I)I
    .registers 2

    .line 1
    iget p1, p0, Ljoa/zipper/editor/text/DynamicLayout;->E:I

    return p1
.end method

.method public final getLineDirections(I)Ljoa/zipper/editor/text/Layout$Directions;
    .registers 2

    .line 1
    sget-object p1, Ljoa/zipper/editor/text/Layout;->s:Ljoa/zipper/editor/text/Layout$Directions;

    return-object p1
.end method

.method public getLineForOffset(I)I
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, -0x1

    :goto_9
    sub-int v3, v0, v2

    const/4 v4, 0x0

    if-le v3, v1, :cond_22

    add-int v3, v0, v2

    .line 2
    div-int/lit8 v3, v3, 0x2

    .line 3
    iget-object v5, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v5, v3, v4}, Ljoa/zipper/editor/text/PackedIntVector;->getValue(II)I

    move-result v4

    const v5, 0x1fffffff

    and-int/2addr v4, v5

    if-le v4, p1, :cond_20

    move v0, v3

    goto :goto_9

    :cond_20
    move v2, v3

    goto :goto_9

    :cond_22
    if-gez v2, :cond_25

    return v4

    :cond_25
    return v2
.end method

.method public getLineForVertical(I)I
    .registers 7

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/PackedIntVector;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, -0x1

    :goto_9
    sub-int v3, v0, v2

    if-le v3, v1, :cond_1b

    add-int v3, v0, v2

    .line 2
    div-int/lit8 v3, v3, 0x2

    .line 3
    iget v4, p0, Ljoa/zipper/editor/text/DynamicLayout;->D:I

    mul-int v4, v4, v3

    if-le v4, p1, :cond_19

    move v0, v3

    goto :goto_9

    :cond_19
    move v2, v3

    goto :goto_9

    :cond_1b
    if-gez v2, :cond_1f

    const/4 p1, 0x0

    return p1

    :cond_1f
    return v2
.end method

.method public getLineStart(I)I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljoa/zipper/editor/text/PackedIntVector;->getValue(II)I

    move-result p1

    const v0, 0x1fffffff

    and-int/2addr p1, v0

    return p1
.end method

.method public getLineTop(I)I
    .registers 3

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->D:I

    mul-int v0, v0, p1

    return v0
.end method

.method public getParagraphDirection(I)I
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljoa/zipper/editor/text/PackedIntVector;->getValue(II)I

    move-result p1

    shr-int/lit8 p1, p1, 0x1e

    return p1
.end method

.method public getRealLine(I)I
    .registers 5

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ljoa/zipper/editor/text/PackedIntVector;->getValue(II)I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_b

    return v2

    .line 2
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    invoke-virtual {v0, v2, p1, v1, v1}, Ljoa/zipper/editor/text/PackedIntVector;->getCountWhenPredicateValue(IIII)I

    move-result p1

    return p1
.end method

.method public getTopPadding()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->B:I

    return v0
.end method

.method public isRealNewLine(I)Z
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ljoa/zipper/editor/text/PackedIntVector;->getValue(II)I

    move-result p1

    if-ne p1, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method public realLineToVirtualLine(I)I
    .registers 8

    .line 1
    invoke-virtual {p0}, Ljoa/zipper/editor/text/DynamicLayout;->getLineCount()I

    move-result v2

    if-le p1, v2, :cond_8

    const/4 p1, -0x1

    return p1

    .line 2
    :cond_8
    iget-object v0, p0, Ljoa/zipper/editor/text/DynamicLayout;->A:Ljoa/zipper/editor/text/PackedIntVector;

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    move v5, p1

    invoke-virtual/range {v0 .. v5}, Ljoa/zipper/editor/text/PackedIntVector;->findRowWhenPredicateValue(IIIII)I

    move-result p1

    return p1
.end method
