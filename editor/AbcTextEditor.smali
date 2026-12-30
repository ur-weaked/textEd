.class public Ljoa/zipper/editor/AbcTextEditor;
.super Landroidx/multidex/MultiDexApplication;
.source "SourceFile"


# static fields
.field public static d:Ljoa/zipper/editor/AbcTextEditor;

.field public static e:Z


# instance fields
.field private a:Landroid/os/Handler;

.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljoa/zipper/editor/Main;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljoa/zipper/editor/r/c;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x8

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    sput-boolean v0, Ljoa/zipper/editor/AbcTextEditor;->e:Z

    .line 3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    .line 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Landroidx/multidex/MultiDexApplication;-><init>()V

    return-void
.end method

.method private d()V
    .registers 1

    return-void
.end method

.method private e()Ljava/lang/String;
    .registers 3

    .line 1
    :try_start_0
    invoke-static {}, Ljava/text/SimpleDateFormat;->getInstance()Ljava/text/DateFormat;

    move-result-object v0

    sget-object v1, Ljoa/zipper/editor/i;->a:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_11

    :catch_b
    move-exception v0

    .line 2
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    const-string v0, ""

    :goto_11
    return-object v0
.end method


# virtual methods
.method public a()Landroid/os/Handler;
    .registers 2

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/AbcTextEditor;->a:Landroid/os/Handler;

    return-object v0
.end method

.method public a(Ljoa/zipper/editor/Main;)V
    .registers 3

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/AbcTextEditor;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_7

    .line 2
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    :cond_7
    if-eqz p1, :cond_10

    .line 3
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ljoa/zipper/editor/AbcTextEditor;->b:Ljava/lang/ref/WeakReference;

    :cond_10
    return-void
.end method

.method public b()Ljoa/zipper/editor/r/c;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/AbcTextEditor;->c:Ljoa/zipper/editor/r/c;

    return-object v0
.end method

.method public c()Ljoa/zipper/editor/Main;
    .registers 2

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/AbcTextEditor;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_b

    .line 2
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/Main;

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 2
    sput-object p0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    .line 3
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/AbcTextEditor;->a:Landroid/os/Handler;

    .line 4
    invoke-direct {p0}, Ljoa/zipper/editor/AbcTextEditor;->d()V

    .line 5
    invoke-static {p0}, Ljoa/zipper/editor/SettingsActivity;->a(Landroid/content/Context;)Z

    .line 6
    invoke-static {}, Lj/b/a/d/b;->b()Lj/b/a/d/b;

    move-result-object v0

    invoke-direct {p0}, Ljoa/zipper/editor/AbcTextEditor;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lj/b/a/d/b;->a(Landroid/content/Context;Ljava/lang/String;)V

    .line 7
    invoke-virtual {p0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lj/b/a/b/a;->c:Ljava/lang/String;

    .line 8
    :try_start_23
    new-instance v0, Ljoa/zipper/editor/r/c;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/r/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljoa/zipper/editor/AbcTextEditor;->c:Ljoa/zipper/editor/r/c;

    .line 9
    invoke-virtual {v0}, Ljoa/zipper/editor/r/c;->a()V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2d} :catch_2e

    goto :goto_32

    :catch_2e
    move-exception v0

    .line 10
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_32
    return-void
.end method
