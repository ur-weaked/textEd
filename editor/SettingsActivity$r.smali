.class final enum Ljoa/zipper/editor/SettingsActivity$r;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "r"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljoa/zipper/editor/SettingsActivity$r;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Ljoa/zipper/editor/SettingsActivity$r;

.field public static final enum c:Ljoa/zipper/editor/SettingsActivity$r;

.field public static final enum d:Ljoa/zipper/editor/SettingsActivity$r;

.field public static final enum e:Ljoa/zipper/editor/SettingsActivity$r;

.field private static final synthetic f:[Ljoa/zipper/editor/SettingsActivity$r;


# instance fields
.field a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 1
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$r;

    const/4 v1, 0x0

    const-string v2, "Normal"

    const-string v3, "NORMAL"

    invoke-direct {v0, v2, v1, v3}, Ljoa/zipper/editor/SettingsActivity$r;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljoa/zipper/editor/SettingsActivity$r;->b:Ljoa/zipper/editor/SettingsActivity$r;

    new-instance v0, Ljoa/zipper/editor/SettingsActivity$r;

    const/4 v2, 0x1

    const-string v3, "Monospace"

    const-string v4, "MONOSPACE"

    invoke-direct {v0, v3, v2, v4}, Ljoa/zipper/editor/SettingsActivity$r;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljoa/zipper/editor/SettingsActivity$r;->c:Ljoa/zipper/editor/SettingsActivity$r;

    new-instance v0, Ljoa/zipper/editor/SettingsActivity$r;

    const/4 v3, 0x2

    const-string v4, "Serif"

    const-string v5, "SERIF"

    invoke-direct {v0, v4, v3, v5}, Ljoa/zipper/editor/SettingsActivity$r;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljoa/zipper/editor/SettingsActivity$r;->d:Ljoa/zipper/editor/SettingsActivity$r;

    new-instance v0, Ljoa/zipper/editor/SettingsActivity$r;

    const/4 v4, 0x3

    const-string v5, "SansSerif"

    const-string v6, "SANS_SERIF"

    invoke-direct {v0, v5, v4, v6}, Ljoa/zipper/editor/SettingsActivity$r;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljoa/zipper/editor/SettingsActivity$r;->e:Ljoa/zipper/editor/SettingsActivity$r;

    const/4 v5, 0x4

    new-array v5, v5, [Ljoa/zipper/editor/SettingsActivity$r;

    .line 2
    sget-object v6, Ljoa/zipper/editor/SettingsActivity$r;->b:Ljoa/zipper/editor/SettingsActivity$r;

    aput-object v6, v5, v1

    sget-object v1, Ljoa/zipper/editor/SettingsActivity$r;->c:Ljoa/zipper/editor/SettingsActivity$r;

    aput-object v1, v5, v2

    sget-object v1, Ljoa/zipper/editor/SettingsActivity$r;->d:Ljoa/zipper/editor/SettingsActivity$r;

    aput-object v1, v5, v3

    aput-object v0, v5, v4

    sput-object v5, Ljoa/zipper/editor/SettingsActivity$r;->f:[Ljoa/zipper/editor/SettingsActivity$r;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    iput-object p3, p0, Ljoa/zipper/editor/SettingsActivity$r;->a:Ljava/lang/String;

    return-void
.end method

.method static a(Ljava/lang/String;)Ljoa/zipper/editor/SettingsActivity$r;
    .registers 6

    .line 1
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity$r;->values()[Ljoa/zipper/editor/SettingsActivity$r;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_16

    aget-object v3, v0, v2

    .line 2
    iget-object v4, v3, Ljoa/zipper/editor/SettingsActivity$r;->a:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_13

    return-object v3

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ljoa/zipper/editor/SettingsActivity$r;
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/SettingsActivity$r;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljoa/zipper/editor/SettingsActivity$r;

    return-object p0
.end method

.method public static values()[Ljoa/zipper/editor/SettingsActivity$r;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/SettingsActivity$r;->f:[Ljoa/zipper/editor/SettingsActivity$r;

    invoke-virtual {v0}, [Ljoa/zipper/editor/SettingsActivity$r;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljoa/zipper/editor/SettingsActivity$r;

    return-object v0
.end method
