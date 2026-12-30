.class Ljoa/zipper/editor/t/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Ljava/io/RandomAccessFile;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    return-void
.end method

.method private a()I
    .registers 2

    .line 47
    iget-object v0, p0, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method private a([BI)I
    .registers 4

    .line 50
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p2, p2, 0x1

    .line 51
    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p2, v0, 0x8

    or-int/2addr p1, p2

    return p1
.end method

.method private a([B)V
    .registers 3

    .line 48
    iget-object v0, p0, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v0

    array-length p1, p1

    if-ne v0, p1, :cond_a

    return-void

    .line 49
    :cond_a
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method private b()I
    .registers 5

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/t/d;->a()I

    move-result v0

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/t/d;->a()I

    move-result v1

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/t/d;->a()I

    move-result v2

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/t/d;->a()I

    move-result v3

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    or-int/2addr v0, v1

    or-int/2addr v0, v3

    return v0
.end method

.method private c()I
    .registers 3

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/t/d;->a()I

    move-result v0

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/t/d;->a()I

    move-result v1

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/String;
    .registers 18

    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 1
    :try_start_3
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    move-object/from16 v4, p1

    invoke-direct {v0, v4, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, v1, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    .line 2
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->b()I

    move-result v0
    :try_end_12
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_12} :catch_11e
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_12} :catch_10e
    .catchall {:try_start_3 .. :try_end_12} :catchall_fe

    const v3, 0x74727565

    if-eq v0, v3, :cond_29

    const/high16 v3, 0x10000

    if-eq v0, v3, :cond_29

    .line 3
    iget-object v0, v1, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_28

    .line 4
    :try_start_1f
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_23

    goto :goto_28

    :catch_23
    move-exception v0

    move-object v3, v0

    .line 5
    invoke-static {v3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_28
    :goto_28
    return-object v2

    .line 6
    :cond_29
    :try_start_29
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->c()I

    move-result v0

    .line 7
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->c()I

    .line 8
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->c()I

    .line 9
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->c()I

    const/4 v4, 0x0

    :goto_37
    if-ge v4, v0, :cond_ef

    .line 10
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->b()I

    move-result v5

    .line 11
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->b()I

    .line 12
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->b()I

    move-result v6

    .line 13
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/t/d;->b()I

    move-result v7

    const v8, 0x6e616d65

    if-ne v5, v8, :cond_ea

    .line 14
    new-array v5, v7, [B

    .line 15
    iget-object v8, v1, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    int-to-long v9, v6

    invoke-virtual {v8, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 16
    invoke-direct {v1, v5}, Ljoa/zipper/editor/t/d;->a([B)V

    const/4 v6, 0x2

    .line 17
    invoke-direct {v1, v5, v6}, Ljoa/zipper/editor/t/d;->a([BI)I

    move-result v8

    const/4 v9, 0x4

    .line 18
    invoke-direct {v1, v5, v9}, Ljoa/zipper/editor/t/d;->a([BI)I

    move-result v10

    const-string v11, ""

    const/4 v12, 0x0

    :goto_65
    if-ge v12, v8, :cond_d6

    mul-int/lit8 v13, v12, 0xc

    add-int/lit8 v13, v13, 0x6

    .line 19
    invoke-direct {v1, v5, v13}, Ljoa/zipper/editor/t/d;->a([BI)I

    move-result v14

    add-int/lit8 v15, v13, 0x2

    .line 20
    invoke-direct {v1, v5, v15}, Ljoa/zipper/editor/t/d;->a([BI)I

    move-result v15

    add-int/lit8 v3, v13, 0x6

    .line 21
    invoke-direct {v1, v5, v3}, Ljoa/zipper/editor/t/d;->a([BI)I

    move-result v3

    if-ne v3, v9, :cond_cf

    const/4 v3, 0x3

    const/4 v9, 0x1

    if-eqz v14, :cond_87

    if-eq v14, v9, :cond_87

    if-eq v14, v6, :cond_87

    if-ne v14, v3, :cond_cf

    :cond_87
    add-int/lit8 v2, v13, 0x8

    .line 22
    invoke-direct {v1, v5, v2}, Ljoa/zipper/editor/t/d;->a([BI)I

    move-result v2

    add-int/lit8 v13, v13, 0xa

    .line 23
    invoke-direct {v1, v5, v13}, Ljoa/zipper/editor/t/d;->a([BI)I

    move-result v13
    :try_end_93
    .catch Ljava/io/FileNotFoundException; {:try_start_29 .. :try_end_93} :catch_11e
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_93} :catch_10e
    .catchall {:try_start_29 .. :try_end_93} :catchall_fe

    add-int/2addr v13, v10

    if-ltz v13, :cond_cf

    add-int v6, v13, v2

    if-ge v6, v7, :cond_cf

    const-string v6, "UTF-16"

    if-nez v14, :cond_a5

    .line 24
    :try_start_9e
    new-instance v11, Ljava/lang/String;

    invoke-direct {v11, v5, v13, v2, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    :goto_a3
    const/4 v9, 0x2

    goto :goto_c9

    :cond_a5
    if-ne v14, v9, :cond_b7

    if-ne v15, v3, :cond_b1

    .line 25
    new-instance v11, Ljava/lang/String;

    const-string v3, "EUC-KR"

    invoke-direct {v11, v5, v13, v2, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    goto :goto_a3

    .line 26
    :cond_b1
    new-instance v11, Ljava/lang/String;

    invoke-direct {v11, v5, v13, v2}, Ljava/lang/String;-><init>([BII)V

    goto :goto_a3

    :cond_b7
    const/4 v9, 0x2

    if-ne v14, v9, :cond_c2

    .line 27
    new-instance v11, Ljava/lang/String;

    const-string v3, "US-ASCII"

    invoke-direct {v11, v5, v13, v2, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    goto :goto_c9

    :cond_c2
    if-ne v14, v3, :cond_c9

    .line 28
    new-instance v11, Ljava/lang/String;

    invoke-direct {v11, v5, v13, v2, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    :cond_c9
    :goto_c9
    const-string v2, "FontListManager"

    .line 29
    invoke-static {v2, v11}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d0

    :cond_cf
    const/4 v9, 0x2

    :goto_d0
    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x0

    const/4 v6, 0x2

    const/4 v9, 0x4

    goto :goto_65

    .line 30
    :cond_d6
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_da
    .catch Ljava/io/FileNotFoundException; {:try_start_9e .. :try_end_da} :catch_11e
    .catch Ljava/io/IOException; {:try_start_9e .. :try_end_da} :catch_10e
    .catchall {:try_start_9e .. :try_end_da} :catchall_fe

    if-nez v2, :cond_ea

    .line 31
    iget-object v0, v1, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_e9

    .line 32
    :try_start_e0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_e3
    .catch Ljava/io/IOException; {:try_start_e0 .. :try_end_e3} :catch_e4

    goto :goto_e9

    :catch_e4
    move-exception v0

    move-object v2, v0

    .line 33
    invoke-static {v2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_e9
    :goto_e9
    return-object v11

    :cond_ea
    add-int/lit8 v4, v4, 0x1

    const/4 v2, 0x0

    goto/16 :goto_37

    .line 34
    :cond_ef
    iget-object v0, v1, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_fc

    .line 35
    :try_start_f3
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_f6
    .catch Ljava/io/IOException; {:try_start_f3 .. :try_end_f6} :catch_f7

    goto :goto_fc

    :catch_f7
    move-exception v0

    move-object v2, v0

    .line 36
    invoke-static {v2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_fc
    :goto_fc
    const/4 v2, 0x0

    return-object v2

    :catchall_fe
    move-exception v0

    move-object v2, v0

    .line 37
    iget-object v0, v1, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_10d

    .line 38
    :try_start_104
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_107
    .catch Ljava/io/IOException; {:try_start_104 .. :try_end_107} :catch_108

    goto :goto_10d

    :catch_108
    move-exception v0

    move-object v3, v0

    .line 39
    invoke-static {v3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 40
    :cond_10d
    :goto_10d
    throw v2

    :catch_10e
    nop

    .line 41
    iget-object v0, v1, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_11c

    .line 42
    :try_start_113
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_116
    .catch Ljava/io/IOException; {:try_start_113 .. :try_end_116} :catch_117

    goto :goto_11c

    :catch_117
    move-exception v0

    move-object v2, v0

    .line 43
    invoke-static {v2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_11c
    :goto_11c
    const/4 v2, 0x0

    return-object v2

    :catch_11e
    nop

    .line 44
    iget-object v0, v1, Ljoa/zipper/editor/t/d;->a:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_12c

    .line 45
    :try_start_123
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_126
    .catch Ljava/io/IOException; {:try_start_123 .. :try_end_126} :catch_127

    goto :goto_12c

    :catch_127
    move-exception v0

    move-object v2, v0

    .line 46
    invoke-static {v2}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_12c
    :goto_12c
    const/4 v2, 0x0

    return-object v2
.end method
