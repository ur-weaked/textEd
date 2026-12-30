.class Ljoa/zipper/editor/Main$p1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lj/b/a/a/d/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lj/b/a/a/d/a;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/Main;Lj/b/a/a/d/a;)V
    .registers 3

    .line 1
    iput-object p2, p0, Ljoa/zipper/editor/Main$p1;->a:Lj/b/a/a/d/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1
    check-cast p1, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    .line 2
    invoke-virtual {p1}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->a()I

    move-result p2

    .line 3
    invoke-virtual {p1}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->dismiss()V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/Main$p1;->a:Lj/b/a/a/d/a;

    if-eqz p1, :cond_14

    .line 5
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lj/b/a/a/d/a;->a(Ljava/lang/Object;)V

    :cond_14
    return-void
.end method
