.class public Ljoa/zipper/editor/t/c;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a()Ljava/util/HashMap;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/system/fonts"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "/system/font"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v4, "/data/fonts"

    aput-object v4, v1, v2

    .line 1
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 2
    new-instance v4, Ljoa/zipper/editor/t/d;

    invoke-direct {v4}, Ljoa/zipper/editor/t/d;-><init>()V

    const/4 v5, 0x0

    :goto_1d
    if-ge v5, v0, :cond_51

    .line 3
    aget-object v6, v1, v5

    .line 4
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 5
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_2d

    goto :goto_4e

    .line 6
    :cond_2d
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_34

    goto :goto_4e

    .line 7
    :cond_34
    array-length v7, v6

    const/4 v8, 0x0

    :goto_36
    if-ge v8, v7, :cond_4e

    aget-object v9, v6, v8

    .line 8
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    .line 9
    invoke-virtual {v4, v10}, Ljoa/zipper/editor/t/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_4b

    .line 10
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v10, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4b
    add-int/lit8 v8, v8, 0x1

    goto :goto_36

    :cond_4e
    :goto_4e
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 11
    :cond_51
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_58

    const/4 v2, 0x0

    :cond_58
    return-object v2
.end method
