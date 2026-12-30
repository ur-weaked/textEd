.class public abstract Ljoa/zipper/editor/r/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field protected a:Landroid/database/sqlite/SQLiteDatabase;

.field private b:Ljoa/zipper/editor/r/b;

.field private c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/r/a;->c:Landroid/content/Context;

    .line 3
    invoke-static {p1}, Ljoa/zipper/editor/r/b;->a(Landroid/content/Context;)Ljoa/zipper/editor/r/b;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/r/a;->b:Ljoa/zipper/editor/r/b;

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/r/a;->a()V

    return-void
.end method

.method private a()V
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/r/a;->b:Ljoa/zipper/editor/r/b;

    if-nez v0, :cond_c

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/r/a;->c:Landroid/content/Context;

    invoke-static {v0}, Ljoa/zipper/editor/r/b;->a(Landroid/content/Context;)Ljoa/zipper/editor/r/b;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/r/a;->b:Ljoa/zipper/editor/r/b;

    .line 3
    :cond_c
    iget-object v0, p0, Ljoa/zipper/editor/r/a;->b:Ljoa/zipper/editor/r/b;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/r/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method
