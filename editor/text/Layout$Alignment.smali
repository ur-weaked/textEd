.class public final enum Ljoa/zipper/editor/text/Layout$Alignment;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/Layout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Alignment"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljoa/zipper/editor/text/Layout$Alignment;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Ljoa/zipper/editor/text/Layout$Alignment;

.field public static final enum b:Ljoa/zipper/editor/text/Layout$Alignment;

.field public static final enum c:Ljoa/zipper/editor/text/Layout$Alignment;

.field private static final synthetic d:[Ljoa/zipper/editor/text/Layout$Alignment;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/Layout$Alignment;

    const/4 v1, 0x0

    const-string v2, "ALIGN_NORMAL"

    invoke-direct {v0, v2, v1}, Ljoa/zipper/editor/text/Layout$Alignment;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    .line 2
    new-instance v0, Ljoa/zipper/editor/text/Layout$Alignment;

    const/4 v2, 0x1

    const-string v3, "ALIGN_OPPOSITE"

    invoke-direct {v0, v3, v2}, Ljoa/zipper/editor/text/Layout$Alignment;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/Layout$Alignment;->b:Ljoa/zipper/editor/text/Layout$Alignment;

    .line 3
    new-instance v0, Ljoa/zipper/editor/text/Layout$Alignment;

    const/4 v3, 0x2

    const-string v4, "ALIGN_CENTER"

    invoke-direct {v0, v4, v3}, Ljoa/zipper/editor/text/Layout$Alignment;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/Layout$Alignment;->c:Ljoa/zipper/editor/text/Layout$Alignment;

    const/4 v4, 0x3

    new-array v4, v4, [Ljoa/zipper/editor/text/Layout$Alignment;

    .line 4
    sget-object v5, Ljoa/zipper/editor/text/Layout$Alignment;->a:Ljoa/zipper/editor/text/Layout$Alignment;

    aput-object v5, v4, v1

    sget-object v1, Ljoa/zipper/editor/text/Layout$Alignment;->b:Ljoa/zipper/editor/text/Layout$Alignment;

    aput-object v1, v4, v2

    aput-object v0, v4, v3

    sput-object v4, Ljoa/zipper/editor/text/Layout$Alignment;->d:[Ljoa/zipper/editor/text/Layout$Alignment;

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

.method public static valueOf(Ljava/lang/String;)Ljoa/zipper/editor/text/Layout$Alignment;
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/text/Layout$Alignment;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljoa/zipper/editor/text/Layout$Alignment;

    return-object p0
.end method

.method public static values()[Ljoa/zipper/editor/text/Layout$Alignment;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/Layout$Alignment;->d:[Ljoa/zipper/editor/text/Layout$Alignment;

    invoke-virtual {v0}, [Ljoa/zipper/editor/text/Layout$Alignment;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/Layout$Alignment;

    return-object v0
.end method
