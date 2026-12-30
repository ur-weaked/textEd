.class public Ljoa/zipper/editor/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field a:Ljava/lang/Runnable;

.field b:Ljava/lang/Runnable;

.field c:Landroid/app/Activity;

.field private d:Landroid/app/ProgressDialog;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Z

.field private h:Le/a/j/b;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Ljoa/zipper/editor/o;->a:Ljava/lang/Runnable;

    .line 3
    iput-object v0, p0, Ljoa/zipper/editor/o;->b:Ljava/lang/Runnable;

    const-string v1, ""

    .line 4
    iput-object v1, p0, Ljoa/zipper/editor/o;->e:Ljava/lang/String;

    .line 5
    iput-object v1, p0, Ljoa/zipper/editor/o;->f:Ljava/lang/String;

    const/4 v1, 0x0

    .line 6
    iput-boolean v1, p0, Ljoa/zipper/editor/o;->g:Z

    .line 7
    iput-object v0, p0, Ljoa/zipper/editor/o;->h:Le/a/j/b;

    .line 8
    iput-object p1, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    .line 9
    iput-object p2, p0, Ljoa/zipper/editor/o;->a:Ljava/lang/Runnable;

    .line 10
    iput-object p3, p0, Ljoa/zipper/editor/o;->b:Ljava/lang/Runnable;

    return-void
.end method

