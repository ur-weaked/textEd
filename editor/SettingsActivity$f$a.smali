.class Ljoa/zipper/editor/SettingsActivity$f$a;
.super Lj/b/a/a/d/a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/SettingsActivity$f;->a(Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lj/b/a/a/d/a<",
        "[",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/SettingsActivity$f;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/SettingsActivity$f;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$f$a;->a:Ljoa/zipper/editor/SettingsActivity$f;

    invoke-direct {p0}, Lj/b/a/a/d/a;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .registers 2

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/SettingsActivity$f$a;->a([Ljava/lang/String;)V

    return-void
.end method

.method public a([Ljava/lang/String;)V
    .registers 7

    const-string v0, ""

    if-eqz p1, :cond_84

    const v1, 0x7f0e005c

    .line 2
    :try_start_7
    array-length v2, p1

    const/4 v3, 0x3

    if-ne v2, v3, :cond_84

    const/4 v2, 0x0

    .line 3
    aget-object v3, p1, v2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4a

    const/4 v3, 0x1

    aget-object v4, p1, v3

    .line 4
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4a

    .line 5
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v4

    aget-object v2, p1, v2

    iput-object v2, v4, Ljoa/zipper/editor/SettingsActivity$s;->g:Ljava/lang/String;

    .line 6
    new-instance v2, Ljava/io/File;

    aget-object v3, p1, v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_5e

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_5e

    .line 8
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_3f

    goto :goto_5e

    .line 9
    :cond_3f
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v3

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    goto :goto_5e

    .line 10
    :cond_4a
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v2

    iget-object v3, p0, Ljoa/zipper/editor/SettingsActivity$f$a;->a:Ljoa/zipper/editor/SettingsActivity$f;

    iget-object v3, v3, Ljoa/zipper/editor/SettingsActivity$f;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-virtual {v3, v1}, Landroid/preference/PreferenceActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Ljoa/zipper/editor/SettingsActivity$s;->g:Ljava/lang/String;

    .line 11
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v2

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    .line 12
    :cond_5e
    :goto_5e
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v2

    const/4 v3, 0x2

    aget-object p1, p1, v3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Ljoa/zipper/editor/SettingsActivity$s;->i:Ljava/lang/String;
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_6b} :catch_6c

    goto :goto_84

    :catch_6c
    move-exception p1

    .line 13
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 14
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object p1

    iget-object v2, p0, Ljoa/zipper/editor/SettingsActivity$f$a;->a:Ljoa/zipper/editor/SettingsActivity$f;

    iget-object v2, v2, Ljoa/zipper/editor/SettingsActivity$f;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-virtual {v2, v1}, Landroid/preference/PreferenceActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Ljoa/zipper/editor/SettingsActivity$s;->g:Ljava/lang/String;

    .line 15
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object p1

    iput-object v0, p1, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    .line 16
    :cond_84
    :goto_84
    :try_start_84
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$f$a;->a:Ljoa/zipper/editor/SettingsActivity$f;

    iget-object p1, p1, Ljoa/zipper/editor/SettingsActivity$f;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 17
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "FONT_NAME"

    .line 18
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->g:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "FONT_PATH"

    .line 19
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "FONT_PREVIEW"

    .line 20
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v1

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->i:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 21
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_b4} :catch_b5

    goto :goto_b9

    :catch_b5
    move-exception p1

    .line 22
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_b9
    return-void
.end method
