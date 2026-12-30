.class Ljoa/zipper/editor/Main$k0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$k0;->a:Ljoa/zipper/editor/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main$k0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-static {v0}, Ljoa/zipper/editor/p;->a(Ljoa/zipper/editor/text/TextView;)Ljoa/zipper/editor/p$a;

    move-result-object v0

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/Main$k0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    if-eqz v1, :cond_1d

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main$k0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    goto :goto_1f

    :cond_1d
    const-string v1, ""

    .line 4
    :goto_1f
    new-instance v2, Ljava/text/DecimalFormat;

    const-string v3, "#,###"

    invoke-direct {v2, v3}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    .line 5
    iget-object v3, p0, Ljoa/zipper/editor/Main$k0;->a:Ljoa/zipper/editor/Main;

    const v4, 0x7f0e0111

    .line 6
    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget v6, v0, Ljoa/zipper/editor/p$a;->b:I

    int-to-long v6, v6

    .line 7
    invoke-virtual {v2, v6, v7}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    iget v6, v0, Ljoa/zipper/editor/p$a;->c:I

    int-to-long v6, v6

    .line 8
    invoke-virtual {v2, v6, v7}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    iget v6, v0, Ljoa/zipper/editor/p$a;->d:I

    int-to-long v6, v6

    .line 9
    invoke-virtual {v2, v6, v7}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x3

    iget v0, v0, Ljoa/zipper/editor/p$a;->a:I

    int-to-long v6, v0

    .line 10
    invoke-virtual {v2, v6, v7}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v5

    const/4 v0, 0x4

    aput-object v1, v4, v0

    .line 11
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/Main$k0;->a:Ljoa/zipper/editor/Main;

    const v2, 0x7f0e00d8

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ljoa/zipper/editor/Main$k0;->a:Ljoa/zipper/editor/Main;

    const v4, 0x104000a

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
