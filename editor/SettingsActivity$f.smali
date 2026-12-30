.class Ljoa/zipper/editor/SettingsActivity$f;
.super Lj/b/a/a/d/a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/SettingsActivity;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lj/b/a/a/d/a<",
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/SettingsActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/SettingsActivity;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$f;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p0}, Lj/b/a/a/d/a;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/SettingsActivity$f;->a(Ljava/util/HashMap;)V

    return-void
.end method

.method public a(Ljava/util/HashMap;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$f;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-virtual {v0}, Landroid/preference/PreferenceActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 3
    :cond_9
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->i:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 4
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    const-string v1, "ABCD"

    iput-object v1, v0, Ljoa/zipper/editor/SettingsActivity$s;->i:Ljava/lang/String;

    .line 5
    :cond_1d
    new-instance v2, Ljoa/zipper/editor/t/b;

    invoke-direct {v2}, Ljoa/zipper/editor/t/b;-><init>()V

    .line 6
    iget-object v3, p0, Ljoa/zipper/editor/SettingsActivity$f;->a:Ljoa/zipper/editor/SettingsActivity;

    .line 7
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    iget-object v4, v0, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    iget-object v5, v0, Ljoa/zipper/editor/SettingsActivity$s;->i:Ljava/lang/String;

    new-instance v7, Ljoa/zipper/editor/SettingsActivity$f$a;

    invoke-direct {v7, p0}, Ljoa/zipper/editor/SettingsActivity$f$a;-><init>(Ljoa/zipper/editor/SettingsActivity$f;)V

    move-object v6, p1

    .line 8
    invoke-virtual/range {v2 .. v7}, Ljoa/zipper/editor/t/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Lj/b/a/a/d/a;)V

    return-void
.end method
