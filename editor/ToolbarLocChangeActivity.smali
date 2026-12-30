.class public Ljoa/zipper/editor/ToolbarLocChangeActivity;
.super Landroid/app/Activity;
.source "SourceFile"

# interfaces
.implements Lj/b/a/a/a;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/ToolbarLocChangeActivity$b;,
        Ljoa/zipper/editor/ToolbarLocChangeActivity$a;
    }
.end annotation


# static fields
.field private static final h:Ljava/lang/String;


# instance fields
.field private a:Ljoa/zipper/editor/control/DraggableGridView;

.field private b:Landroid/widget/Button;

.field private c:Landroid/widget/Button;

.field private d:Landroid/widget/Button;

.field private e:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljoa/zipper/editor/q/b;",
            ">;"
        }
    .end annotation
.end field

.field private f:Landroid/view/LayoutInflater;

.field private g:Ljoa/zipper/editor/ToolbarLocChangeActivity$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const-class v0, Ljoa/zipper/editor/ToolbarLocChangeActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->h:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 2
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->e:Ljava/util/Vector;

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/ToolbarLocChangeActivity;)Ljava/util/Vector;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->e:Ljava/util/Vector;

    return-object p0
.end method

.method private a()V
    .registers 3

    const v0, 0x7f0900e2

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->b:Landroid/widget/Button;

    const v0, 0x7f090037

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->c:Landroid/widget/Button;

    const v0, 0x7f0900fd

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->d:Landroid/widget/Button;

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->b:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->c:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->d:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090083

    .line 8
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/control/DraggableGridView;

    iput-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->a:Ljoa/zipper/editor/control/DraggableGridView;

    .line 9
    invoke-virtual {v0, p0}, Ljoa/zipper/editor/control/DraggableGridView;->setDropListener(Lj/b/a/a/a;)V

    .line 10
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->a:Ljoa/zipper/editor/control/DraggableGridView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/control/DraggableGridView;->setEnableDragAndDrop(Z)V

    .line 11
    new-instance v0, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;-><init>(Ljoa/zipper/editor/ToolbarLocChangeActivity;)V

    iput-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->g:Ljoa/zipper/editor/ToolbarLocChangeActivity$a;

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->a:Ljoa/zipper/editor/control/DraggableGridView;

    invoke-virtual {v1, v0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method static synthetic b(Ljoa/zipper/editor/ToolbarLocChangeActivity;)Landroid/view/LayoutInflater;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->f:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method private b()V
    .registers 30

    move-object/from16 v0, p0

    .line 2
    iget-object v1, v0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->e:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->clear()V

    .line 3
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    const-string v3, "ToolbarChangeLocActivity"

    .line 4
    invoke-virtual {v0, v3, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "extra_toolbar_order_json"

    const-string v5, ""

    .line 5
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 6
    invoke-static {v3}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "#"

    if-eqz v4, :cond_78

    .line 7
    invoke-static {}, Ljoa/zipper/editor/v/d;->b()Ljoa/zipper/editor/v/d;

    move-result-object v4

    invoke-virtual {v4}, Ljoa/zipper/editor/v/d;->a()Lb/a/c/f;

    move-result-object v4

    const-class v6, Ljoa/zipper/editor/q/c;

    invoke-virtual {v4, v3, v6}, Lb/a/c/f;->a(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljoa/zipper/editor/q/c;

    if-eqz v4, :cond_78

    .line 8
    iget-object v6, v4, Ljoa/zipper/editor/q/c;->a:Ljava/util/Vector;

    if-eqz v6, :cond_78

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v6

    if-lez v6, :cond_78

    .line 9
    iget-object v3, v4, Ljoa/zipper/editor/q/c;->a:Ljava/util/Vector;

    new-instance v6, Ljoa/zipper/editor/q/b;

    invoke-direct {v6}, Ljoa/zipper/editor/q/b;-><init>()V

    invoke-static {v3, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 11
    iget-object v4, v4, Ljoa/zipper/editor/q/c;->a:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_54
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_74

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljoa/zipper/editor/q/b;

    .line 12
    iget-object v7, v6, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    invoke-virtual {v1, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_6e

    .line 14
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    :cond_6e
    iget-object v6, v6, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_54

    .line 16
    :cond_74
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_78
    const-string v4, "search"

    const-string v6, "enter"

    const-string v7, "tab"

    const-string v8, "open"

    const-string v9, "close"

    const-string v10, "paste"

    const-string v11, "cut"

    const-string v12, "copy"

    const-string v13, "saveas"

    const-string v14, "save"

    const-string v15, "redo"

    const-string v2, "undo"

    move-object/from16 v17, v1

    const-string v1, "unselect"

    const-string v0, "select_all"

    move-object/from16 v18, v4

    const-string v4, "select"

    if-eqz v3, :cond_a6

    .line 17
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v19

    if-nez v19, :cond_a3

    goto :goto_a6

    :cond_a3
    move-object/from16 v19, v6

    goto :goto_10a

    .line 18
    :cond_a6
    :goto_a6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v19, v6

    move-object/from16 v6, v18

    .line 47
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 49
    :goto_10a
    new-instance v6, Ljava/util/StringTokenizer;

    invoke-direct {v6, v3, v5}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v16, 0x0

    .line 50
    :goto_111
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v3

    if-eqz v3, :cond_34b

    .line 51
    invoke-virtual {v6}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v3

    .line 52
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_145

    .line 53
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v22, 0x0

    add-int/lit8 v23, v16, 0x1

    const/16 v24, 0x0

    const v25, 0x7f080194

    const v3, 0x7f0e013e

    move-object/from16 v20, v4

    move-object/from16 v4, p0

    .line 54
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v27

    const-string v26, "select"

    move-object/from16 v21, v5

    invoke-direct/range {v21 .. v27}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    :goto_13e
    move-object v3, v5

    move-object/from16 v5, v19

    move-object/from16 v19, v0

    goto/16 :goto_31f

    :cond_145
    move-object/from16 v20, v4

    move-object/from16 v4, p0

    .line 55
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_169

    .line 56
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f080195

    const v3, 0x7f0e013f

    .line 57
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "select_all"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto :goto_13e

    .line 58
    :cond_169
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_189

    .line 59
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f080198

    const v3, 0x7f0e0142

    .line 60
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "unselect"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto :goto_13e

    .line 61
    :cond_189
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_1a9

    .line 62
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f080197

    const v3, 0x7f0e0141

    .line 63
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "undo"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto :goto_13e

    .line 64
    :cond_1a9
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_1ca

    .line 65
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f08018f

    const v3, 0x7f0e013a

    .line 66
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "redo"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    .line 67
    :cond_1ca
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_1eb

    .line 68
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f080191

    const v3, 0x7f0e013b

    .line 69
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "save"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    .line 70
    :cond_1eb
    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_20c

    .line 71
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f080192

    const v3, 0x7f0e013c

    .line 72
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "saveas"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    .line 73
    :cond_20c
    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_22d

    .line 74
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f08018a

    const v3, 0x7f0e0134

    .line 75
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "copy"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    .line 76
    :cond_22d
    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_24e

    .line 77
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f08018b

    const v3, 0x7f0e0135

    .line 78
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "cut"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    .line 79
    :cond_24e
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_26f

    .line 80
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f08018e

    const v3, 0x7f0e0139

    .line 81
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "paste"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    .line 82
    :cond_26f
    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_290

    .line 83
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f080189

    const v3, 0x7f0e0133

    .line 84
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "close"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    .line 85
    :cond_290
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_2b1

    .line 86
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f08018d

    const v3, 0x7f0e0138

    .line 87
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "open"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    .line 88
    :cond_2b1
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_2d2

    .line 89
    new-instance v5, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f080196

    const v3, 0x7f0e0140

    .line 90
    invoke-virtual {v4, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "tab"

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_13e

    :cond_2d2
    move-object/from16 v5, v19

    .line 91
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_2f6

    .line 92
    new-instance v3, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f08018c

    move-object/from16 v19, v0

    const v0, 0x7f0e0137

    .line 93
    invoke-virtual {v4, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "enter"

    move-object/from16 v22, v3

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto :goto_31f

    :cond_2f6
    move-object/from16 v19, v0

    move-object/from16 v0, v18

    .line 94
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31c

    .line 95
    new-instance v3, Ljoa/zipper/editor/q/b;

    const/16 v23, 0x0

    add-int/lit8 v24, v16, 0x1

    const/16 v25, 0x0

    const v26, 0x7f080193

    move-object/from16 v18, v0

    const v0, 0x7f0e013d

    .line 96
    invoke-virtual {v4, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v28

    const-string v27, "search"

    move-object/from16 v22, v3

    invoke-direct/range {v22 .. v28}, Ljoa/zipper/editor/q/b;-><init>(ZIIILjava/lang/String;Ljava/lang/String;)V

    goto :goto_31f

    :cond_31c
    move-object/from16 v18, v0

    const/4 v3, 0x0

    :goto_31f
    if-eqz v3, :cond_339

    .line 97
    iget-object v0, v3, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    move-object/from16 v21, v1

    move-object/from16 v1, v17

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/q/b;

    if-eqz v0, :cond_333

    .line 98
    iget-boolean v0, v0, Ljoa/zipper/editor/q/b;->c:Z

    iput-boolean v0, v3, Ljoa/zipper/editor/q/b;->c:Z

    .line 99
    :cond_333
    iget-object v0, v4, Ljoa/zipper/editor/ToolbarLocChangeActivity;->e:Ljava/util/Vector;

    invoke-virtual {v0, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_33d

    :cond_339
    move-object/from16 v21, v1

    move-object/from16 v1, v17

    :goto_33d
    add-int/lit8 v16, v16, 0x1

    move-object/from16 v17, v1

    move-object/from16 v0, v19

    move-object/from16 v4, v20

    move-object/from16 v1, v21

    move-object/from16 v19, v5

    goto/16 :goto_111

    :cond_34b
    move-object/from16 v4, p0

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 2

    return-void
.end method

.method public declared-synchronized a(II)V
    .registers 11

    monitor-enter p0

    .line 13
    :try_start_1
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->g:Ljoa/zipper/editor/ToolbarLocChangeActivity$a;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljoa/zipper/editor/q/b;

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->g:Ljoa/zipper/editor/ToolbarLocChangeActivity$a;

    invoke-virtual {v0, p2}, Ljoa/zipper/editor/ToolbarLocChangeActivity$a;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljoa/zipper/editor/q/b;

    if-eqz p1, :cond_52

    if-eqz p2, :cond_52

    .line 15
    iget-boolean v0, p1, Ljoa/zipper/editor/q/b;->e:Z

    .line 16
    iget v1, p1, Ljoa/zipper/editor/q/b;->f:I

    .line 17
    iget v2, p1, Ljoa/zipper/editor/q/b;->g:I

    .line 18
    iget-object v3, p1, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    .line 19
    iget-object v4, p1, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    .line 20
    iget-boolean v5, p1, Ljoa/zipper/editor/q/b;->h:Z

    .line 21
    iget-boolean v6, p1, Ljoa/zipper/editor/q/b;->c:Z

    .line 22
    iget-boolean v7, p2, Ljoa/zipper/editor/q/b;->e:Z

    iput-boolean v7, p1, Ljoa/zipper/editor/q/b;->e:Z

    .line 23
    iget v7, p2, Ljoa/zipper/editor/q/b;->f:I

    iput v7, p1, Ljoa/zipper/editor/q/b;->f:I

    .line 24
    iget v7, p2, Ljoa/zipper/editor/q/b;->g:I

    iput v7, p1, Ljoa/zipper/editor/q/b;->g:I

    .line 25
    iget-object v7, p2, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    iput-object v7, p1, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    .line 26
    iget-object v7, p2, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    iput-object v7, p1, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    .line 27
    iget-boolean v7, p2, Ljoa/zipper/editor/q/b;->h:Z

    iput-boolean v7, p1, Ljoa/zipper/editor/q/b;->h:Z

    .line 28
    iget-boolean v7, p2, Ljoa/zipper/editor/q/b;->c:Z

    iput-boolean v7, p1, Ljoa/zipper/editor/q/b;->c:Z

    .line 29
    iput-boolean v0, p2, Ljoa/zipper/editor/q/b;->e:Z

    .line 30
    iput v1, p2, Ljoa/zipper/editor/q/b;->f:I

    .line 31
    iput v2, p2, Ljoa/zipper/editor/q/b;->g:I

    .line 32
    iput-object v3, p2, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    .line 33
    iput-object v4, p2, Ljoa/zipper/editor/q/b;->d:Ljava/lang/String;

    .line 34
    iput-boolean v5, p2, Ljoa/zipper/editor/q/b;->h:Z

    .line 35
    iput-boolean v6, p2, Ljoa/zipper/editor/q/b;->c:Z

    .line 36
    iget-object p1, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->g:Ljoa/zipper/editor/ToolbarLocChangeActivity$a;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V
    :try_end_52
    .catchall {:try_start_1 .. :try_end_52} :catchall_54

    .line 37
    :cond_52
    monitor-exit p0

    return-void

    :catchall_54
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public b(I)Z
    .registers 3

    if-ltz p1, :cond_c

    .line 100
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->e:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge p1, v0, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public onClick(Landroid/view/View;)V
    .registers 9

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->b:Landroid/widget/Button;

    const/4 v1, -0x1

    const-string v2, "extra_toolbar_order_json"

    const-string v3, "ToolbarChangeLocActivity"

    const/4 v4, 0x0

    if-ne v0, p1, :cond_63

    .line 2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 3
    new-instance v0, Ljoa/zipper/editor/q/c;

    invoke-direct {v0}, Ljoa/zipper/editor/q/c;-><init>()V

    .line 4
    iget-object v5, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->e:Ljava/util/Vector;

    iput-object v5, v0, Ljoa/zipper/editor/q/c;->a:Ljava/util/Vector;

    .line 5
    :try_start_18
    invoke-static {}, Ljoa/zipper/editor/v/d;->b()Ljoa/zipper/editor/v/d;

    move-result-object v5

    invoke-virtual {v5}, Ljoa/zipper/editor/v/d;->a()Lb/a/c/f;

    move-result-object v5

    invoke-virtual {v5, v0}, Lb/a/c/f;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 6
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 7
    sget-object v0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->h:Ljava/lang/String;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_3a} :catch_3b

    goto :goto_3f

    :catch_3b
    move-exception v0

    .line 9
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 10
    :goto_3f
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_57

    .line 11
    invoke-virtual {p0, v3, v4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 12
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 13
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 14
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 15
    :cond_57
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 16
    invoke-virtual {p0, v1, p1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 17
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_8b

    .line 18
    :cond_63
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->c:Landroid/widget/Button;

    if-ne v0, p1, :cond_6e

    .line 19
    invoke-virtual {p0, v4}, Landroid/app/Activity;->setResult(I)V

    .line 20
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_8b

    .line 21
    :cond_6e
    iget-object v0, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->d:Landroid/widget/Button;

    if-ne v0, p1, :cond_8b

    .line 22
    invoke-virtual {p0, v3, v4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 23
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 24
    invoke-interface {p1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 25
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 26
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 27
    invoke-virtual {p0, v1, p1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 28
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_8b
    :goto_8b
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0062

    .line 2
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    const-string p1, "layout_inflater"

    .line 3
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Ljoa/zipper/editor/ToolbarLocChangeActivity;->f:Landroid/view/LayoutInflater;

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/ToolbarLocChangeActivity;->a()V

    .line 5
    invoke-direct {p0}, Ljoa/zipper/editor/ToolbarLocChangeActivity;->b()V

    return-void
.end method
