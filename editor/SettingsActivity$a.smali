.class Ljoa/zipper/editor/SettingsActivity$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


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
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$a;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .registers 8

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$a;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 2
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "default"

    .line 3
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "BACKGROUND"

    const/high16 v3, -0x1000000

    const-string v4, "TEXT_COLOR"

    if-eqz v0, :cond_21

    .line 4
    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 p2, -0x1

    .line 5
    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_32

    :cond_21
    const-string v0, "black"

    .line 6
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_36

    const p2, -0x9090a

    .line 7
    invoke-interface {p1, v4, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 8
    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 9
    :goto_32
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1

    .line 10
    :cond_36
    new-instance p2, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;

    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$a;->a:Ljoa/zipper/editor/SettingsActivity;

    const/4 v2, 0x0

    invoke-direct {p2, v0, v2}, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;-><init>(Landroid/content/Context;Z)V

    .line 11
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    iget v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->n:I

    invoke-virtual {p2, v0}, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;->a(I)Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;

    new-instance v0, Ljoa/zipper/editor/SettingsActivity$a$a;

    invoke-direct {v0, p0, p1}, Ljoa/zipper/editor/SettingsActivity$a$a;-><init>(Ljoa/zipper/editor/SettingsActivity$a;Landroid/content/SharedPreferences$Editor;)V

    .line 12
    invoke-virtual {p2, v0}, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;->a(Landroid/content/DialogInterface$OnClickListener;)Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;

    .line 13
    invoke-virtual {p2}, Landroid/app/Dialog;->show()V

    return v1
.end method
