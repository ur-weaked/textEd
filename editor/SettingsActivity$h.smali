.class Ljoa/zipper/editor/SettingsActivity$h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/SettingsActivity;->a()V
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
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$h;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .registers 2

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$h;->a:Ljoa/zipper/editor/SettingsActivity;

    invoke-static {p1}, Ljoa/zipper/editor/SettingsActivity;->a(Ljoa/zipper/editor/SettingsActivity;)V

    const/4 p1, 0x0

    return p1
.end method
