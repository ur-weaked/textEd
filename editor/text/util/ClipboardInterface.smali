.class public final Ljoa/zipper/editor/text/util/ClipboardInterface;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final a:Ljava/lang/String; = "ClipboardInterface"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAllTextList(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v1, v2, :cond_34

    .line 3
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->getManager(Landroid/content/Context;)Landroid/text/ClipboardManager;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    const/4 v2, 0x0

    .line 4
    :goto_12
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v3

    if-ge v2, v3, :cond_34

    .line 5
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v3

    .line 6
    invoke-virtual {v3, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    .line 7
    invoke-virtual {v3, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 8
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_31

    .line 9
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_34
    return-object v0
.end method

.method public static getManager(Landroid/content/Context;)Landroid/text/ClipboardManager;
    .registers 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, "clipboard"

    const/16 v2, 0xb

    if-lt v0, v2, :cond_f

    .line 2
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ClipboardManager;

    goto :goto_15

    .line 3
    :cond_f
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/text/ClipboardManager;

    :goto_15
    return-object p0
.end method

.method public static getText(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 4

    .line 1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->getManager(Landroid/content/Context;)Landroid/text/ClipboardManager;

    move-result-object v0

    .line 2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v1, v2, :cond_22

    .line 3
    check-cast v0, Landroid/content/ClipboardManager;

    .line 4
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 5
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->hasText(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_20

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    :goto_21
    return-object p0

    .line 6
    :cond_22
    invoke-virtual {v0}, Landroid/text/ClipboardManager;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static hasText(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    .line 1
    :try_start_1
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->getManager(Landroid/content/Context;)Landroid/text/ClipboardManager;

    move-result-object v1

    .line 2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xb

    if-lt v2, v3, :cond_2d

    .line 3
    check-cast v1, Landroid/content/ClipboardManager;

    .line 4
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 5
    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v2
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_17} :catch_32

    if-lez v2, :cond_2c

    .line 6
    :try_start_19
    invoke-virtual {v1, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_25} :catch_28

    xor-int/lit8 p0, p0, 0x1

    return p0

    :catch_28
    move-exception p0

    .line 7
    :try_start_29
    invoke-static {p0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_2c
    return v0

    .line 8
    :cond_2d
    invoke-virtual {v1}, Landroid/text/ClipboardManager;->hasText()Z

    move-result p0
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_31} :catch_32

    return p0

    :catch_32
    move-exception p0

    .line 9
    invoke-static {p0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    return v0
.end method

.method public static setText(Ljava/lang/CharSequence;Landroid/content/Context;)V
    .registers 5

    const-string v0, "Clipboard bug"

    if-eqz p0, :cond_4f

    .line 1
    invoke-static {p1}, Ljoa/zipper/editor/text/util/ClipboardInterface;->getManager(Landroid/content/Context;)Landroid/text/ClipboardManager;

    move-result-object p1

    .line 2
    :try_start_8
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v1, v2, :cond_19

    .line 3
    check-cast p1, Landroid/content/ClipboardManager;

    const/4 v1, 0x0

    .line 4
    invoke-static {v1, p0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    goto :goto_1c

    .line 5
    :cond_19
    invoke-virtual {p1, p0}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V
    :try_end_1c
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_1c} :catch_35
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_1c} :catch_2a
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_1c} :catch_1f

    :goto_1c
    const-string p0, ""

    goto :goto_3f

    :catch_1f
    move-exception p0

    .line 6
    sget-object p1, Ljoa/zipper/editor/text/util/ClipboardInterface;->a:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 7
    invoke-virtual {p0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_3f

    :catch_2a
    move-exception p0

    .line 8
    sget-object p1, Ljoa/zipper/editor/text/util/ClipboardInterface;->a:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 9
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_3f

    :catch_35
    move-exception p0

    .line 10
    sget-object p1, Ljoa/zipper/editor/text/util/ClipboardInterface;->a:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 11
    invoke-virtual {p0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 12
    :goto_3f
    invoke-static {p0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4f

    .line 13
    new-instance p1, Ljoa/zipper/editor/v/a$a;

    sget-object v0, Ljoa/zipper/editor/v/a$b;->a:Ljoa/zipper/editor/v/a$b;

    invoke-direct {p1, v0, p0}, Ljoa/zipper/editor/v/a$a;-><init>(Ljoa/zipper/editor/v/a$b;Ljava/lang/Object;)V

    invoke-static {p1}, Ljoa/zipper/editor/v/a;->a(Ljoa/zipper/editor/v/a$a;)V

    :cond_4f
    return-void
.end method
