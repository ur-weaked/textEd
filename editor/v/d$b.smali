.class Ljoa/zipper/editor/v/d$b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/v/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field static final a:Ljoa/zipper/editor/v/d;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Ljoa/zipper/editor/v/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljoa/zipper/editor/v/d;-><init>(Ljoa/zipper/editor/v/d$a;)V

    sput-object v0, Ljoa/zipper/editor/v/d$b;->a:Ljoa/zipper/editor/v/d;

    return-void
.end method
