.class public final enum Ljoa/zipper/editor/q/f$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/q/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljoa/zipper/editor/q/f$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Ljoa/zipper/editor/q/f$a;

.field public static final enum b:Ljoa/zipper/editor/q/f$a;

.field public static final enum c:Ljoa/zipper/editor/q/f$a;

.field public static final enum d:Ljoa/zipper/editor/q/f$a;

.field public static final enum e:Ljoa/zipper/editor/q/f$a;

.field public static final enum f:Ljoa/zipper/editor/q/f$a;

.field private static final synthetic g:[Ljoa/zipper/editor/q/f$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 1
    new-instance v0, Ljoa/zipper/editor/q/f$a;

    const/4 v1, 0x0

    const-string v2, "INNER_STORAGE"

    invoke-direct {v0, v2, v1}, Ljoa/zipper/editor/q/f$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/q/f$a;->a:Ljoa/zipper/editor/q/f$a;

    new-instance v0, Ljoa/zipper/editor/q/f$a;

    const/4 v2, 0x1

    const-string v3, "EXTERNAL_STORAGE"

    invoke-direct {v0, v3, v2}, Ljoa/zipper/editor/q/f$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/q/f$a;->b:Ljoa/zipper/editor/q/f$a;

    new-instance v0, Ljoa/zipper/editor/q/f$a;

    const/4 v3, 0x2

    const-string v4, "OTG_STORAGE"

    invoke-direct {v0, v4, v3}, Ljoa/zipper/editor/q/f$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/q/f$a;->c:Ljoa/zipper/editor/q/f$a;

    new-instance v0, Ljoa/zipper/editor/q/f$a;

    const/4 v4, 0x3

    const-string v5, "SYSTEM_ROOT"

    invoke-direct {v0, v5, v4}, Ljoa/zipper/editor/q/f$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/q/f$a;->d:Ljoa/zipper/editor/q/f$a;

    new-instance v0, Ljoa/zipper/editor/q/f$a;

    const/4 v5, 0x4

    const-string v6, "START_FOLDER"

    invoke-direct {v0, v6, v5}, Ljoa/zipper/editor/q/f$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/q/f$a;->e:Ljoa/zipper/editor/q/f$a;

    new-instance v0, Ljoa/zipper/editor/q/f$a;

    const/4 v6, 0x5

    const-string v7, "NORMAL_FOLDER"

    invoke-direct {v0, v7, v6}, Ljoa/zipper/editor/q/f$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/q/f$a;->f:Ljoa/zipper/editor/q/f$a;

    const/4 v7, 0x6

    new-array v7, v7, [Ljoa/zipper/editor/q/f$a;

    .line 2
    sget-object v8, Ljoa/zipper/editor/q/f$a;->a:Ljoa/zipper/editor/q/f$a;

    aput-object v8, v7, v1

    sget-object v1, Ljoa/zipper/editor/q/f$a;->b:Ljoa/zipper/editor/q/f$a;

    aput-object v1, v7, v2

    sget-object v1, Ljoa/zipper/editor/q/f$a;->c:Ljoa/zipper/editor/q/f$a;

    aput-object v1, v7, v3

    sget-object v1, Ljoa/zipper/editor/q/f$a;->d:Ljoa/zipper/editor/q/f$a;

    aput-object v1, v7, v4

    sget-object v1, Ljoa/zipper/editor/q/f$a;->e:Ljoa/zipper/editor/q/f$a;

    aput-object v1, v7, v5

    aput-object v0, v7, v6

    sput-object v7, Ljoa/zipper/editor/q/f$a;->g:[Ljoa/zipper/editor/q/f$a;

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

.method public static valueOf(Ljava/lang/String;)Ljoa/zipper/editor/q/f$a;
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/q/f$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljoa/zipper/editor/q/f$a;

    return-object p0
.end method

.method public static values()[Ljoa/zipper/editor/q/f$a;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/q/f$a;->g:[Ljoa/zipper/editor/q/f$a;

    invoke-virtual {v0}, [Ljoa/zipper/editor/q/f$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/q/f$a;

    return-object v0
.end method
