.class Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->onCreateDialogView()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;)V
    .registers 2

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$a;->a:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    .line 1
    iget-object p3, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$a;->a:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

    invoke-static {p3}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a(Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;)I

    move-result p3

    if-ge p2, p3, :cond_11

    .line 2
    iget-object p3, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$a;->a:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

    invoke-static {p3}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a(Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3
    :cond_11
    iget-object p1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$a;->a:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

    invoke-static {p1}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->b(Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method
