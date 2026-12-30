.class public final enum Ljoa/zipper/editor/text/TextView$BufferType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BufferType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljoa/zipper/editor/text/TextView$BufferType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Ljoa/zipper/editor/text/TextView$BufferType;

.field public static final enum b:Ljoa/zipper/editor/text/TextView$BufferType;

.field public static final enum c:Ljoa/zipper/editor/text/TextView$BufferType;

.field private static final synthetic d:[Ljoa/zipper/editor/text/TextView$BufferType;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/TextView$BufferType;

    const/4 v1, 0x0

    const-string v2, "NORMAL"

    invoke-direct {v0, v2, v1}, Ljoa/zipper/editor/text/TextView$BufferType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->a:Ljoa/zipper/editor/text/TextView$BufferType;

    new-instance v0, Ljoa/zipper/editor/text/TextView$BufferType;

    const/4 v2, 0x1

    const-string v3, "SPANNABLE"

    invoke-direct {v0, v3, v2}, Ljoa/zipper/editor/text/TextView$BufferType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->b:Ljoa/zipper/editor/text/TextView$BufferType;

    new-instance v0, Ljoa/zipper/editor/text/TextView$BufferType;

    const/4 v3, 0x2

    const-string v4, "EDITABLE"

    invoke-direct {v0, v4, v3}, Ljoa/zipper/editor/text/TextView$BufferType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->c:Ljoa/zipper/editor/text/TextView$BufferType;

    const/4 v4, 0x3

    new-array v4, v4, [Ljoa/zipper/editor/text/TextView$BufferType;

    .line 2
    sget-object v5, Ljoa/zipper/editor/text/TextView$BufferType;->a:Ljoa/zipper/editor/text/TextView$BufferType;

    aput-object v5, v4, v1

    sget-object v1, Ljoa/zipper/editor/text/TextView$BufferType;->b:Ljoa/zipper/editor/text/TextView$BufferType;

    aput-object v1, v4, v2

    aput-object v0, v4, v3

    sput-object v4, Ljoa/zipper/editor/text/TextView$BufferType;->d:[Ljoa/zipper/editor/text/TextView$BufferType;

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

.method public static valueOf(Ljava/lang/String;)Ljoa/zipper/editor/text/TextView$BufferType;
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljoa/zipper/editor/text/TextView$BufferType;

    return-object p0
.end method

.method public static values()[Ljoa/zipper/editor/text/TextView$BufferType;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/TextView$BufferType;->d:[Ljoa/zipper/editor/text/TextView$BufferType;

    invoke-virtual {v0}, [Ljoa/zipper/editor/text/TextView$BufferType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/text/TextView$BufferType;

    return-object v0
.end method
