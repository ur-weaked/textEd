.class Ljoa/zipper/editor/Main$p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/u/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljoa/zipper/editor/u/a<",
        "[",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;Ljava/lang/String;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$p;->b:Ljoa/zipper/editor/Main;

    iput-object p2, p0, Ljoa/zipper/editor/Main$p;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/Main$p;->a([Ljava/lang/String;)V

    return-void
.end method

.method public a([Ljava/lang/String;)V
    .registers 12

    if-eqz p1, :cond_65

    .line 2
    array-length v0, p1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_7

    goto :goto_65

    :cond_7
    const/4 v0, 0x0

    .line 3
    aget-object v2, p1, v0

    const/4 v3, 0x1

    .line 4
    aget-object v4, p1, v3

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x2

    .line 5
    aget-object p1, p1, v5

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    .line 6
    iget-object v6, p0, Ljoa/zipper/editor/Main$p;->b:Ljoa/zipper/editor/Main;

    invoke-static {v6}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v6

    invoke-virtual {v6}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    if-nez v4, :cond_27

    const-string v4, "\r"

    goto :goto_2e

    :cond_27
    if-ne v4, v5, :cond_2c

    const-string v4, "\r\n"

    goto :goto_2e

    :cond_2c
    const-string v4, "\n"

    .line 7
    :goto_2e
    iget-object v7, p0, Ljoa/zipper/editor/Main$p;->b:Ljoa/zipper/editor/Main;

    invoke-static {v7}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v7

    iput-boolean p1, v7, Ljoa/zipper/editor/q/d;->e:Z

    .line 8
    new-instance p1, Ljoa/zipper/editor/o;

    iget-object v7, p0, Ljoa/zipper/editor/Main$p;->b:Ljoa/zipper/editor/Main;

    const/4 v8, 0x0

    new-instance v9, Ljoa/zipper/editor/Main$p$a;

    invoke-direct {v9, p0}, Ljoa/zipper/editor/Main$p$a;-><init>(Ljoa/zipper/editor/Main$p;)V

    invoke-direct {p1, v7, v8, v9}, Ljoa/zipper/editor/o;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    const/4 v7, 0x5

    new-array v7, v7, [Ljava/lang/CharSequence;

    .line 9
    iget-object v8, p0, Ljoa/zipper/editor/Main$p;->a:Ljava/lang/String;

    aput-object v8, v7, v0

    aput-object v2, v7, v3

    aput-object v4, v7, v5

    aput-object v6, v7, v1

    const/4 v0, 0x4

    iget-object v1, p0, Ljoa/zipper/editor/Main$p;->b:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->t(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v1

    iget-boolean v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->s:Z

    if-eqz v1, :cond_5e

    const-string v1, "true"

    goto :goto_60

    :cond_5e
    const-string v1, "false"

    :goto_60
    aput-object v1, v7, v0

    invoke-virtual {p1, v7}, Ljoa/zipper/editor/o;->c([Ljava/lang/CharSequence;)V

    :cond_65
    :goto_65
    return-void
.end method
