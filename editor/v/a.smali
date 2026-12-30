.class public Ljoa/zipper/editor/v/a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/v/a$a;,
        Ljoa/zipper/editor/v/a$b;
    }
.end annotation


# static fields
.field private static final a:Lorg/greenrobot/eventbus/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lorg/greenrobot/eventbus/c;

    invoke-direct {v0}, Lorg/greenrobot/eventbus/c;-><init>()V

    sput-object v0, Ljoa/zipper/editor/v/a;->a:Lorg/greenrobot/eventbus/c;

    return-void
.end method

.method public static a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    :try_start_0
    sget-object v0, Ljoa/zipper/editor/v/a;->a:Lorg/greenrobot/eventbus/c;

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/c;->b(Ljava/lang/Object;)V
    :try_end_5
    .catch Lorg/greenrobot/eventbus/e; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_a

    :catch_6
    move-exception p0

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_a
    return-void
.end method

.method public static a(Ljoa/zipper/editor/v/a$a;)V
    .registers 2

    .line 3
    sget-object v0, Ljoa/zipper/editor/v/a;->a:Lorg/greenrobot/eventbus/c;

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/c;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public static b(Ljava/lang/Object;)V
    .registers 2

    .line 1
    :try_start_0
    sget-object v0, Ljoa/zipper/editor/v/a;->a:Lorg/greenrobot/eventbus/c;

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/c;->c(Ljava/lang/Object;)V
    :try_end_5
    .catch Lorg/greenrobot/eventbus/e; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_a

    :catch_6
    move-exception p0

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_a
    return-void
.end method
