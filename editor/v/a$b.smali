.class public final enum Ljoa/zipper/editor/v/a$b;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/v/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljoa/zipper/editor/v/a$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Ljoa/zipper/editor/v/a$b;

.field private static final synthetic b:[Ljoa/zipper/editor/v/a$b;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Ljoa/zipper/editor/v/a$b;

    const/4 v1, 0x0

    const-string v2, "Toast"

    invoke-direct {v0, v2, v1}, Ljoa/zipper/editor/v/a$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/v/a$b;->a:Ljoa/zipper/editor/v/a$b;

    const/4 v2, 0x1

    new-array v2, v2, [Ljoa/zipper/editor/v/a$b;

    aput-object v0, v2, v1

    .line 2
    sput-object v2, Ljoa/zipper/editor/v/a$b;->b:[Ljoa/zipper/editor/v/a$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljoa/zipper/editor/v/a$b;
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/v/a$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljoa/zipper/editor/v/a$b;

    return-object p0
.end method

.method public static values()[Ljoa/zipper/editor/v/a$b;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/v/a$b;->b:[Ljoa/zipper/editor/v/a$b;

    invoke-virtual {v0}, [Ljoa/zipper/editor/v/a$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/v/a$b;

    return-object v0
.end method
