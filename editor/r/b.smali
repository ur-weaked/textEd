.class public Ljoa/zipper/editor/r/b;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "SourceFile"


# static fields
.field private static volatile a:Ljoa/zipper/editor/r/b;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    const-string v0, "historyDB"

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1
    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Ljoa/zipper/editor/r/b;
    .registers 3

    .line 1
    sget-object v0, Ljoa/zipper/editor/r/b;->a:Ljoa/zipper/editor/r/b;

    if-nez v0, :cond_17

    .line 2
    const-class v0, Ljoa/zipper/editor/r/b;

    monitor-enter v0

    .line 3
    :try_start_7
    sget-object v1, Ljoa/zipper/editor/r/b;->a:Ljoa/zipper/editor/r/b;

    if-nez v1, :cond_12

    .line 4
    new-instance v1, Ljoa/zipper/editor/r/b;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/r/b;-><init>(Landroid/content/Context;)V

    sput-object v1, Ljoa/zipper/editor/r/b;->a:Ljoa/zipper/editor/r/b;

    .line 5
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw p0

    .line 6
    :cond_17
    :goto_17
    sget-object p0, Ljoa/zipper/editor/r/b;->a:Ljoa/zipper/editor/r/b;

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    const-string v0, "CREATE TABLE HistoryTable(_id INTEGER PRIMARY KEY AUTOINCREMENT, file TEXT, charset TEXT, json TEXT, lastUpdateTime INTEGER, UNIQUE(file))"

    .line 1
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    const-string p2, "DROP TABLE IF EXISTS HistoryTable"

    .line 1
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/r/b;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method
