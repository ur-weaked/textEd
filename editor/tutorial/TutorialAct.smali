.class public Ljoa/zipper/editor/tutorial/TutorialAct;
.super Landroid/app/Activity;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Landroid/widget/Button;

.field private b:Landroid/widget/Spinner;

.field private c:Landroid/widget/Spinner;

.field private d:Landroid/widget/ViewFlipper;

.field private e:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a()V
    .registers 8

    const v0, 0x7f09007a

    .line 1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewFlipper;

    iput-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->d:Landroid/widget/ViewFlipper;

    const v0, 0x7f09015e

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v0, 0x7f0900d8

    .line 3
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->a:Landroid/widget/Button;

    const v0, 0x7f09006e

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v0, 0x7f09006a

    .line 5
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->e:Landroid/widget/TextView;

    const v0, 0x7f09003d

    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->b:Landroid/widget/Spinner;

    const v0, 0x7f09003e

    .line 7
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->c:Landroid/widget/Spinner;

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->a:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->b:Landroid/widget/Spinner;

    iget-object v1, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->c:Landroid/widget/Spinner;

    invoke-static {p0, v0, v1}, Ljoa/zipper/editor/v/g;->a(Landroid/content/Context;Landroid/widget/Spinner;Landroid/widget/Spinner;)V

    .line 10
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 11
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    const-string v1, ""

    const-string v2, "CHARSET_OPEN"

    .line 12
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "CHARSET_SAVE"

    .line 13
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 14
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f030003

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 15
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f030005

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    .line 16
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_9c

    const/4 v4, 0x0

    .line 17
    :goto_88
    array-length v6, v1

    if-ge v4, v6, :cond_9c

    .line 18
    aget-object v6, v1, v4

    invoke-virtual {v2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_99

    .line 19
    iget-object v1, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->b:Landroid/widget/Spinner;

    invoke-virtual {v1, v4}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_9c

    :cond_99
    add-int/lit8 v4, v4, 0x1

    goto :goto_88

    .line 20
    :cond_9c
    :goto_9c
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_b7

    const/4 v1, 0x0

    .line 21
    :goto_a3
    array-length v2, v3

    if-ge v1, v2, :cond_b7

    .line 22
    aget-object v2, v3, v1

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b4

    .line 23
    iget-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->c:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_b7

    :cond_b4
    add-int/lit8 v1, v1, 0x1

    goto :goto_a3

    .line 24
    :cond_b7
    :goto_b7
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00f2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_f1

    .line 26
    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 27
    new-instance v0, Landroid/text/style/StyleSpan;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v3, 0x11

    invoke-virtual {v2, v0, v5, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 28
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const-string v3, "#418ceb"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v0, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v3, 0x21

    invoke-virtual {v2, v0, v5, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 29
    iget-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_f6

    .line 30
    :cond_f1
    iget-object v1, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->e:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_f6
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 2

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setResult(I)V

    .line 2
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 8

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->a:Landroid/widget/Button;

    if-ne v0, p1, :cond_72

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->d:Landroid/widget/ViewFlipper;

    invoke-virtual {p1}, Landroid/widget/ViewFlipper;->getDisplayedChild()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_1b

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->d:Landroid/widget/ViewFlipper;

    invoke-virtual {p1, v0}, Landroid/widget/ViewFlipper;->setDisplayedChild(I)V

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->a:Landroid/widget/Button;

    const v0, 0x7f0e0051

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    goto :goto_72

    .line 5
    :cond_1b
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 6
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 7
    iget-object v1, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->b:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    .line 8
    iget-object v2, p0, Ljoa/zipper/editor/tutorial/TutorialAct;->c:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    const/4 v3, -0x1

    if-eq v1, v3, :cond_4a

    .line 9
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f030003

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    .line 10
    aget-object v1, v4, v1

    const-string v4, "CHARSET_OPEN"

    .line 11
    invoke-interface {p1, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 12
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->e()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v4

    iput-object v1, v4, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    :cond_4a
    if-eq v2, v3, :cond_64

    .line 13
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f030005

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 14
    aget-object v1, v1, v2

    const-string v2, "CHARSET_SAVE"

    .line 15
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 16
    invoke-static {}, Ljoa/zipper/editor/SettingsActivity;->e()Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v2

    iput-object v1, v2, Ljoa/zipper/editor/SettingsActivity$s;->v:Ljava/lang/String;

    :cond_64
    const-string v1, "LAUNCHED_TUTORIAL"

    .line 17
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 18
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 19
    invoke-virtual {p0, v3}, Landroid/app/Activity;->setResult(I)V

    .line 20
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_72
    :goto_72
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0065

    .line 2
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/tutorial/TutorialAct;->a()V

    return-void
.end method
