.class Ljoa/zipper/editor/SettingsActivity$j$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/SettingsActivity$j;->onPreferenceClick(Landroid/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/SettingsActivity$j;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/SettingsActivity$j;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$j$b;->a:Ljoa/zipper/editor/SettingsActivity$j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$j$b;->a:Ljoa/zipper/editor/SettingsActivity$j;

    iget-object p1, p1, Ljoa/zipper/editor/SettingsActivity$j;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 3
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 4
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    const-string p2, "LastVersion"

    const/4 v0, 0x0

    .line 5
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$j$b;->a:Ljoa/zipper/editor/SettingsActivity$j;

    iget-object p1, p1, Ljoa/zipper/editor/SettingsActivity$j;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-static {p1}, Ljoa/zipper/editor/SettingsActivity;->a(Landroid/content/Context;)Z

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$j$b;->a:Ljoa/zipper/editor/SettingsActivity$j;

    iget-object p1, p1, Ljoa/zipper/editor/SettingsActivity$j;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-virtual {p1}, Landroid/preference/PreferenceActivity;->finish()V

    return-void
.end method
