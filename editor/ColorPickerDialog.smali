.class public Ljoa/zipper/editor/ColorPickerDialog;
.super Landroid/app/Dialog;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/ColorPickerDialog$b;,
        Ljoa/zipper/editor/ColorPickerDialog$c;
    }
.end annotation


# instance fields
.field private a:Ljoa/zipper/editor/ColorPickerDialog$c;

.field private b:Ljava/lang/String;

.field private c:Z

.field private d:I

.field private e:I


# direct methods
.method static synthetic a(Ljoa/zipper/editor/ColorPickerDialog;)Ljoa/zipper/editor/ColorPickerDialog$c;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/ColorPickerDialog;->a:Ljoa/zipper/editor/ColorPickerDialog$c;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 9

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    new-instance v2, Ljoa/zipper/editor/ColorPickerDialog$a;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/ColorPickerDialog$a;-><init>(Ljoa/zipper/editor/ColorPickerDialog;)V

    .line 3
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 4
    new-instance v6, Ljoa/zipper/editor/ColorPickerDialog$b;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v3, p0, Ljoa/zipper/editor/ColorPickerDialog;->e:I

    iget v4, p0, Ljoa/zipper/editor/ColorPickerDialog;->d:I

    iget-boolean v5, p0, Ljoa/zipper/editor/ColorPickerDialog;->c:Z

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Ljoa/zipper/editor/ColorPickerDialog$b;-><init>(Landroid/content/Context;Ljoa/zipper/editor/ColorPickerDialog$c;IIZ)V

    invoke-virtual {p0, v6, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5
    iget-object p1, p0, Ljoa/zipper/editor/ColorPickerDialog;->b:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method
