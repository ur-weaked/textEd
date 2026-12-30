.class Ljoa/zipper/editor/SettingsActivity$j;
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
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$j;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .registers 4

    .line 1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$j;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$j;->a:Ljoa/zipper/editor/SettingsActivity;

    const v1, 0x7f0e00f4

    .line 2
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f0e009f

    .line 3
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ljoa/zipper/editor/SettingsActivity$j$b;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$j$b;-><init>(Ljoa/zipper/editor/SettingsActivity$j;)V

    const v1, 0x7f0e00a6

    .line 4
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ljoa/zipper/editor/SettingsActivity$j$a;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$j$a;-><init>(Ljoa/zipper/editor/SettingsActivity$j;)V

    const v1, 0x7f0e0084

    .line 5
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 6
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p1, 0x0

    return p1
.end method
