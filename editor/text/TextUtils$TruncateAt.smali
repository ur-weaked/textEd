.class public final enum Ljoa/zipper/editor/text/TextUtils$TruncateAt;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TruncateAt"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljoa/zipper/editor/text/TextUtils$TruncateAt;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

.field public static final enum b:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

.field public static final enum c:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

.field public static final enum d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

.field private static final synthetic e:[Ljoa/zipper/editor/text/TextUtils$TruncateAt;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    const/4 v1, 0x0

    const-string v2, "START"

    invoke-direct {v0, v2, v1}, Ljoa/zipper/editor/text/TextUtils$TruncateAt;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->a:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    const/4 v2, 0x1

    const-string v3, "MIDDLE"

    invoke-direct {v0, v3, v2}, Ljoa/zipper/editor/text/TextUtils$TruncateAt;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->b:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    const/4 v3, 0x2

    const-string v4, "END"

    invoke-direct {v0, v4, v3}, Ljoa/zipper/editor/text/TextUtils$TruncateAt;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->c:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    .line 4
    new-instance v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    const/4 v4, 0x3

    const-string v5, "MARQUEE"

    invoke-direct {v0, v5, v4}, Ljoa/zipper/editor/text/TextUtils$TruncateAt;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->d:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    const/4 v5, 0x4

    new-array v5, v5, [Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    .line 5
    sget-object v6, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->a:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    aput-object v6, v5, v1

    sget-object v1, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->b:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    aput-object v1, v5, v2

    sget-object v1, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->c:Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    aput-object v1, v5, v3

    aput-object v0, v5, v4

    sput-object v5, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->e:[Ljoa/zipper/editor/text/TextUtils$TruncateAt;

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

.method public static valueOf(Ljava/lang/String;)Ljoa/zipper/editor/text/TextUtils$TruncateAt;
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    return-object p0
.end method

.method public static values()[Ljoa/zipper/editor/text/TextUtils$TruncateAt;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/TextUtils$TruncateAt;->e:[Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    invoke-virtual {v0}, [Ljoa/zipper/editor/text/TextUtils$TruncateAt;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/TextUtils$TruncateAt;

    return-object v0
.end method
