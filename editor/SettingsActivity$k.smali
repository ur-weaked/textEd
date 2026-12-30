.class Ljoa/zipper/editor/SettingsActivity$k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/SettingsActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/SettingsActivity;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$k;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .registers 4

    .line 1
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$k;->a:Ljoa/zipper/editor/SettingsActivity;

    const v1, 0x7f0e0079

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2
    :try_start_14
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$k;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-virtual {v0, p1}, Landroid/preference/PreferenceActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_19} :catch_19

    .line 3
    :catch_19
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$k;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-virtual {p1}, Landroid/preference/PreferenceActivity;->finish()V

    const/4 p1, 0x0

    return p1
.end method