.method private b()V
    .registers 3

    const/4 v0, 0x0

    .line 1
    :try_start_1
    iget-object v1, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    if-eqz v1, :cond_a

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a} :catch_f
    .catchall {:try_start_1 .. :try_end_a} :catchall_d

    .line 3
    :cond_a
    :goto_a
    iput-object v0, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    goto :goto_14

    :catchall_d
    move-exception v1

    goto :goto_15

    :catch_f
    move-exception v1

    .line 4
    :try_start_10
    invoke-static {v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_d

    goto :goto_a

    :goto_14
    return-void

    .line 5
    :goto_15
    iput-object v0, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    .line 6
    goto :goto_19

    :goto_18
    throw v1

    :goto_19
    goto :goto_18
.end method


# virtual methods
.method protected varargs a([Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 18

    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 9
    aget-object v0, p1, v2

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x1

    .line 10
    aget-object v0, p1, v4

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    .line 11
    iput-object v5, v1, Ljoa/zipper/editor/o;->e:Ljava/lang/String;

    const/4 v0, 0x2

    .line 12
    aget-object v0, p1, v0

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    const/4 v0, 0x3

    .line 13
    aget-object v7, p1, v0

    const/4 v0, 0x4

    .line 14
    aget-object v0, p1, v0

    const-string v8, "true"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 15
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 16
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    const/16 v10, 0x15

    const/16 v11, 0x13

    const/4 v12, 0x0

    if-eqz v9, :cond_128

    if-eqz v0, :cond_dc

    .line 17
    new-instance v0, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "~"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 18
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_53

    .line 19
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 20
    :cond_53
    invoke-virtual {v8, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v9

    if-eqz v9, :cond_61

    .line 21
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Ljoa/zipper/editor/o;->f:Ljava/lang/String;

    goto/16 :goto_128

    .line 22
    :cond_61
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v9, v11, :cond_128

    .line 23
    iget-object v9, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v13

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v13}, Lorg/test/flashtest/util/lollipop/a;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_128

    .line 24
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ne v9, v11, :cond_8f

    .line 25
    :try_start_79
    new-instance v9, Lj/b/a/d/e;

    iget-object v13, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v13}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    invoke-direct {v9, v13, v8}, Lj/b/a/d/e;-><init>(Landroid/content/ContentResolver;Ljava/io/File;)V

    .line 26
    invoke-virtual {v9, v0}, Lj/b/a/d/e;->a(Ljava/io/File;)Z
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_87} :catch_89

    goto/16 :goto_128

    :catch_89
    move-exception v0

    .line 27
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    goto/16 :goto_128

    :cond_8f
    if-lt v9, v10, :cond_128

    .line 28
    :try_start_91
    iget-object v9, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v13

    invoke-static {v9, v13}, Lorg/test/flashtest/util/lollipop/b;->d(Landroid/content/Context;Ljava/io/File;)Z

    move-result v9

    if-nez v9, :cond_a5

    .line 29
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-static {v0}, Lorg/test/flashtest/util/lollipop/a;->e(Landroid/content/Context;)V

    .line 30
    iput-boolean v4, v1, Ljoa/zipper/editor/o;->g:Z

    return-object v12

    .line 31
    :cond_a5
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_be

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_be

    .line 32
    iget-object v9, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v13

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v9, v13, v14}, Lorg/test/flashtest/util/lollipop/a;->a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    .line 33
    :cond_be
    iget-object v9, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v13

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v13, v14, v0}, Lorg/test/flashtest/util/lollipop/a;->a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_91 .. :try_end_cf} :catch_d0

    goto :goto_128

    :catch_d0
    move-exception v0

    .line 34
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 35
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-static {v0}, Lorg/test/flashtest/util/lollipop/a;->e(Landroid/content/Context;)V

    .line 36
    iput-boolean v4, v1, Ljoa/zipper/editor/o;->g:Z

    return-object v12

    .line 37
    :cond_dc
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_128

    .line 38
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v11, :cond_128

    .line 39
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lorg/test/flashtest/util/lollipop/a;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_128

    .line 40
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v10, :cond_128

    .line 41
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-static {v0, v9}, Lorg/test/flashtest/util/lollipop/b;->d(Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_10e

    .line 42
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-static {v0}, Lorg/test/flashtest/util/lollipop/a;->e(Landroid/content/Context;)V

    .line 43
    iput-boolean v4, v1, Ljoa/zipper/editor/o;->g:Z

    return-object v12

    .line 44
    :cond_10e
    :try_start_10e
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v9, v13}, Lorg/test/flashtest/util/lollipop/a;->a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z
    :try_end_11b
    .catch Ljava/io/IOException; {:try_start_10e .. :try_end_11b} :catch_11c

    goto :goto_128

    :catch_11c
    move-exception v0

    .line 45
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 46
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-static {v0}, Lorg/test/flashtest/util/lollipop/a;->e(Landroid/content/Context;)V

    .line 47
    iput-boolean v4, v1, Ljoa/zipper/editor/o;->g:Z

    return-object v12

    .line 48
    :cond_128
    :goto_128
    :try_start_128
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_128 .. :try_end_12d} :catch_133
    .catchall {:try_start_128 .. :try_end_12d} :catchall_12f

    :goto_12d
    move-object v8, v0

    goto :goto_189

    :catchall_12f
    move-exception v0

    move-object v2, v0

    goto/16 :goto_211

    .line 49
    :catch_133
    :try_start_133
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v11, :cond_188

    .line 50
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lorg/test/flashtest/util/lollipop/a;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_188

    .line 51
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ne v0, v11, :cond_161

    .line 52
    new-instance v0, Lj/b/a/d/e;

    iget-object v9, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    invoke-direct {v0, v9, v8}, Lj/b/a/d/e;-><init>(Landroid/content/ContentResolver;Ljava/io/File;)V
    :try_end_156
    .catch Ljava/lang/Exception; {:try_start_133 .. :try_end_156} :catch_1fd
    .catchall {:try_start_133 .. :try_end_156} :catchall_12f

    .line 53
    :try_start_156
    invoke-virtual {v0}, Lj/b/a/d/e;->a()Ljava/io/OutputStream;

    move-result-object v0
    :try_end_15a
    .catch Ljava/io/IOException; {:try_start_156 .. :try_end_15a} :catch_15b
    .catch Ljava/lang/Exception; {:try_start_156 .. :try_end_15a} :catch_1fd
    .catchall {:try_start_156 .. :try_end_15a} :catchall_12f

    goto :goto_12d

    :catch_15b
    move-exception v0

    move-object v8, v0

    .line 54
    :try_start_15d
    invoke-static {v8}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    goto :goto_188

    .line 55
    :cond_161
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v10, :cond_188

    .line 56
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-static {v0, v9}, Lorg/test/flashtest/util/lollipop/b;->d(Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_179

    .line 57
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-static {v0}, Lorg/test/flashtest/util/lollipop/a;->e(Landroid/content/Context;)V

    .line 58
    iput-boolean v4, v1, Ljoa/zipper/editor/o;->g:Z

    return-object v12

    .line 59
    :cond_179
    iget-object v0, v1, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v9, v8}, Lorg/test/flashtest/util/lollipop/a;->b(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_187
    .catch Ljava/lang/Exception; {:try_start_15d .. :try_end_187} :catch_1fd
    .catchall {:try_start_15d .. :try_end_187} :catchall_12f

    goto :goto_12d

    :cond_188
    :goto_188
    move-object v8, v12

    .line 60
    :goto_189
    :try_start_189
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v9, Ljava/io/OutputStreamWriter;

    invoke-static {v5}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v10

    invoke-direct {v9, v8, v10}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    const/high16 v10, 0x10000

    invoke-direct {v0, v9, v10}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    const-string v9, "UTF-16"

    .line 61
    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1a9

    const-string v9, "UTF-32"

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1af

    :cond_1a9
    const v5, 0xfeff

    .line 62
    invoke-virtual {v0, v5}, Ljava/io/BufferedWriter;->write(I)V

    .line 63
    :cond_1af
    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v9, 0x0

    :goto_1b4
    if-ge v9, v5, :cond_1ec

    const/16 v10, 0x1000

    sub-int v11, v5, v9

    .line 64
    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    add-int v11, v9, v10

    .line 65
    invoke-interface {v7, v9, v11}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v13, 0x0

    :goto_1c9
    if-ge v13, v10, :cond_1ea

    const/16 v14, 0xa

    .line 66
    invoke-virtual {v9, v14, v13}, Ljava/lang/String;->indexOf(II)I

    move-result v14

    const/4 v15, -0x1

    if-ne v14, v15, :cond_1dd

    if-eq v13, v10, :cond_1db

    sub-int v14, v10, v13

    .line 67
    invoke-virtual {v0, v9, v13, v14}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;II)V

    :cond_1db
    move v14, v10

    goto :goto_1e7

    :cond_1dd
    if-eq v13, v14, :cond_1e4

    sub-int v15, v14, v13

    .line 68
    invoke-virtual {v0, v9, v13, v15}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;II)V

    .line 69
    :cond_1e4
    invoke-virtual {v0, v6}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    :goto_1e7
    add-int/lit8 v13, v14, 0x1

    goto :goto_1c9

    :cond_1ea
    move v9, v11

    goto :goto_1b4

    .line 70
    :cond_1ec
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_1ef
    .catch Ljava/lang/Exception; {:try_start_189 .. :try_end_1ef} :catch_1fb
    .catchall {:try_start_189 .. :try_end_1ef} :catchall_20e

    if-eqz v8, :cond_1fa

    .line 71
    :try_start_1f1
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_1f4
    .catch Ljava/io/IOException; {:try_start_1f1 .. :try_end_1f4} :catch_1f5

    goto :goto_1fa

    :catch_1f5
    move-exception v0

    move-object v2, v0

    .line 72
    invoke-static {v2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_1fa
    :goto_1fa
    return-object v3

    :catch_1fb
    move-exception v0

    goto :goto_1ff

    :catch_1fd
    move-exception v0

    move-object v8, v12

    .line 73
    :goto_1ff
    :try_start_1ff
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V
    :try_end_202
    .catchall {:try_start_1ff .. :try_end_202} :catchall_20e

    if-eqz v8, :cond_20d

    .line 74
    :try_start_204
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_207
    .catch Ljava/io/IOException; {:try_start_204 .. :try_end_207} :catch_208

    goto :goto_20d

    :catch_208
    move-exception v0

    move-object v2, v0

    .line 75
    invoke-static {v2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_20d
    :goto_20d
    return-object v12

    :catchall_20e
    move-exception v0

    move-object v2, v0

    move-object v12, v8

    :goto_211
    if-eqz v12, :cond_21c

    .line 76
    :try_start_213
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_216
    .catch Ljava/io/IOException; {:try_start_213 .. :try_end_216} :catch_217

    goto :goto_21c

    :catch_217
    move-exception v0

    move-object v3, v0

    .line 77
    invoke-static {v3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 78
    :cond_21c
    :goto_21c
    goto :goto_21e

    :goto_21d
    throw v2

    :goto_21e
    goto :goto_21d
.end method

.method protected a()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/o;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 3
    :cond_7
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    const v2, 0x7f0e011d

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/o;->d:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method public synthetic a(Le/a/j/b;)V
    .registers 2

    .line 120
    invoke-virtual {p0}, Ljoa/zipper/editor/o;->a()V

    return-void
.end method

.method protected a(Ljava/lang/String;)V
    .registers 13

    .line 79
    invoke-direct {p0}, Ljoa/zipper/editor/o;->b()V

    .line 80
    iget-object v0, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_c

    return-void

    .line 81
    :cond_c
    iget-boolean v0, p0, Ljoa/zipper/editor/o;->g:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    .line 82
    iget-object p1, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    const v0, 0x7f0e00c9

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_22
    const/4 v0, 0x1

    if-eqz p1, :cond_1a1

    .line 83
    iget-object v2, p0, Ljoa/zipper/editor/o;->b:Ljava/lang/Runnable;

    if-eqz v2, :cond_1ae

    .line 84
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    .line 85
    iget-object v3, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    const v4, 0x7f0e006d

    .line 86
    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    iget-object v3, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    const v4, 0x7f0e0100

    .line 87
    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    iget-object v3, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    const v4, 0x7f0e0039

    .line 88
    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    iget-object v3, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    const v5, 0x7f0e002d

    .line 89
    invoke-virtual {v3, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    aput-object v3, v2, v5

    .line 90
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 91
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v2, v1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v2, v0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v8, v2, v4

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Ljoa/zipper/editor/o;->e:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    iget-object v6, p0, Ljoa/zipper/editor/o;->f:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_100

    .line 97
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v8, v2, v5

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Ljoa/zipper/editor/o;->f:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    :cond_100
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 100
    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-direct {v3, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 101
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    .line 102
    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    const-string v8, "#ff0000"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v7, v8}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v8, 0x21

    invoke-virtual {v3, v7, v1, v6, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 103
    aget-object v6, v2, v1

    invoke-virtual {p1, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 104
    aget-object v1, v2, v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v6

    .line 105
    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    const-string v9, "#000000"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v7, v9}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v7, v6, v1, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 106
    new-instance v7, Landroid/text/style/StyleSpan;

    invoke-direct {v7, v0}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v9, 0x11

    invoke-virtual {v3, v7, v6, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 107
    aget-object v1, v2, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 108
    aget-object v6, v2, v0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v1

    .line 109
    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    const-string v9, "#0000ff"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-direct {v7, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v7, v1, v6, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 110
    aget-object v1, v2, v4

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 111
    aget-object v4, v2, v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v1

    .line 112
    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-direct {v6, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v6, v1, v4, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 113
    aget-object v1, v2, v5

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_191

    .line 114
    aget-object v1, v2, v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, p1

    .line 115
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v2, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v2, p1, v1, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 116
    :cond_191
    new-instance p1, Ljoa/zipper/editor/control/b;

    iget-object v1, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-direct {p1, v1}, Ljoa/zipper/editor/control/b;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v3, v0}, Ljoa/zipper/editor/control/b;->a(Landroid/text/SpannableStringBuilder;I)V

    .line 117
    iget-object p1, p0, Ljoa/zipper/editor/o;->b:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_1ae

    .line 118
    :cond_1a1
    new-instance p1, Ljoa/zipper/editor/control/b;

    iget-object v1, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    invoke-direct {p1, v1}, Ljoa/zipper/editor/control/b;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0e0130

    invoke-virtual {p1, v1, v0}, Ljoa/zipper/editor/control/b;->a(IZ)V

    :cond_1ae
    :goto_1ae
    const/4 p1, 0x0

    .line 119
    iput-object p1, p0, Ljoa/zipper/editor/o;->c:Landroid/app/Activity;

    return-void
.end method

.method public synthetic a(Ljava/lang/Throwable;)V
    .registers 3

    .line 121
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 122
    invoke-static {}, Lj/b/a/d/b;->b()Lj/b/a/d/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lj/b/a/d/b;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    .line 123
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/o;->a(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic b([Ljava/lang/CharSequence;)Le/a/c;
    .registers 2

    .line 7
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/o;->a([Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Le/a/b;->a(Ljava/lang/Object;)Le/a/b;

    move-result-object p1

    return-object p1
.end method

.method public varargs c([Ljava/lang/CharSequence;)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/o;->h:Le/a/j/b;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0}, Le/a/j/b;->c()V

    .line 3
    :cond_7
    new-instance v0, Ljoa/zipper/editor/e;

    invoke-direct {v0, p0, p1}, Ljoa/zipper/editor/e;-><init>(Ljoa/zipper/editor/o;[Ljava/lang/CharSequence;)V

    invoke-static {v0}, Le/a/b;->a(Ljava/util/concurrent/Callable;)Le/a/b;

    move-result-object p1

    .line 4
    invoke-static {}, Le/a/o/a;->a()Le/a/e;

    move-result-object v0

    invoke-virtual {p1, v0}, Le/a/b;->b(Le/a/e;)Le/a/b;

    move-result-object p1

    .line 5
    invoke-static {}, Le/a/i/b/a;->a()Le/a/e;

    move-result-object v0

    invoke-virtual {p1, v0}, Le/a/b;->a(Le/a/e;)Le/a/b;

    move-result-object p1

    new-instance v0, Ljoa/zipper/editor/f;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/f;-><init>(Ljoa/zipper/editor/o;)V

    .line 6
    invoke-virtual {p1, v0}, Le/a/b;->a(Le/a/l/c;)Le/a/b;

    move-result-object p1

    new-instance v0, Ljoa/zipper/editor/g;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/g;-><init>(Ljoa/zipper/editor/o;)V

    new-instance v1, Ljoa/zipper/editor/d;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/d;-><init>(Ljoa/zipper/editor/o;)V

    .line 7
    invoke-virtual {p1, v0, v1}, Le/a/b;->a(Le/a/l/c;Le/a/l/c;)Le/a/j/b;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/o;->h:Le/a/j/b;

    return-void
.end method
