.class Ljoa/zipper/editor/SettingsActivity$c$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/SettingsActivity$c;->onPreferenceClick(Landroid/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/SettingsActivity$c;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/SettingsActivity$c;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$c$a;->a:Ljoa/zipper/editor/SettingsActivity$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1
    check-cast p1, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;

    .line 2
    invoke-virtual {p1}, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;->a()I

    move-result p1

    .line 3
    iget-object p2, p0, Ljoa/zipper/editor/SettingsActivity$c$a;->a:Ljoa/zipper/editor/SettingsActivity$c;

    iget-object p2, p2, Ljoa/zipper/editor/SettingsActivity$c;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 4
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "HIGHLIGHT_COLOR"

    .line 5
    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 6
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
