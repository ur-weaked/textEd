.class Ljoa/zipper/editor/SettingsActivity$a$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/SettingsActivity$a;->onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/SharedPreferences$Editor;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/SettingsActivity$a;Landroid/content/SharedPreferences$Editor;)V
    .registers 3

    .line 1
    iput-object p2, p0, Ljoa/zipper/editor/SettingsActivity$a$a;->a:Landroid/content/SharedPreferences$Editor;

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
    iget-object p2, p0, Ljoa/zipper/editor/SettingsActivity$a$a;->a:Landroid/content/SharedPreferences$Editor;

    const-string v0, "BACKGROUND"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$a$a;->a:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
