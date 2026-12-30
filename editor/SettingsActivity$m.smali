.class Ljoa/zipper/editor/SettingsActivity$m;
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
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$m;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .registers 9

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$m;->a:Ljoa/zipper/editor/SettingsActivity;

    const-string v1, "WRAPCHAR_P"

    const-string v2, "WRAPWIDTH_P"

    const v3, 0x7f0e00c1

    const v4, 0x7f0e003e

    const/4 v5, 0x0

    const/16 v6, 0x63

    invoke-static/range {v0 .. v6}, Ljoa/zipper/editor/SettingsActivity;->a(Ljoa/zipper/editor/SettingsActivity;Ljava/lang/String;Ljava/lang/String;IIII)V

    const/4 p1, 0x1

    return p1
.end method
