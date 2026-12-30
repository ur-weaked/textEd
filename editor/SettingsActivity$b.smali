.class Ljoa/zipper/editor/SettingsActivity$b;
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
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$b;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .registers 4

    .line 1
    new-instance p1, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;

    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$b;->a:Ljoa/zipper/editor/SettingsActivity;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;-><init>(Landroid/content/Context;Z)V

    .line 2
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->d()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    iget v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->o:I

    invoke-virtual {p1, v0}, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;->a(I)Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;

    new-instance v0, Ljoa/zipper/editor/SettingsActivity$b$a;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$b$a;-><init>(Ljoa/zipper/editor/SettingsActivity$b;)V

    .line 3
    invoke-virtual {p1, v0}, Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;->a(Landroid/content/DialogInterface$OnClickListener;)Lorg/test/flashtest/pref/colorpicker/ColorPickerDialog2;

    .line 4
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    const/4 p1, 0x1

    return p1
.end method
