.class Ljoa/zipper/editor/ColorPickerDialog$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/ColorPickerDialog$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/ColorPickerDialog;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/ColorPickerDialog;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/ColorPickerDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/ColorPickerDialog$a;->a:Ljoa/zipper/editor/ColorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(II)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/ColorPickerDialog$a;->a:Ljoa/zipper/editor/ColorPickerDialog;

    invoke-static {v0}, Ljoa/zipper/editor/ColorPickerDialog;->a(Ljoa/zipper/editor/ColorPickerDialog;)Ljoa/zipper/editor/ColorPickerDialog$c;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljoa/zipper/editor/ColorPickerDialog$c;->a(II)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/ColorPickerDialog$a;->a:Ljoa/zipper/editor/ColorPickerDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
