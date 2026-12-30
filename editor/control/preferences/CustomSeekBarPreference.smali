.class public Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;
.super Landroid/preference/DialogPreference;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;
    }
.end annotation


# instance fields
.field private a:Landroid/widget/SeekBar;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/TextView;

.field private d:Landroid/widget/TextView;

.field private e:I

.field private f:I

.field private g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 2
    invoke-direct {p0, p1, p2}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 3
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 4
    invoke-direct {p0, p1, p2, p3}, Landroid/preference/DialogPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 5
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->f:I

    return p0
.end method

.method private a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 2
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->getDialogLayoutResource()I

    move-result p1

    if-nez p1, :cond_c

    const p1, 0x7f0c0032

    .line 3
    invoke-virtual {p0, p1}, Landroid/preference/DialogPreference;->setDialogLayoutResource(I)V

    :cond_c
    return-void
.end method

.method static synthetic b(Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;)Landroid/widget/TextView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->d:Landroid/widget/TextView;

    return-object p0
.end method


# virtual methods
.method public a()Ljava/lang/CharSequence;
    .registers 2

    .line 10
    iget v0, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->e:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public a(I)V
    .registers 3

    .line 4
    iget v0, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->g:I

    if-le p1, v0, :cond_6

    move p1, v0

    goto :goto_9

    :cond_6
    if-gez p1, :cond_9

    const/4 p1, 0x0

    .line 5
    :cond_9
    :goto_9
    iget v0, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->e:I

    if-eq p1, v0, :cond_1f

    .line 6
    iput p1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->e:I

    .line 7
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->shouldPersist()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 8
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/preference/DialogPreference;->persistString(Ljava/lang/String;)Z

    .line 9
    :cond_1c
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->notifyChanged()V

    :cond_1f
    return-void
.end method

.method public b()I
    .registers 2

    .line 2
    iget v0, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->e:I

    return v0
.end method

.method public b(I)V
    .registers 2

    .line 3
    iput p1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->g:I

    return-void
.end method

.method public c(I)V
    .registers 2

    .line 1
    iput p1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->f:I

    return-void
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 1
    check-cast p1, Landroid/preference/Preference;

    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->compareTo(Landroid/preference/Preference;)I

    move-result p1

    return p1
.end method

.method public getSummary()Ljava/lang/CharSequence;
    .registers 5

    .line 1
    invoke-super {p0}, Landroid/preference/DialogPreference;->getSummary()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 2
    :cond_8
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->b()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->g:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onCreateDialogView()Landroid/view/View;
    .registers 4

    .line 1
    invoke-super {p0}, Landroid/preference/DialogPreference;->onCreateDialogView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900cd

    .line 2
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->d:Landroid/widget/TextView;

    const v1, 0x7f0900cf

    .line 3
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->b:Landroid/widget/TextView;

    const v1, 0x7f0900b3

    .line 4
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->c:Landroid/widget/TextView;

    const v1, 0x7f090121

    .line 5
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    iput-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a:Landroid/widget/SeekBar;

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->d:Landroid/widget/TextView;

    iget v2, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->e:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a:Landroid/widget/SeekBar;

    iget v2, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->g:I

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 8
    iget-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a:Landroid/widget/SeekBar;

    iget v2, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->e:I

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 9
    iget-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a:Landroid/widget/SeekBar;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 10
    iget-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a:Landroid/widget/SeekBar;

    new-instance v2, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$a;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$a;-><init>(Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;)V

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->b:Landroid/widget/TextView;

    iget v2, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->f:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->c:Landroid/widget/TextView;

    iget v2, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->g:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method protected onDialogClosed(Z)V
    .registers 3

    .line 1
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onDialogClosed(Z)V

    if-eqz p1, :cond_18

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    .line 3
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/preference/DialogPreference;->callChangeListener(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 4
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a(I)V

    :cond_18
    return-void
.end method

.method protected onGetDefaultValue(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .registers 3

    .line 1
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 4

    if-eqz p1, :cond_1e

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_1e

    .line 2
    :cond_f
    check-cast p1, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;

    .line 3
    invoke-virtual {p1}, Landroid/preference/Preference$BaseSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/preference/DialogPreference;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 4
    iget p1, p1, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;->a:I

    invoke-virtual {p0, p1}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a(I)V

    return-void

    .line 5
    :cond_1e
    :goto_1e
    invoke-super {p0, p1}, Landroid/preference/DialogPreference;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .registers 3

    .line 1
    invoke-super {p0}, Landroid/preference/DialogPreference;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 2
    invoke-virtual {p0}, Landroid/preference/DialogPreference;->isPersistent()Z

    move-result v1

    if-eqz v1, :cond_b

    return-object v0

    .line 3
    :cond_b
    new-instance v1, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;

    invoke-direct {v1, v0}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 4
    iget v0, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->e:I

    iput v0, v1, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference$SavedState;->a:I

    return-object v1
.end method

.method protected onSetInitialValue(ZLjava/lang/Object;)V
    .registers 4

    .line 1
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 2
    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    goto :goto_c

    :cond_b
    const/4 p2, 0x0

    .line 3
    :goto_c
    iget v0, p0, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->e:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/preference/DialogPreference;->getPersistedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-eqz p1, :cond_1d

    move p2, v0

    .line 4
    :cond_1d
    invoke-virtual {p0, p2}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a(I)V

    return-void
.end method
