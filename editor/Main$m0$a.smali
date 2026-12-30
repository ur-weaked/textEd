.class Ljoa/zipper/editor/Main$m0$a;
.super Lj/b/a/a/d/a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main$m0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lj/b/a/a/d/a<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/Main$m0;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main$m0;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main$m0$a;->a:Ljoa/zipper/editor/Main$m0;

    invoke-direct {p0}, Lj/b/a/a/d/a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Integer;)V
    .registers 4

    .line 2
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main$m0$a;->a:Ljoa/zipper/editor/Main$m0;

    iget-object v0, v0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getLineCount()I

    move-result v0

    if-lt p1, v0, :cond_22

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/Main$m0$a;->a:Ljoa/zipper/editor/Main$m0;

    iget-object p1, p1, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    invoke-static {p1}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->getLineCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :cond_22
    if-gez p1, :cond_25

    const/4 p1, 0x0

    .line 5
    :cond_25
    iget-object v0, p0, Ljoa/zipper/editor/Main$m0$a;->a:Ljoa/zipper/editor/Main$m0;

    iget-object v0, v0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getLayout()Ljoa/zipper/editor/text/Layout;

    move-result-object v0

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/Main$m0$a;->a:Ljoa/zipper/editor/Main$m0;

    iget-object v1, v1, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v1}, Ljoa/zipper/editor/Main;->t(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v1

    iget-boolean v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->l:Z

    if-eqz v1, :cond_43

    add-int/lit8 p1, p1, 0x1

    .line 7
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/Layout;->realLineToVirtualLine(I)I

    move-result p1

    .line 8
    :cond_43
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/Layout;->getLineStart(I)I

    move-result p1

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/Main$m0$a;->a:Ljoa/zipper/editor/Main$m0;

    iget-object v0, v0, Ljoa/zipper/editor/Main$m0;->a:Ljoa/zipper/editor/Main;

    invoke-static {v0}, Ljoa/zipper/editor/Main;->i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/EditText;->setSelection(I)V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_52} :catch_52

    :catch_52
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/Main$m0$a;->a(Ljava/lang/Integer;)V

    return-void
.end method
