.class public Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/ActivityPicker$PickAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field protected static f:Ljoa/zipper/editor/ActivityPicker$b;


# instance fields
.field a:Ljava/lang/CharSequence;

.field b:Landroid/graphics/drawable/Drawable;

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;

.field e:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;)V
    .registers 5

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    invoke-virtual {p3, p2}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->a:Ljava/lang/CharSequence;

    if-nez v0, :cond_13

    .line 6
    iget-object v0, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v0, :cond_13

    .line 7
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iput-object v0, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->a:Ljava/lang/CharSequence;

    .line 8
    :cond_13
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->a(Landroid/content/Context;)Ljoa/zipper/editor/ActivityPicker$b;

    move-result-object p1

    invoke-virtual {p3, p2}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljoa/zipper/editor/ActivityPicker$b;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->b:Landroid/graphics/drawable/Drawable;

    .line 9
    iget-object p1, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p2, p1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p2, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object p2, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->c:Ljava/lang/String;

    .line 10
    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iput-object p1, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->d:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->a:Ljava/lang/CharSequence;

    .line 3
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->a(Landroid/content/Context;)Ljoa/zipper/editor/ActivityPicker$b;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljoa/zipper/editor/ActivityPicker$b;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->b:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method a(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 4

    .line 6
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->c:Ljava/lang/String;

    if-eqz p1, :cond_18

    iget-object v1, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->d:Ljava/lang/String;

    if-eqz v1, :cond_18

    .line 8
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->e:Landroid/os/Bundle;

    if-eqz p1, :cond_24

    .line 10
    invoke-virtual {v0, p1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    goto :goto_24

    :cond_18
    const-string p1, "android.intent.action.CREATE_SHORTCUT"

    .line 11
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->a:Ljava/lang/CharSequence;

    const-string v1, "android.intent.extra.shortcut.NAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    .line 13
    :cond_24
    :goto_24
    iget-object p1, p0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->a:Ljava/lang/CharSequence;

    const-string v1, "joa_text_editor_extra_appname"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    return-object v0
.end method

.method protected a(Landroid/content/Context;)Ljoa/zipper/editor/ActivityPicker$b;
    .registers 4

    .line 1
    sget-object v0, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->f:Ljoa/zipper/editor/ActivityPicker$b;

    if-nez v0, :cond_1b

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f07004b

    .line 3
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    .line 4
    new-instance v1, Ljoa/zipper/editor/ActivityPicker$b;

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    invoke-direct {v1, v0, v0, p1}, Ljoa/zipper/editor/ActivityPicker$b;-><init>(IILandroid/util/DisplayMetrics;)V

    sput-object v1, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->f:Ljoa/zipper/editor/ActivityPicker$b;

    .line 5
    :cond_1b
    sget-object p1, Ljoa/zipper/editor/ActivityPicker$PickAdapter$a;->f:Ljoa/zipper/editor/ActivityPicker$b;

    return-object p1
.end method
