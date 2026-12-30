.class Ljoa/zipper/editor/SettingsActivity$l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/SettingsActivity;->a(Ljava/lang/String;Ljava/lang/String;IIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/SharedPreferences;

.field final synthetic b:Landroid/widget/EditText;

.field final synthetic c:I

.field final synthetic d:I

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Landroid/widget/EditText;

.field final synthetic g:Ljava/lang/String;

.field final synthetic h:Ljoa/zipper/editor/SettingsActivity;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/SettingsActivity;Landroid/content/SharedPreferences;Landroid/widget/EditText;IILjava/lang/String;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 9

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity$l;->h:Ljoa/zipper/editor/SettingsActivity;

    iput-object p2, p0, Ljoa/zipper/editor/SettingsActivity$l;->a:Landroid/content/SharedPreferences;

    iput-object p3, p0, Ljoa/zipper/editor/SettingsActivity$l;->b:Landroid/widget/EditText;

    iput p4, p0, Ljoa/zipper/editor/SettingsActivity$l;->c:I

    iput p5, p0, Ljoa/zipper/editor/SettingsActivity$l;->d:I

    iput-object p6, p0, Ljoa/zipper/editor/SettingsActivity$l;->e:Ljava/lang/String;

    iput-object p7, p0, Ljoa/zipper/editor/SettingsActivity$l;->f:Landroid/widget/EditText;

    iput-object p8, p0, Ljoa/zipper/editor/SettingsActivity$l;->g:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity$l;->a:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 2
    iget-object p2, p0, Ljoa/zipper/editor/SettingsActivity$l;->b:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3
    :try_start_10
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    const/4 p2, 0x0

    .line 4
    :goto_16
    iget v0, p0, Ljoa/zipper/editor/SettingsActivity$l;->c:I

    const v1, 0x7f0e012c

    const/4 v2, 0x1

    if-lt p2, v0, :cond_22

    iget v0, p0, Ljoa/zipper/editor/SettingsActivity$l;->d:I

    if-le p2, v0, :cond_29

    .line 5
    :cond_22
    iget p2, p0, Ljoa/zipper/editor/SettingsActivity$l;->c:I

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$l;->h:Ljoa/zipper/editor/SettingsActivity;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    .line 7
    :cond_29
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$l;->e:Ljava/lang/String;

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 8
    iget-object p2, p0, Ljoa/zipper/editor/SettingsActivity$l;->f:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 9
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eq v0, v2, :cond_45

    .line 10
    iget-object p2, p0, Ljoa/zipper/editor/SettingsActivity$l;->h:Ljoa/zipper/editor/SettingsActivity;

    invoke-static {p2, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    const-string p2, "m"

    .line 11
    :cond_45
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity$l;->g:Ljava/lang/String;

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 12
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
