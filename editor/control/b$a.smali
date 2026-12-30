.class Ljoa/zipper/editor/control/b$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/b;->a(Landroid/text/SpannableStringBuilder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lme/drakeet/support/toast/ToastCompat;

.field final synthetic c:Ljoa/zipper/editor/control/b;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/b;ILme/drakeet/support/toast/ToastCompat;)V
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/b$a;->c:Ljoa/zipper/editor/control/b;

    iput p2, p0, Ljoa/zipper/editor/control/b$a;->a:I

    iput-object p3, p0, Ljoa/zipper/editor/control/b$a;->b:Lme/drakeet/support/toast/ToastCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const/4 v0, 0x0

    .line 1
    :goto_1
    :try_start_1
    iget v1, p0, Ljoa/zipper/editor/control/b$a;->a:I

    if-ge v0, v1, :cond_1e

    iget-object v1, p0, Ljoa/zipper/editor/control/b$a;->c:Ljoa/zipper/editor/control/b;

    invoke-static {v1}, Ljoa/zipper/editor/control/b;->a(Ljoa/zipper/editor/control/b;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-wide/16 v1, 0x3e8

    .line 2
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/control/b$a;->b:Lme/drakeet/support/toast/ToastCompat;

    invoke-virtual {v1}, Lme/drakeet/support/toast/ToastCompat;->show()V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_17} :catch_1a

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catch_1a
    move-exception v0

    .line 4
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_1e
    return-void
.end method
