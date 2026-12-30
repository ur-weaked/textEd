.class public Ljoa/zipper/editor/n;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/n$a;
    }
.end annotation


# instance fields
.field a:Ljoa/zipper/editor/n$a;

.field private b:I

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:I

.field private g:I

.field private h:Landroidx/appcompat/app/AppCompatActivity;

.field private i:Landroid/content/ContentResolver;

.field private j:Z

.field private k:Ljava/lang/String;

.field private l:Landroid/text/SpannableStringBuilder;

.field private m:Le/a/j/b;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatActivity;Ljoa/zipper/editor/n$a;I)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    const/4 v1, -0x1

    .line 3
    iput v1, p0, Ljoa/zipper/editor/n;->b:I

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/n;->m:Le/a/j/b;

    .line 5
    iput-object p2, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    .line 6
    iput-object p1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    .line 7
    iput p3, p0, Ljoa/zipper/editor/n;->g:I

    .line 8
    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/n;->i:Landroid/content/ContentResolver;

    const/4 p1, 0x0

    .line 9
    iput-boolean p1, p0, Ljoa/zipper/editor/n;->j:Z

    return-void
.end method

.method private a()Landroid/text/SpannableStringBuilder;
    .registers 12

    .line 68
    iget-object v0, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030008

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 69
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Ljoa/zipper/editor/n;->c:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    .line 70
    iget-object v3, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    const v4, 0x7f0e006c

    .line 71
    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    const v5, 0x7f0e0100

    .line 72
    invoke-virtual {v3, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    iget-object v3, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    const v6, 0x7f0e0039

    .line 73
    invoke-virtual {v3, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v2, v6

    iget-object v3, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    const v7, 0x7f0e00c7

    .line 74
    invoke-virtual {v3, v7}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x3

    aput-object v3, v2, v7

    .line 75
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v9, v2, v4

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\n\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v9, v2, v5

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ": "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v2, v6

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Ljoa/zipper/editor/n;->d:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v2, v7

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget v9, p0, Ljoa/zipper/editor/n;->f:I

    aget-object v0, v0, v9

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 84
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 85
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    .line 86
    new-instance v8, Landroid/text/style/ForegroundColorSpan;

    const-string v9, "#ff0000"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v8, v9}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v9, 0x21

    invoke-virtual {v1, v8, v4, v3, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 87
    aget-object v3, v2, v4

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 88
    aget-object v4, v2, v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    .line 89
    new-instance v8, Landroid/text/style/ForegroundColorSpan;

    const-string v10, "#000000"

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-direct {v8, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1, v8, v3, v4, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 90
    new-instance v8, Landroid/text/style/StyleSpan;

    invoke-direct {v8, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v10, 0x11

    invoke-virtual {v1, v8, v3, v4, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 91
    aget-object v3, v2, v5

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 92
    aget-object v4, v2, v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    .line 93
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    const-string v8, "#0000ff"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-direct {v5, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1, v5, v3, v4, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 94
    aget-object v3, v2, v6

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 95
    aget-object v4, v2, v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    .line 96
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v5, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1, v5, v3, v4, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 97
    aget-object v3, v2, v7

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 98
    aget-object v2, v2, v7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v0

    .line 99
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1, v3, v0, v2, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-object v1
.end method


# virtual methods
.method protected a(Ljava/lang/String;Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/StringBuilder;
    .registers 16

    const-string v0, "utf-8"

    .line 15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 16
    :try_start_8
    iput-object v0, p0, Ljoa/zipper/editor/n;->d:Ljava/lang/String;

    const/4 v3, 0x1

    .line 17
    iput v3, p0, Ljoa/zipper/editor/n;->f:I

    .line 18
    iput-object p3, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    .line 19
    new-instance p3, Ljava/io/BufferedInputStream;

    const/high16 v4, 0x10000

    invoke-direct {p3, p2, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 20
    invoke-virtual {p3, v4}, Ljava/io/InputStream;->mark(I)V

    new-array p2, v4, [B

    .line 21
    invoke-virtual {p3, p2}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-gtz v4, :cond_35

    .line 22
    iget-object p1, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_2d

    .line 23
    iget-object p1, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    iput-object p1, p0, Ljoa/zipper/editor/n;->d:Ljava/lang/String;

    .line 24
    :cond_2d
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 25
    :cond_35
    iget-object v5, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_48

    .line 26
    new-instance v5, Lj/b/a/d/a;

    invoke-direct {v5}, Lj/b/a/d/a;-><init>()V

    invoke-virtual {v5, p2, v4}, Lj/b/a/d/a;->a([BI)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    .line 27
    :cond_48
    iget-object v5, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    if-eqz v5, :cond_54

    iget-object v5, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_56

    .line 28
    :cond_54
    iput-object v0, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    .line 29
    :cond_56
    invoke-virtual {p3}, Ljava/io/InputStream;->reset()V
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_59} :catch_176
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_59} :catch_174

    .line 30
    :try_start_59
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    invoke-virtual {v0}, Ljoa/zipper/editor/AbcTextEditor;->b()Ljoa/zipper/editor/r/c;

    move-result-object v0

    iget-object v5, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v0, p1, v5, v6, v7}, Ljoa/zipper/editor/r/c;->a(Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_6c} :catch_6d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_59 .. :try_end_6c} :catch_174

    goto :goto_71

    :catch_6d
    move-exception p1

    .line 31
    :try_start_6e
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 32
    :goto_71
    iget-object p1, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    invoke-static {p1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p1

    new-array v0, v3, [B

    const/16 v5, 0xd

    const/4 v6, 0x0

    aput-byte v5, v0, v6

    new-array v5, v3, [B

    const/16 v7, 0xa

    aput-byte v7, v5, v6

    if-eqz p1, :cond_a7

    const-string v0, "\r"

    .line 33
    invoke-virtual {p1, v0}, Ljava/nio/charset/Charset;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    new-array v5, v5, [B

    .line 35
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const-string v0, "\n"

    .line 36
    invoke-virtual {p1, v0}, Ljava/nio/charset/Charset;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 37
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    new-array v0, v0, [B

    .line 38
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    move-object v11, v5

    move-object v5, v0

    move-object v0, v11

    .line 39
    :cond_a7
    array-length p1, v0

    const/4 v8, 0x2

    if-ne p1, v3, :cond_c8

    const/4 p1, 0x0

    :goto_ac
    add-int/lit8 v9, v4, -0x1

    if-ge p1, v9, :cond_100

    .line 40
    aget-byte v9, p2, p1

    aget-byte v10, v5, v6

    if-ne v9, v10, :cond_b7

    goto :goto_100

    .line 41
    :cond_b7
    aget-byte v9, p2, p1

    aget-byte v10, v0, v6

    if-ne v9, v10, :cond_c5

    add-int/2addr p1, v3

    .line 42
    aget-byte p1, p2, p1

    aget-byte p2, v5, v6

    if-ne p1, p2, :cond_fb

    goto :goto_101

    :cond_c5
    add-int/lit8 p1, p1, 0x1

    goto :goto_ac

    :cond_c8
    const/4 p1, 0x0

    :goto_c9
    add-int/lit8 v9, v4, -0x2

    if-ge p1, v9, :cond_100

    .line 43
    aget-byte v9, p2, p1

    aget-byte v10, v5, v6

    if-ne v9, v10, :cond_dc

    add-int/lit8 v9, p1, 0x1

    aget-byte v9, p2, v9

    aget-byte v10, v5, v3

    if-ne v9, v10, :cond_dc

    goto :goto_100

    .line 44
    :cond_dc
    aget-byte v9, p2, p1

    aget-byte v10, v0, v6

    if-ne v9, v10, :cond_fd

    add-int/lit8 v9, p1, 0x1

    aget-byte v9, p2, v9

    aget-byte v10, v0, v3

    if-ne v9, v10, :cond_fd

    add-int/lit8 v0, p1, 0x2

    .line 45
    aget-byte v0, p2, v0

    aget-byte v4, v5, v6

    if-ne v0, v4, :cond_fb

    add-int/lit8 p1, p1, 0x3

    aget-byte p1, p2, p1

    aget-byte p2, v5, v3

    if-ne p1, p2, :cond_fb

    goto :goto_101

    :cond_fb
    const/4 v8, 0x0

    goto :goto_101

    :cond_fd
    add-int/lit8 p1, p1, 0x2

    goto :goto_c9

    :cond_100
    :goto_100
    const/4 v8, 0x1

    .line 46
    :goto_101
    iget-object p1, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    iput-object p1, p0, Ljoa/zipper/editor/n;->d:Ljava/lang/String;

    .line 47
    iput v8, p0, Ljoa/zipper/editor/n;->f:I
    :try_end_107
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_107} :catch_176
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6e .. :try_end_107} :catch_174

    .line 48
    :try_start_107
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p2, Ljava/io/InputStreamReader;

    iget-object v0, p0, Ljoa/zipper/editor/n;->e:Ljava/lang/String;

    invoke-direct {p2, p3, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v0, 0x4000

    invoke-direct {p1, p2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_115
    .catch Ljava/io/IOException; {:try_start_107 .. :try_end_115} :catch_15e
    .catchall {:try_start_107 .. :try_end_115} :catchall_15b

    const/4 p2, 0x0

    .line 49
    :goto_116
    :try_start_116
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_144

    if-nez p2, :cond_131

    .line 50
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_131

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v5, 0xfeff

    if-ne v4, v5, :cond_131

    .line 51
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_131
    add-int/lit8 p2, p2, 0x1

    .line 52
    iget v4, p0, Ljoa/zipper/editor/n;->g:I

    if-ne p2, v4, :cond_13d

    .line 53
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    iput v4, p0, Ljoa/zipper/editor/n;->b:I

    .line 54
    :cond_13d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_116

    .line 56
    :cond_144
    iget-object p2, p0, Ljoa/zipper/editor/n;->c:Ljava/lang/String;

    invoke-static {p2}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_152

    .line 57
    invoke-direct {p0}, Ljoa/zipper/editor/n;->a()Landroid/text/SpannableStringBuilder;

    move-result-object p2

    iput-object p2, p0, Ljoa/zipper/editor/n;->l:Landroid/text/SpannableStringBuilder;
    :try_end_152
    .catch Ljava/io/IOException; {:try_start_116 .. :try_end_152} :catch_159
    .catchall {:try_start_116 .. :try_end_152} :catchall_16a

    .line 58
    :cond_152
    :try_start_152
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 59
    :cond_155
    :goto_155
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_158
    .catch Ljava/lang/Exception; {:try_start_152 .. :try_end_158} :catch_176
    .catch Ljava/lang/OutOfMemoryError; {:try_start_152 .. :try_end_158} :catch_174

    goto :goto_169

    :catch_159
    move-exception p2

    goto :goto_160

    :catchall_15b
    move-exception p2

    move-object p1, v2

    goto :goto_16b

    :catch_15e
    move-exception p2

    move-object p1, v2

    .line 60
    :goto_160
    :try_start_160
    invoke-static {p2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V
    :try_end_163
    .catchall {:try_start_160 .. :try_end_163} :catchall_16a

    if-eqz p1, :cond_155

    .line 61
    :try_start_165
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    goto :goto_155

    :goto_169
    return-object v1

    :catchall_16a
    move-exception p2

    :goto_16b
    if-eqz p1, :cond_170

    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 62
    :cond_170
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    .line 63
    throw p2
    :try_end_174
    .catch Ljava/lang/Exception; {:try_start_165 .. :try_end_174} :catch_176
    .catch Ljava/lang/OutOfMemoryError; {:try_start_165 .. :try_end_174} :catch_174

    :catch_174
    move-exception p1

    goto :goto_178

    :catch_176
    move-exception p1

    goto :goto_190

    .line 64
    :goto_178
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 65
    new-instance p1, Ljoa/zipper/editor/v/a$a;

    sget-object p2, Ljoa/zipper/editor/v/a$b;->a:Ljoa/zipper/editor/v/a$b;

    const p3, 0x7f0e0107

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Ljoa/zipper/editor/v/a$a;-><init>(Ljoa/zipper/editor/v/a$b;Ljava/lang/Object;)V

    invoke-static {p1}, Ljoa/zipper/editor/v/a;->a(Ljoa/zipper/editor/v/a$a;)V

    .line 66
    invoke-static {}, Lj/b/a/d/g;->a()V

    goto :goto_193

    .line 67
    :goto_190
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_193
    return-object v2
.end method

.method protected varargs a([Ljava/lang/String;)Ljava/lang/StringBuilder;
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1
    :try_start_2
    aget-object v0, p1, v0

    .line 2
    aget-object p1, p1, v1

    const-string v2, "content://"

    .line 3
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c} :catch_3e

    if-eqz v2, :cond_22

    .line 4
    :try_start_e
    iget-object v2, p0, Ljoa/zipper/editor/n;->i:Landroid/content/ContentResolver;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {p0, v0, v2, p1}, Ljoa/zipper/editor/n;->a(Ljava/lang/String;Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_1c} :catch_1d

    return-object p1

    :catch_1d
    move-exception p1

    .line 5
    :try_start_1e
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    goto :goto_50

    .line 6
    :cond_22
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_50

    .line 8
    iput-object v0, p0, Ljoa/zipper/editor/n;->c:Ljava/lang/String;
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_2f} :catch_3e

    .line 9
    :try_start_2f
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v0, v3, p1}, Ljoa/zipper/editor/n;->a(Ljava/lang/String;Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_38} :catch_39

    return-object p1

    :catch_39
    move-exception p1

    .line 10
    :try_start_3a
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3d} :catch_3e

    goto :goto_50

    :catch_3e
    move-exception p1

    .line 11
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 12
    iput-boolean v1, p0, Ljoa/zipper/editor/n;->j:Z

    .line 13
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_50

    .line 14
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/n;->k:Ljava/lang/String;

    :cond_50
    :goto_50
    const/4 p1, 0x0

    return-object p1
.end method

.method protected a(Ljava/lang/StringBuilder;)V
    .registers 12

    const/4 v0, 0x0

    .line 100
    :try_start_1
    iget-object v1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_fb

    if-eqz v1, :cond_1f

    .line 101
    iget-object p1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    if-eqz p1, :cond_1c

    iget-object p1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1c

    .line 102
    iget-object p1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    invoke-interface {p1}, Ljoa/zipper/editor/n$a;->a()V

    .line 103
    :cond_1c
    iput-object v0, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    return-void

    .line 104
    :cond_1f
    :try_start_1f
    iget-boolean v1, p0, Ljoa/zipper/editor/n;->j:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_4d

    .line 105
    iget-object p1, p0, Ljoa/zipper/editor/n;->k:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_37

    .line 106
    iget-object p1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    iget-object v1, p0, Ljoa/zipper/editor/n;->k:Ljava/lang/String;

    invoke-static {p1, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_37
    .catchall {:try_start_1f .. :try_end_37} :catchall_fb

    .line 107
    :cond_37
    iget-object p1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    if-eqz p1, :cond_4a

    iget-object p1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    if-eqz p1, :cond_4a

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4a

    .line 108
    iget-object p1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    invoke-interface {p1}, Ljoa/zipper/editor/n$a;->a()V

    .line 109
    :cond_4a
    iput-object v0, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    return-void

    :cond_4d
    const/4 v1, 0x1

    if-eqz p1, :cond_73

    .line 110
    :try_start_50
    iget-object v3, p0, Ljoa/zipper/editor/n;->l:Landroid/text/SpannableStringBuilder;

    if-eqz v3, :cond_73

    .line 111
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0xe

    if-lt v3, v4, :cond_64

    .line 112
    iget-object v3, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    iget-object v4, p0, Ljoa/zipper/editor/n;->l:Landroid/text/SpannableStringBuilder;

    const-wide/16 v5, 0x7d0

    invoke-static {v3, v4, v5, v6}, Ljoa/zipper/editor/control/c;->a(Landroidx/appcompat/app/AppCompatActivity;Ljava/lang/CharSequence;J)V

    goto :goto_83

    .line 113
    :cond_64
    new-instance v3, Ljoa/zipper/editor/control/b;

    iget-object v4, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    invoke-direct {v3, v4}, Ljoa/zipper/editor/control/b;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Ljoa/zipper/editor/n;->l:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v3, v4, v1}, Ljoa/zipper/editor/control/b;->a(Landroid/text/SpannableStringBuilder;I)V

    goto :goto_83

    :catch_71
    move-exception p1

    goto :goto_cf

    :cond_73
    if-eqz p1, :cond_76

    goto :goto_83

    .line 114
    :cond_76
    new-instance v3, Ljoa/zipper/editor/control/b;

    iget-object v4, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    invoke-direct {v3, v4}, Ljoa/zipper/editor/control/b;-><init>(Landroid/content/Context;)V

    const v4, 0x7f0e012d

    invoke-virtual {v3, v4, v1}, Ljoa/zipper/editor/control/b;->a(IZ)V
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_83} :catch_71
    .catchall {:try_start_50 .. :try_end_83} :catchall_fb

    .line 115
    :goto_83
    :try_start_83
    iget-object v3, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    if-eqz v3, :cond_b7

    iget-object v3, p0, Ljoa/zipper/editor/n;->c:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_8d
    .catchall {:try_start_83 .. :try_end_8d} :catchall_fb

    if-nez v3, :cond_b7

    .line 116
    :try_start_8f
    iget-object v4, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    iget-object v6, p0, Ljoa/zipper/editor/n;->c:Ljava/lang/String;

    iget-object v7, p0, Ljoa/zipper/editor/n;->d:Ljava/lang/String;

    iget v8, p0, Ljoa/zipper/editor/n;->f:I

    iget v9, p0, Ljoa/zipper/editor/n;->b:I

    move-object v5, p1

    invoke-interface/range {v4 .. v9}, Ljoa/zipper/editor/n$a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_9d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8f .. :try_end_9d} :catch_9f
    .catchall {:try_start_8f .. :try_end_9d} :catchall_fb

    const/4 v2, 0x1

    goto :goto_b7

    :catch_9f
    move-exception p1

    .line 117
    :try_start_a0
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 118
    new-instance p1, Ljoa/zipper/editor/v/a$a;

    sget-object v1, Ljoa/zipper/editor/v/a$b;->a:Ljoa/zipper/editor/v/a$b;

    const v3, 0x7f0e0107

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p1, v1, v3}, Ljoa/zipper/editor/v/a$a;-><init>(Ljoa/zipper/editor/v/a$b;Ljava/lang/Object;)V

    invoke-static {p1}, Ljoa/zipper/editor/v/a;->a(Ljoa/zipper/editor/v/a$a;)V

    .line 119
    invoke-static {}, Lj/b/a/d/g;->a()V
    :try_end_b7
    .catchall {:try_start_a0 .. :try_end_b7} :catchall_fb

    :cond_b7
    :goto_b7
    if-nez v2, :cond_cc

    .line 120
    iget-object p1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    if-eqz p1, :cond_cc

    iget-object p1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    if-eqz p1, :cond_cc

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_cc

    .line 121
    iget-object p1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    invoke-interface {p1}, Ljoa/zipper/editor/n$a;->a()V

    .line 122
    :cond_cc
    iput-object v0, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    return-void

    .line 123
    :goto_cf
    :try_start_cf
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 124
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_e5

    .line 125
    iget-object v1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_e5
    .catchall {:try_start_cf .. :try_end_e5} :catchall_fb

    .line 126
    :cond_e5
    iget-object p1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    if-eqz p1, :cond_f8

    iget-object p1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    if-eqz p1, :cond_f8

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_f8

    .line 127
    iget-object p1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    invoke-interface {p1}, Ljoa/zipper/editor/n$a;->a()V

    .line 128
    :cond_f8
    iput-object v0, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    return-void

    :catchall_fb
    move-exception p1

    .line 129
    iget-object v1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    if-eqz v1, :cond_10f

    iget-object v1, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    if-eqz v1, :cond_10f

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_10f

    .line 130
    iget-object v1, p0, Ljoa/zipper/editor/n;->a:Ljoa/zipper/editor/n$a;

    invoke-interface {v1}, Ljoa/zipper/editor/n$a;->a()V

    .line 131
    :cond_10f
    iput-object v0, p0, Ljoa/zipper/editor/n;->h:Landroidx/appcompat/app/AppCompatActivity;

    .line 132
    throw p1
.end method

.method public synthetic a(Ljava/lang/Throwable;)V
    .registers 3

    .line 133
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 134
    invoke-static {}, Lj/b/a/d/b;->b()Lj/b/a/d/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lj/b/a/d/b;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    .line 135
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/n;->a(Ljava/lang/StringBuilder;)V

    return-void
.end method

.method public synthetic b([Ljava/lang/String;)Ljava/lang/StringBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/n;->a([Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public varargs c([Ljava/lang/String;)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/n;->m:Le/a/j/b;

    if-eqz v0, :cond_7

    .line 2
    invoke-interface {v0}, Le/a/j/b;->c()V

    .line 3
    :cond_7
    new-instance v0, Ljoa/zipper/editor/b;

    invoke-direct {v0, p0, p1}, Ljoa/zipper/editor/b;-><init>(Ljoa/zipper/editor/n;[Ljava/lang/String;)V

    invoke-static {v0}, Le/a/f;->a(Ljava/util/concurrent/Callable;)Le/a/f;

    move-result-object p1

    .line 4
    invoke-static {}, Le/a/o/a;->a()Le/a/e;

    move-result-object v0

    invoke-virtual {p1, v0}, Le/a/f;->b(Le/a/e;)Le/a/f;

    move-result-object p1

    .line 5
    invoke-static {}, Le/a/i/b/a;->a()Le/a/e;

    move-result-object v0

    invoke-virtual {p1, v0}, Le/a/f;->a(Le/a/e;)Le/a/f;

    move-result-object p1

    new-instance v0, Ljoa/zipper/editor/a;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/a;-><init>(Ljoa/zipper/editor/n;)V

    new-instance v1, Ljoa/zipper/editor/c;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/c;-><init>(Ljoa/zipper/editor/n;)V

    .line 6
    invoke-virtual {p1, v0, v1}, Le/a/f;->a(Le/a/l/c;Le/a/l/c;)Le/a/j/b;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/n;->m:Le/a/j/b;

    return-void
.end method
