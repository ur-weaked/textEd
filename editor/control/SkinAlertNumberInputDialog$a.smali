.class Ljoa/zipper/editor/control/SkinAlertNumberInputDialog$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog$a;->a:Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x2

    if-eq p2, p1, :cond_11

    .line 1
    :try_start_3
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_1f

    .line 2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_1f

    .line 3
    :cond_11
    iget-object p1, p0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog$a;->a:Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    invoke-static {p1}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->a(Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1a} :catch_1b

    goto :goto_1f

    :catch_1b
    move-exception p1

    .line 4
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_1f
    :goto_1f
    const/4 p1, 0x1

    return p1
.end method
