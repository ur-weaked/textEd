.class public Ljoa/zipper/editor/r/c;
.super Ljoa/zipper/editor/r/a;
.source "SourceFile"


# static fields
.field private static final d:Ljava/lang/String; = "c"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Ljoa/zipper/editor/r/a;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljoa/zipper/editor/r/d;
    .registers 12

    .line 8
    sget-object v0, Ljoa/zipper/editor/r/c;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getHistory() : - hotKey : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    iget-object v2, p0, Ljoa/zipper/editor/r/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v0, 0x1

    new-array v6, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p1, v6, v0

    const-string v3, "HistoryTable"

    const/4 v4, 0x0

    const-string v5, "file= ?"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_86

    .line 10
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 11
    :try_start_32
    new-instance v0, Ljoa/zipper/editor/r/d;

    invoke-direct {v0}, Ljoa/zipper/editor/r/d;-><init>()V

    const-string v1, "_id"

    .line 12
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/r/d;->a(I)V

    const-string v1, "file"

    .line 13
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/r/d;->b(Ljava/lang/String;)V

    const-string v1, "charset"

    .line 14
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/r/d;->a(Ljava/lang/String;)V

    const-string v1, "json"

    .line 15
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/r/d;->c(Ljava/lang/String;)V

    const-string v1, "lastUpdateTime"

    .line 16
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ljoa/zipper/editor/r/d;->a(J)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_79} :catch_7a

    return-object v0

    :catch_7a
    move-exception v0

    .line 17
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 18
    :cond_7e
    :try_start_7e
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_7e .. :try_end_81} :catch_82

    goto :goto_86

    :catch_82
    move-exception p1

    .line 19
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_86
    :goto_86
    const/4 p1, 0x0

    return-object p1
.end method

.method public a()V
    .registers 10

    const-string v0, "_id"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "HistoryTable"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v5, "SELECT count(*) FROM %s "

    .line 20
    invoke-static {v5, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 21
    iget-object v5, p0, Ljoa/zipper/editor/r/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v6, 0x0

    invoke-virtual {v5, v2, v6}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_37

    .line 22
    :try_start_19
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_24

    .line 23
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v5
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_23} :catch_2b
    .catchall {:try_start_19 .. :try_end_23} :catchall_29

    goto :goto_25

    :cond_24
    const/4 v5, 0x0

    .line 24
    :goto_25
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_38

    :catchall_29
    move-exception v0

    goto :goto_33

    :catch_2b
    move-exception v5

    .line 25
    :try_start_2c
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_29

    .line 26
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_37

    :goto_33
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 27
    throw v0

    :cond_37
    :goto_37
    const/4 v5, 0x0

    :goto_38
    const/16 v6, 0x64

    if-le v5, v6, :cond_70

    :try_start_3c
    const-string v7, "DELETE FROM %s WHERE %s in (SELECT %s FROM %s  ORDER BY %s asc limit %d)"

    const/4 v8, 0x6

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v3, v8, v4

    aput-object v0, v8, v1

    const/4 v1, 0x2

    aput-object v0, v8, v1

    const/4 v0, 0x3

    aput-object v3, v8, v0

    const/4 v0, 0x4

    const-string v1, "lastUpdateTime"

    aput-object v1, v8, v0

    const/4 v0, 0x5

    sub-int/2addr v5, v6

    .line 28
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v0

    .line 29
    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 30
    iget-object v1, p0, Ljoa/zipper/editor/r/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_61} :catch_64
    .catchall {:try_start_3c .. :try_end_61} :catchall_62

    goto :goto_68

    :catchall_62
    move-exception v0

    goto :goto_6c

    :catch_64
    move-exception v0

    .line 31
    :try_start_65
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_62

    .line 32
    :goto_68
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_70

    :goto_6c
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 33
    throw v0

    :cond_70
    :goto_70
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 8

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "file"

    .line 2
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "charset"

    .line 3
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "lastUpdateTime"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 5
    iget-object p2, p0, Ljoa/zipper/editor/r/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/String;

    const/4 p4, 0x0

    aput-object p1, p3, p4

    const-string p1, "HistoryTable"

    const-string p4, "file =? "

    invoke-virtual {p2, p1, v0, p4, p3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    int-to-long p2, p2

    const-wide/16 v1, 0x0

    cmp-long p4, p2, v1

    if-nez p4, :cond_4c

    .line 6
    iget-object p2, p0, Ljoa/zipper/editor/r/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3, v0}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    .line 7
    sget-object p3, Ljoa/zipper/editor/r/c;->d:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "addHistory() : - insertedRow : "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4c
    return-void
.end method
