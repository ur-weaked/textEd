.class public final Ljoa/zipper/editor/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/Date;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Ljava/util/Date;

    const-wide v1, 0x173bf131bcdL

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    sput-object v0, Ljoa/zipper/editor/i;->a:Ljava/util/Date;

    return-void
.end method
