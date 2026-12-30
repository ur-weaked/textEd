.class public Ljoa/zipper/editor/SettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "SourceFile"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/SettingsActivity$q;,
        Ljoa/zipper/editor/SettingsActivity$p;,
        Ljoa/zipper/editor/SettingsActivity$s;,
        Ljoa/zipper/editor/SettingsActivity$r;
    }
.end annotation


# static fields
.field public static final u:Ljava/lang/String;

.field private static v:Ljoa/zipper/editor/SettingsActivity$s;


# instance fields
.field private a:Landroid/preference/PreferenceScreen;

.field private b:Landroid/preference/PreferenceManager;

.field private c:Landroid/preference/ListPreference;

.field private d:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

.field private e:Landroid/preference/Preference;

.field private f:Landroid/preference/ListPreference;

.field private g:Landroid/preference/ListPreference;

.field private h:Landroid/preference/ListPreference;

.field private i:Landroid/preference/Preference;

.field private j:Landroid/preference/ListPreference;

.field private k:Landroid/preference/Preference;

.field private l:Landroid/preference/Preference;

.field private m:Landroid/preference/Preference;

.field private n:Ljoa/zipper/editor/SettingsActivity$q;

.field private o:Landroid/preference/Preference$OnPreferenceClickListener;

.field private p:Landroid/preference/Preference$OnPreferenceChangeListener;

.field private q:Landroid/preference/Preference$OnPreferenceClickListener;

.field private r:Landroid/preference/Preference$OnPreferenceClickListener;

.field private s:Landroid/preference/Preference$OnPreferenceClickListener;

.field private t:Landroid/preference/Preference$OnPreferenceClickListener;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-class v0, Ljoa/zipper/editor/SettingsActivity;

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/GEditor"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljoa/zipper/editor/SettingsActivity;->u:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    .line 3
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->b:Landroid/preference/PreferenceManager;

    .line 4
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$j;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$j;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->o:Landroid/preference/Preference$OnPreferenceClickListener;

    .line 5
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$k;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$k;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    .line 6
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$m;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$m;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    .line 7
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$n;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$n;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    .line 8
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$o;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$o;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    .line 9
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$a;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$a;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->p:Landroid/preference/Preference$OnPreferenceChangeListener;

    .line 10
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$b;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$b;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->q:Landroid/preference/Preference$OnPreferenceClickListener;

    .line 11
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$c;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$c;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->r:Landroid/preference/Preference$OnPreferenceClickListener;

    .line 12
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$d;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$d;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->s:Landroid/preference/Preference$OnPreferenceClickListener;

    .line 13
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$e;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/SettingsActivity$e;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->t:Landroid/preference/Preference$OnPreferenceClickListener;

    return-void
.end method

.method private static a(Landroid/content/Context;I)I
    .registers 6

    .line 210
    :try_start_0
    sget-object v0, Landroid/R$styleable;->TextView:[I

    const v1, 0x1010084

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 211
    invoke-virtual {p0, v3, v0, v1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    .line 212
    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-eq v0, v2, :cond_19

    .line 213
    sget-object v1, Landroid/R$styleable;->TextAppearance:[I

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v3

    :cond_19
    const/4 p0, 0x4

    .line 214
    invoke-virtual {v3, p0, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p0

    .line 215
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_22

    return p0

    :catch_22
    move-exception p0

    .line 216
    invoke-static {p0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    return p1
.end method

.method private a()V
    .registers 17

    move-object/from16 v0, p0

    .line 3
    invoke-static/range {p0 .. p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 4
    iget-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->b:Landroid/preference/PreferenceManager;

    invoke-virtual {v2, v0}, Landroid/preference/PreferenceManager;->createPreferenceScreen(Landroid/content/Context;)Landroid/preference/PreferenceScreen;

    move-result-object v2

    iput-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    .line 5
    new-instance v2, Landroid/preference/PreferenceCategory;

    invoke-direct {v2, v0}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0e0091

    .line 6
    invoke-virtual {v2, v3}, Landroid/preference/PreferenceCategory;->setTitle(I)V

    .line 7
    iget-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    invoke-virtual {v3, v2}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 8
    new-instance v3, Landroid/preference/ListPreference;

    invoke-direct {v3, v0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    const-string v4, "FONT"

    .line 9
    invoke-virtual {v3, v4}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    const v5, 0x7f0e0094

    .line 10
    invoke-virtual {v3, v5}, Landroid/preference/ListPreference;->setTitle(I)V

    const/4 v5, 0x4

    new-array v6, v5, [Ljava/lang/String;

    .line 11
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0e0096

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v6, v8

    .line 12
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v9, 0x7f0e0095

    invoke-virtual {v7, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x1

    aput-object v7, v6, v9

    .line 13
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v10, 0x7f0e0098

    invoke-virtual {v7, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x2

    aput-object v7, v6, v10

    .line 14
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v11, 0x7f0e0097

    invoke-virtual {v7, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x3

    aput-object v7, v6, v11

    new-array v7, v5, [Ljava/lang/String;

    .line 15
    sget-object v12, Ljoa/zipper/editor/SettingsActivity$r;->b:Ljoa/zipper/editor/SettingsActivity$r;

    iget-object v12, v12, Ljoa/zipper/editor/SettingsActivity$r;->a:Ljava/lang/String;

    aput-object v12, v7, v8

    sget-object v12, Ljoa/zipper/editor/SettingsActivity$r;->c:Ljoa/zipper/editor/SettingsActivity$r;

    iget-object v12, v12, Ljoa/zipper/editor/SettingsActivity$r;->a:Ljava/lang/String;

    aput-object v12, v7, v9

    sget-object v12, Ljoa/zipper/editor/SettingsActivity$r;->d:Ljoa/zipper/editor/SettingsActivity$r;

    iget-object v12, v12, Ljoa/zipper/editor/SettingsActivity$r;->a:Ljava/lang/String;

    aput-object v12, v7, v10

    sget-object v12, Ljoa/zipper/editor/SettingsActivity$r;->e:Ljoa/zipper/editor/SettingsActivity$r;

    iget-object v12, v12, Ljoa/zipper/editor/SettingsActivity$r;->a:Ljava/lang/String;

    aput-object v12, v7, v11

    .line 16
    invoke-virtual {v3, v6}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 17
    invoke-virtual {v3, v7}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 18
    sget-object v12, Ljoa/zipper/editor/SettingsActivity$r;->b:Ljoa/zipper/editor/SettingsActivity$r;

    iget-object v12, v12, Ljoa/zipper/editor/SettingsActivity$r;->a:Ljava/lang/String;

    invoke-interface {v1, v4, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_95
    if-ge v1, v5, :cond_ae

    .line 19
    aget-object v4, v7, v1

    .line 20
    sget-object v12, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v12, v12, Ljoa/zipper/editor/SettingsActivity$s;->m:Ljava/lang/String;

    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_ab

    if-ge v1, v5, :cond_ae

    .line 21
    aget-object v1, v6, v1

    invoke-virtual {v3, v1}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_ae

    :cond_ab
    add-int/lit8 v1, v1, 0x1

    goto :goto_95

    .line 22
    :cond_ae
    :goto_ae
    invoke-virtual {v2, v3}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 23
    iput-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->c:Landroid/preference/ListPreference;

    .line 24
    new-instance v1, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

    invoke-direct {v1, v0}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;-><init>(Landroid/content/Context;)V

    const-string v3, "FONT_SIZE"

    .line 25
    invoke-virtual {v1, v3}, Landroid/preference/DialogPreference;->setKey(Ljava/lang/String;)V

    const v3, 0x7f0e0093

    .line 26
    invoke-virtual {v1, v3}, Landroid/preference/DialogPreference;->setTitle(I)V

    const/16 v3, 0x8

    .line 27
    invoke-virtual {v1, v3}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->c(I)V

    const/16 v3, 0x38

    .line 28
    invoke-virtual {v1, v3}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->b(I)V

    const/16 v3, 0x12

    .line 29
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/preference/DialogPreference;->setDefaultValue(Ljava/lang/Object;)V

    .line 30
    sget-object v3, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget v3, v3, Ljoa/zipper/editor/SettingsActivity$s;->f:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/preference/DialogPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 31
    invoke-virtual {v2, v1}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 32
    iput-object v1, v0, Ljoa/zipper/editor/SettingsActivity;->d:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

    .line 33
    new-instance v1, Landroid/preference/Preference;

    invoke-direct {v1, v0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0e0092

    .line 34
    invoke-virtual {v1, v3}, Landroid/preference/Preference;->setTitle(I)V

    .line 35
    new-instance v3, Ljoa/zipper/editor/SettingsActivity$h;

    invoke-direct {v3, v0}, Ljoa/zipper/editor/SettingsActivity$h;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    invoke-virtual {v1, v3}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 36
    invoke-virtual {v2, v1}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 37
    iput-object v1, v0, Ljoa/zipper/editor/SettingsActivity;->e:Landroid/preference/Preference;

    .line 38
    new-instance v1, Landroid/preference/PreferenceCategory;

    invoke-direct {v1, v0}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0e00bd

    .line 39
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->setTitle(I)V

    .line 40
    iget-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    invoke-virtual {v2, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 41
    new-instance v2, Landroid/preference/CheckBoxPreference;

    invoke-direct {v2, v0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    const-string v3, "WORD_WRAP"

    .line 42
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    const v3, 0x7f0e00bf

    .line 43
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 44
    sget-object v3, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v3, v3, Ljoa/zipper/editor/SettingsActivity$s;->l:Z

    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 45
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 46
    new-instance v2, Landroid/preference/CheckBoxPreference;

    invoke-direct {v2, v0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    const-string v3, "UNDERLINE"

    .line 47
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    const v3, 0x7f0e00ba

    .line 48
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 49
    sget-object v3, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v3, v3, Ljoa/zipper/editor/SettingsActivity$s;->r:Z

    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 50
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 51
    new-instance v2, Landroid/preference/CheckBoxPreference;

    invoke-direct {v2, v0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    const-string v3, "SHOW_LINENUMBERS"

    .line 52
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    const v3, 0x7f0e00b5

    .line 53
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    .line 54
    sget-object v3, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v3, v3, Ljoa/zipper/editor/SettingsActivity$s;->G:Z

    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 55
    new-instance v3, Ljoa/zipper/editor/SettingsActivity$i;

    invoke-direct {v3, v0}, Ljoa/zipper/editor/SettingsActivity$i;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 56
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 57
    new-instance v2, Landroid/preference/ListPreference;

    invoke-direct {v2, v0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0e00b8

    .line 58
    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setDialogTitle(I)V

    const-string v4, "THEME"

    .line 59
    invoke-virtual {v2, v4}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    .line 60
    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setTitle(I)V

    new-array v3, v11, [Ljava/lang/String;

    .line 61
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f0e0083

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    .line 62
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f0e0081

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v9

    .line 63
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f0e0082

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v10

    new-array v4, v11, [Ljava/lang/String;

    const-string v6, "default"

    aput-object v6, v4, v8

    const-string v6, "black"

    aput-object v6, v4, v9

    const-string v6, "custom"

    aput-object v6, v4, v10

    .line 64
    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 65
    invoke-virtual {v2, v4}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 66
    iget-object v6, v0, Ljoa/zipper/editor/SettingsActivity;->p:Landroid/preference/Preference$OnPreferenceChangeListener;

    invoke-virtual {v2, v6}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 67
    sget-object v6, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v6, v6, Ljoa/zipper/editor/SettingsActivity$s;->m:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 68
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    const/4 v6, 0x0

    :goto_1c4
    if-ge v6, v11, :cond_1dd

    .line 69
    aget-object v7, v4, v6

    .line 70
    sget-object v12, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v12, v12, Ljoa/zipper/editor/SettingsActivity$s;->m:Ljava/lang/String;

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1da

    if-ge v6, v11, :cond_1dd

    .line 71
    aget-object v3, v3, v6

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_1dd

    :cond_1da
    add-int/lit8 v6, v6, 0x1

    goto :goto_1c4

    .line 72
    :cond_1dd
    :goto_1dd
    iput-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->j:Landroid/preference/ListPreference;

    .line 73
    new-instance v2, Landroid/preference/Preference;

    invoke-direct {v2, v0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0e00b7

    .line 74
    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setTitle(I)V

    .line 75
    iget-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->q:Landroid/preference/Preference$OnPreferenceClickListener;

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 76
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 77
    iput-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->k:Landroid/preference/Preference;

    .line 78
    new-instance v2, Landroid/preference/Preference;

    invoke-direct {v2, v0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0e009c

    .line 79
    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setTitle(I)V

    .line 80
    iget-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->r:Landroid/preference/Preference$OnPreferenceClickListener;

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 81
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 82
    iput-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->l:Landroid/preference/Preference;

    .line 83
    new-instance v2, Landroid/preference/Preference;

    invoke-direct {v2, v0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0e00bb

    .line 84
    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setTitle(I)V

    .line 85
    iget-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->s:Landroid/preference/Preference$OnPreferenceClickListener;

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 86
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 87
    iput-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->m:Landroid/preference/Preference;

    .line 88
    new-instance v1, Landroid/preference/PreferenceCategory;

    invoke-direct {v1, v0}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0e0090

    .line 89
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->setTitle(I)V

    .line 90
    iget-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    invoke-virtual {v2, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 91
    new-instance v2, Landroid/preference/Preference;

    invoke-direct {v2, v0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0e0089

    .line 92
    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setTitle(I)V

    .line 93
    iget-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->t:Landroid/preference/Preference$OnPreferenceClickListener;

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 94
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 95
    sget-object v3, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v3, v3, Ljoa/zipper/editor/SettingsActivity$s;->j:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 96
    iput-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->i:Landroid/preference/Preference;

    .line 97
    new-instance v2, Landroid/preference/CheckBoxPreference;

    invoke-direct {v2, v0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    const-string v3, "REMEMBER_LAST_FILE"

    .line 98
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    const v3, 0x7f0e00a8

    .line 99
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    const v3, 0x7f0e00a9

    .line 100
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    .line 101
    sget-object v3, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v3, v3, Ljoa/zipper/editor/SettingsActivity$s;->k:Z

    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 102
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 103
    new-instance v2, Landroid/preference/CheckBoxPreference;

    invoke-direct {v2, v0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    const-string v3, "CRETAE_BACKUP"

    .line 104
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setKey(Ljava/lang/String;)V

    const v3, 0x7f0e0087

    .line 105
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setTitle(I)V

    const v3, 0x7f0e0120

    .line 106
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    .line 107
    sget-object v3, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v3, v3, Ljoa/zipper/editor/SettingsActivity$s;->s:Z

    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    .line 108
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 109
    invoke-static {}, Lj/b/a/d/h/a;->b()Ljava/lang/String;

    move-result-object v2

    .line 110
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_296

    const-string v2, ""

    .line 111
    :cond_296
    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 112
    new-instance v3, Landroid/preference/ListPreference;

    invoke-direct {v3, v0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    const-string v4, "CHARSET_OPEN"

    .line 113
    invoke-virtual {v3, v4}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    const v4, 0x7f0e0085

    .line 114
    invoke-virtual {v3, v4}, Landroid/preference/ListPreference;->setTitle(I)V

    .line 115
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f030002

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    .line 116
    array-length v6, v4

    new-array v6, v6, [Ljava/lang/CharSequence;

    const/4 v7, 0x0

    .line 117
    :goto_2b9
    array-length v12, v4

    const v13, -0x890140

    const-string v14, ")"

    const/high16 v15, 0x41200000    # 10.0f

    const-string v11, "("

    const/16 v10, 0x21

    if-ge v7, v12, :cond_318

    .line 118
    new-instance v12, Landroid/text/SpannableStringBuilder;

    aget-object v9, v4, v7

    invoke-direct {v12, v9}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 119
    aget-object v9, v4, v7

    invoke-virtual {v9, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_30f

    .line 120
    aget-object v11, v4, v7

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    .line 121
    new-instance v8, Landroid/text/style/AbsoluteSizeSpan;

    invoke-static {v0, v15}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result v15

    float-to-int v15, v15

    invoke-direct {v8, v15}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v12, v8, v9, v11, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 122
    invoke-static {v2}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_30f

    .line 123
    aget-object v8, v4, v7

    invoke-virtual {v8}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_30f

    .line 124
    aget-object v8, v4, v7

    invoke-virtual {v8, v14}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_30f

    if-le v8, v9, :cond_30f

    .line 125
    new-instance v11, Landroid/text/style/BackgroundColorSpan;

    invoke-direct {v11, v13}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v12, v11, v9, v8, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 126
    :cond_30f
    aput-object v12, v6, v7

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x2

    const/4 v11, 0x3

    goto :goto_2b9

    .line 127
    :cond_318
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f030003

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v7

    .line 128
    invoke-virtual {v3, v6}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 129
    invoke-virtual {v3, v7}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 130
    sget-object v6, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v6, v6, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    const/4 v6, 0x0

    .line 131
    :goto_331
    array-length v8, v7

    if-ge v6, v8, :cond_350

    .line 132
    aget-object v8, v7, v6

    .line 133
    sget-object v9, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v9, v9, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_34d

    .line 134
    array-length v7, v4

    if-ge v6, v7, :cond_350

    .line 135
    aget-object v4, v4, v6

    invoke-virtual {v3, v4}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_350

    :cond_34d
    add-int/lit8 v6, v6, 0x1

    goto :goto_331

    .line 136
    :cond_350
    :goto_350
    invoke-virtual {v1, v3}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 137
    iput-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->f:Landroid/preference/ListPreference;

    .line 138
    new-instance v3, Landroid/preference/ListPreference;

    invoke-direct {v3, v0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    const-string v4, "CHARSET_SAVE"

    .line 139
    invoke-virtual {v3, v4}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    const v4, 0x7f0e0086

    .line 140
    invoke-virtual {v3, v4}, Landroid/preference/ListPreference;->setTitle(I)V

    .line 141
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f030004

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    .line 142
    array-length v6, v4

    new-array v6, v6, [Ljava/lang/CharSequence;

    const/4 v7, 0x0

    .line 143
    :goto_374
    array-length v8, v4

    if-ge v7, v8, :cond_3cc

    .line 144
    new-instance v8, Landroid/text/SpannableStringBuilder;

    aget-object v9, v4, v7

    invoke-direct {v8, v9}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 145
    aget-object v9, v4, v7

    invoke-virtual {v9, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_3c6

    .line 146
    aget-object v12, v4, v7

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    .line 147
    new-instance v5, Landroid/text/style/AbsoluteSizeSpan;

    invoke-static {v0, v15}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result v13

    float-to-int v13, v13

    invoke-direct {v5, v13}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v8, v5, v9, v12, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 148
    invoke-static {v2}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3c3

    .line 149
    aget-object v5, v4, v7

    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3c3

    .line 150
    aget-object v5, v4, v7

    invoke-virtual {v5, v14}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_3c3

    if-le v5, v9, :cond_3c3

    .line 151
    new-instance v12, Landroid/text/style/BackgroundColorSpan;

    const v13, -0x890140

    invoke-direct {v12, v13}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v12, v9, v5, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_3c6

    :cond_3c3
    const v13, -0x890140

    .line 152
    :cond_3c6
    :goto_3c6
    aput-object v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    const/4 v5, 0x4

    goto :goto_374

    .line 153
    :cond_3cc
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f030005

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 154
    invoke-virtual {v3, v6}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 155
    invoke-virtual {v3, v2}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 156
    sget-object v5, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v5, v5, Ljoa/zipper/editor/SettingsActivity$s;->v:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    const/4 v5, 0x0

    .line 157
    :goto_3e5
    array-length v6, v2

    if-ge v5, v6, :cond_404

    .line 158
    aget-object v6, v2, v5

    .line 159
    sget-object v7, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v7, v7, Ljoa/zipper/editor/SettingsActivity$s;->v:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_401

    .line 160
    array-length v2, v4

    if-ge v5, v2, :cond_404

    .line 161
    aget-object v2, v4, v5

    invoke-virtual {v3, v2}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_404

    :cond_401
    add-int/lit8 v5, v5, 0x1

    goto :goto_3e5

    .line 162
    :cond_404
    :goto_404
    invoke-virtual {v1, v3}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 163
    iput-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->g:Landroid/preference/ListPreference;

    .line 164
    new-instance v2, Landroid/preference/ListPreference;

    invoke-direct {v2, v0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    const-string v3, "LINEBREAK_SAVE"

    .line 165
    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    const v3, 0x7f0e00a2

    .line 166
    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setTitle(I)V

    .line 167
    invoke-virtual/range {p0 .. p0}, Landroid/preference/PreferenceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f030009

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    new-array v5, v4, [Ljava/lang/String;

    const-string v4, "-1"

    const/4 v6, 0x0

    aput-object v4, v5, v6

    const-string v4, "0"

    const/4 v7, 0x1

    aput-object v4, v5, v7

    const-string v4, "1"

    const/4 v7, 0x2

    aput-object v4, v5, v7

    const-string v4, "2"

    const/4 v7, 0x3

    aput-object v4, v5, v7

    .line 168
    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 169
    invoke-virtual {v2, v5}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 170
    sget-object v4, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget v4, v4, Ljoa/zipper/editor/SettingsActivity$s;->w:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    const/4 v4, 0x4

    const/4 v8, 0x0

    :goto_44e
    if-ge v8, v4, :cond_46c

    .line 171
    aget-object v6, v5, v8

    .line 172
    sget-object v7, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget v7, v7, Ljoa/zipper/editor/SettingsActivity$s;->w:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_469

    .line 173
    array-length v4, v3

    if-ge v8, v4, :cond_46c

    .line 174
    aget-object v3, v3, v8

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_46c

    :cond_469
    add-int/lit8 v8, v8, 0x1

    goto :goto_44e

    .line 175
    :cond_46c
    :goto_46c
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 176
    iput-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->h:Landroid/preference/ListPreference;

    .line 177
    new-instance v1, Landroid/preference/PreferenceCategory;

    invoke-direct {v1, v0}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0e0099

    .line 178
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->setTitle(I)V

    .line 179
    iget-object v2, v0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    invoke-virtual {v2, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    .line 180
    new-instance v2, Landroid/preference/Preference;

    invoke-direct {v2, v0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0e009f

    .line 181
    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setTitle(I)V

    .line 182
    iget-object v3, v0, Ljoa/zipper/editor/SettingsActivity;->o:Landroid/preference/Preference$OnPreferenceClickListener;

    invoke-virtual {v2, v3}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 183
    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    .line 184
    iget-object v1, v0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceActivity;->setPreferenceScreen(Landroid/preference/PreferenceScreen;)V

    .line 185
    invoke-direct/range {p0 .. p0}, Ljoa/zipper/editor/SettingsActivity;->b()V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;IIII)V
    .registers 20

    move-object v9, p0

    .line 186
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 187
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v10, 0x0

    const v1, 0x7f0c0069

    invoke-virtual {v0, v1, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900cc

    .line 188
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    move/from16 v3, p4

    .line 189
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    const v1, 0x7f0900e0

    .line 190
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 191
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const v4, 0x7f0e00a5

    invoke-virtual {p0, v4, v3}, Landroid/preference/PreferenceActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900de

    .line 192
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/widget/EditText;

    .line 193
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v6, p2

    invoke-interface {v2, p2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f09003c

    .line 194
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/EditText;

    const-string v1, "m"

    move-object v8, p1

    .line 195
    invoke-interface {v2, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 196
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move/from16 v4, p3

    .line 197
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 198
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v11

    new-instance v12, Ljoa/zipper/editor/SettingsActivity$l;

    move-object v0, v12

    move-object v1, p0

    move/from16 v4, p5

    move/from16 v5, p6

    invoke-direct/range {v0 .. v8}, Ljoa/zipper/editor/SettingsActivity$l;-><init>(Ljoa/zipper/editor/SettingsActivity;Landroid/content/SharedPreferences;Landroid/widget/EditText;IILjava/lang/String;Landroid/widget/EditText;Ljava/lang/String;)V

    const v0, 0x7f0e00a6

    .line 199
    invoke-virtual {v11, v0, v12}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0e0084

    .line 200
    invoke-virtual {v0, v1, v10}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 201
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/SettingsActivity;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/SettingsActivity;->c()V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/SettingsActivity;Ljava/lang/String;Ljava/lang/String;IIII)V
    .registers 7

    .line 2
    invoke-direct/range {p0 .. p6}, Ljoa/zipper/editor/SettingsActivity;->a(Ljava/lang/String;Ljava/lang/String;IIII)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .registers 7

    .line 202
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "LastVersion"

    const/4 v2, 0x0

    .line 203
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 204
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 205
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v5, v4, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    if-eq v3, v4, :cond_1e

    const/4 v2, 0x1

    :cond_1e
    if-eqz v2, :cond_2d

    .line 206
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 207
    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 208
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 209
    invoke-static {p0}, Ljoa/zipper/editor/m;->b(Landroid/content/Context;)V
    :try_end_2d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_2d} :catch_2d

    :catch_2d
    :cond_2d
    return v2
.end method

.method public static b(Landroid/content/Context;)Ljoa/zipper/editor/SettingsActivity$p;
    .registers 4

    .line 1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 2
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$p;

    invoke-direct {v0}, Ljoa/zipper/editor/SettingsActivity$p;-><init>()V

    const/4 v1, 0x0

    const-string v2, "HIDETITLEBAR"

    .line 3
    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    const-string v2, "VIEWER_MODE"

    .line 4
    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Ljoa/zipper/editor/SettingsActivity$p;->a:Z

    return-object v0
.end method

.method private b()V
    .registers 8

    .line 5
    invoke-static {p0}, Ljoa/zipper/editor/SettingsActivity;->c(Landroid/content/Context;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    sput-object v0, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    .line 6
    invoke-static {p0}, Ljoa/zipper/editor/SettingsActivity;->b(Landroid/content/Context;)Ljoa/zipper/editor/SettingsActivity$p;

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->f:Landroid/preference/ListPreference;

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 8
    iget-object v1, p0, Ljoa/zipper/editor/SettingsActivity;->f:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 9
    :cond_16
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->g:Landroid/preference/ListPreference;

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 10
    iget-object v1, p0, Ljoa/zipper/editor/SettingsActivity;->g:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 11
    :cond_23
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->h:Landroid/preference/ListPreference;

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/SettingsActivity;->h:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 13
    :cond_30
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->c:Landroid/preference/ListPreference;

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_3d

    .line 14
    iget-object v1, p0, Ljoa/zipper/editor/SettingsActivity;->c:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 15
    :cond_3d
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->d:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

    invoke-virtual {v0}, Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;->a()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 16
    iget-object v1, p0, Ljoa/zipper/editor/SettingsActivity;->d:Ljoa/zipper/editor/control/preferences/CustomSeekBarPreference;

    invoke-virtual {v1, v0}, Landroid/preference/DialogPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 17
    :cond_4a
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->j:Landroid/preference/ListPreference;

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getEntry()Ljava/lang/CharSequence;

    move-result-object v0

    const v1, 0xffffff

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "#%06X"

    if-eqz v0, :cond_93

    .line 18
    sget-object v5, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v5, v5, Ljoa/zipper/editor/SettingsActivity$s;->m:Ljava/lang/String;

    const-string v6, "default"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6b

    .line 19
    iget-object v5, p0, Ljoa/zipper/editor/SettingsActivity;->j:Landroid/preference/ListPreference;

    invoke-virtual {v5, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_93

    .line 20
    :cond_6b
    sget-object v5, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v5, v5, Ljoa/zipper/editor/SettingsActivity$s;->m:Ljava/lang/String;

    const-string v6, "black"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7d

    .line 21
    iget-object v5, p0, Ljoa/zipper/editor/SettingsActivity;->j:Landroid/preference/ListPreference;

    invoke-virtual {v5, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_93

    :cond_7d
    new-array v0, v3, [Ljava/lang/Object;

    .line 22
    sget-object v5, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget v5, v5, Ljoa/zipper/editor/SettingsActivity$s;->n:I

    and-int/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v0, v2

    invoke-static {v4, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 23
    iget-object v5, p0, Ljoa/zipper/editor/SettingsActivity;->j:Landroid/preference/ListPreference;

    invoke-virtual {v5, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    :cond_93
    :goto_93
    new-array v0, v3, [Ljava/lang/Object;

    .line 24
    sget-object v5, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget v5, v5, Ljoa/zipper/editor/SettingsActivity$s;->o:I

    and-int/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v0, v2

    invoke-static {v4, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 25
    iget-object v5, p0, Ljoa/zipper/editor/SettingsActivity;->k:Landroid/preference/Preference;

    invoke-virtual {v5, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    new-array v0, v3, [Ljava/lang/Object;

    .line 26
    sget-object v5, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget v5, v5, Ljoa/zipper/editor/SettingsActivity$s;->p:I

    and-int/lit8 v5, v5, -0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v0, v2

    invoke-static {v4, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 27
    iget-object v5, p0, Ljoa/zipper/editor/SettingsActivity;->l:Landroid/preference/Preference;

    invoke-virtual {v5, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    new-array v0, v3, [Ljava/lang/Object;

    .line 28
    sget-object v3, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget v3, v3, Ljoa/zipper/editor/SettingsActivity$s;->q:I

    and-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    invoke-static {v4, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 29
    iget-object v1, p0, Ljoa/zipper/editor/SettingsActivity;->m:Landroid/preference/Preference;

    invoke-virtual {v1, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 30
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->e:Landroid/preference/Preference;

    sget-object v1, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static c(Landroid/content/Context;)Ljoa/zipper/editor/SettingsActivity$s;
    .registers 10

    const-string v0, "joa_text_editor_extra_appname"

    .line 1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 2
    new-instance v2, Ljoa/zipper/editor/SettingsActivity$s;

    invoke-direct {v2}, Ljoa/zipper/editor/SettingsActivity$s;-><init>()V

    const/4 v3, 0x0

    const-string v4, "RE"

    .line 3
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v2, Ljoa/zipper/editor/SettingsActivity$s;->a:Z

    const/4 v4, 0x1

    const-string v5, "IGNORE_CASE"

    .line 4
    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, v2, Ljoa/zipper/editor/SettingsActivity$s;->b:Z

    const-string v5, ""

    const-string v6, "DIRECT_INTENT_INTENT"

    .line 5
    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 6
    iput-object v7, v2, Ljoa/zipper/editor/SettingsActivity$s;->c:Landroid/content/Intent;

    .line 7
    iput-object v7, v2, Ljoa/zipper/editor/SettingsActivity$s;->d:Ljava/lang/String;

    .line 8
    :try_start_2a
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_45

    .line 9
    invoke-static {v6, v3}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v6

    iput-object v6, v2, Ljoa/zipper/editor/SettingsActivity$s;->c:Landroid/content/Intent;

    .line 10
    invoke-virtual {v6}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Ljoa/zipper/editor/SettingsActivity$s;->d:Ljava/lang/String;

    .line 11
    iget-object v6, v2, Ljoa/zipper/editor/SettingsActivity$s;->c:Landroid/content/Intent;

    invoke-virtual {v6, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
    :try_end_45
    .catch Ljava/net/URISyntaxException; {:try_start_2a .. :try_end_45} :catch_45

    :catch_45
    :cond_45
    const-string v6, "DIRECT_INTENT_INTENT2"

    .line 12
    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 13
    iput-object v7, v2, Ljoa/zipper/editor/SettingsActivity$s;->x:Landroid/content/Intent;

    .line 14
    :try_start_4d
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_67

    .line 15
    invoke-static {v6, v3}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v6

    iput-object v6, v2, Ljoa/zipper/editor/SettingsActivity$s;->x:Landroid/content/Intent;

    .line 16
    invoke-virtual {v6}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    iget-object v6, v2, Ljoa/zipper/editor/SettingsActivity$s;->x:Landroid/content/Intent;

    invoke-virtual {v6, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
    :try_end_65
    .catch Ljava/net/URISyntaxException; {:try_start_4d .. :try_end_65} :catch_66

    goto :goto_67

    :catch_66
    nop

    :cond_67
    :goto_67
    const/16 v0, 0x12

    .line 18
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v6, "FONT_SIZE"

    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->f:I

    .line 19
    sget-object v0, Ljoa/zipper/editor/SettingsActivity$r;->b:Ljoa/zipper/editor/SettingsActivity$r;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$r;->a:Ljava/lang/String;

    const-string v6, "FONT"

    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 20
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljoa/zipper/editor/SettingsActivity$r;->a(Ljava/lang/String;)Ljoa/zipper/editor/SettingsActivity$r;

    move-result-object v0

    if-nez v0, :cond_8f

    .line 21
    sget-object v0, Ljoa/zipper/editor/SettingsActivity$r;->b:Ljoa/zipper/editor/SettingsActivity$r;

    .line 22
    :cond_8f
    sget-object v6, Ljoa/zipper/editor/SettingsActivity$g;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v6, v0

    if-eq v0, v4, :cond_ae

    const/4 v6, 0x2

    if-eq v0, v6, :cond_a9

    const/4 v6, 0x3

    if-eq v0, v6, :cond_a4

    .line 23
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->e:Landroid/graphics/Typeface;

    goto :goto_b2

    .line 24
    :cond_a4
    sget-object v0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->e:Landroid/graphics/Typeface;

    goto :goto_b2

    .line 25
    :cond_a9
    sget-object v0, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->e:Landroid/graphics/Typeface;

    goto :goto_b2

    .line 26
    :cond_ae
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->e:Landroid/graphics/Typeface;

    :goto_b2
    const v0, 0x7f0e005c

    .line 27
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v6, "FONT_NAME"

    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->g:Ljava/lang/String;

    const-string v0, "FONT_PATH"

    .line 28
    invoke-interface {v1, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    const-string v0, "FONT_PREVIEW"

    .line 29
    invoke-interface {v1, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->i:Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/io/File;

    sget-object v6, Ljoa/zipper/editor/SettingsActivity;->u:Ljava/lang/String;

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 31
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_e1

    .line 32
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 33
    :cond_e1
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v6, "DEFAULT_FOLDER"

    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->j:Ljava/lang/String;

    const-string v0, "SHORTCUT_ALT_LEFT"

    .line 34
    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    const-string v0, "SHORTCUT_ALT_RIGHT"

    .line 35
    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    const-string v0, "SHORTCUT_CTRL"

    .line 36
    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    const-string v0, "SHORTCUT_CTRL_LTN"

    .line 37
    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    const-string v0, "REMEMBER_LAST_FILE"

    .line 38
    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->k:Z

    const-string v0, "WORD_WRAP"

    .line 39
    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->l:Z

    const-string v0, "THEME"

    const-string v6, "default"

    .line 40
    invoke-interface {v1, v0, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->m:Ljava/lang/String;

    const/high16 v0, -0x1000000

    const-string v6, "TEXT_COLOR"

    .line 41
    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->o:I

    const v0, -0x442201

    .line 42
    invoke-static {p0, v0}, Ljoa/zipper/editor/SettingsActivity;->a(Landroid/content/Context;I)I

    move-result v0

    const-string v6, "HIGHLIGHT_COLOR"

    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->p:I

    const/4 v0, -0x1

    const-string v6, "BACKGROUND"

    .line 43
    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->n:I

    const/high16 v0, -0x10000

    const-string v6, "UNDERLINE_COLOR"

    .line 44
    invoke-interface {v1, v6, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->q:I

    const-string v0, "UNDERLINE"

    .line 45
    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->r:Z

    const-string v0, "CRETAE_BACKUP"

    .line 46
    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->s:Z

    .line 47
    invoke-static {p0}, Ljoa/zipper/editor/m;->a(Landroid/content/Context;)Ljava/util/HashMap;

    move-result-object p0

    iput-object p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->t:Ljava/util/HashMap;

    const-string p0, "CHARSET_OPEN"

    .line 48
    invoke-interface {v1, p0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    const-string p0, "CHARSET_SAVE"

    .line 49
    invoke-interface {v1, p0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->v:Ljava/lang/String;

    const-string p0, "LINEBREAK_SAVE"

    const-string v0, "-1"

    .line 50
    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->w:I

    const-string p0, "USE_VOLUMEKEY"

    .line 51
    invoke-interface {v1, p0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->y:Z

    const-string p0, "WRAPWIDTH_P"

    .line 52
    invoke-interface {v1, p0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->z:I

    const-string p0, "WRAPWIDTH_L"

    .line 53
    invoke-interface {v1, p0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->A:I

    const-string p0, "m"

    const-string v0, "WRAPCHAR_P"

    .line 54
    invoke-interface {v1, v0, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->B:Ljava/lang/String;

    const-string v0, "WRAPCHAR_L"

    .line 55
    invoke-interface {v1, v0, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->C:Ljava/lang/String;

    const/4 v0, 0x4

    const-string v3, "TAB_WIDTH"

    .line 56
    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Ljoa/zipper/editor/SettingsActivity$s;->D:I

    const-string v0, "TAB_CHAR"

    .line 57
    invoke-interface {v1, v0, p0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->E:Ljava/lang/String;

    const-string p0, "TRACKBALL_BUTTON"

    const-string v0, "CENTERING"

    .line 58
    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->F:Ljava/lang/String;

    const-string p0, "SHOW_LINENUMBERS"

    .line 59
    invoke-interface {v1, p0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v2, Ljoa/zipper/editor/SettingsActivity$s;->G:Z

    .line 60
    sput-object v2, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    return-object v2
.end method

.method private c()V
    .registers 3

    .line 61
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->n:Ljoa/zipper/editor/SettingsActivity$q;

    if-eqz v0, :cond_7

    .line 62
    invoke-virtual {v0}, Ljoa/zipper/editor/SettingsActivity$q;->b()V

    .line 63
    :cond_7
    new-instance v0, Ljoa/zipper/editor/SettingsActivity$q;

    new-instance v1, Ljoa/zipper/editor/SettingsActivity$f;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/SettingsActivity$f;-><init>(Ljoa/zipper/editor/SettingsActivity;)V

    invoke-direct {v0, p0, p0, v1}, Ljoa/zipper/editor/SettingsActivity$q;-><init>(Ljoa/zipper/editor/SettingsActivity;Ljoa/zipper/editor/SettingsActivity;Lj/b/a/a/d/a;)V

    iput-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->n:Ljoa/zipper/editor/SettingsActivity$q;

    .line 64
    invoke-virtual {v0}, Ljoa/zipper/editor/SettingsActivity$q;->a()V

    return-void
.end method

.method static synthetic d()Ljoa/zipper/editor/SettingsActivity$s;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    return-object v0
.end method

.method public static e()Ljoa/zipper/editor/SettingsActivity$s;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    return-object v0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroid/preference/PreferenceActivity;->onActivityResult(IILandroid/content/Intent;)V

    const-string v0, "DIRECT_INTENT_INTENT2"

    const-string v1, "DIRECT_INTENT_INTENT"

    const/4 v2, -0x1

    if-ne p2, v2, :cond_61

    const/4 p2, 0x0

    packed-switch p1, :pswitch_data_a2

    :pswitch_e
    goto/16 :goto_a1

    .line 2
    :pswitch_10
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 3
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 4
    invoke-virtual {p3, p2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 5
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    invoke-direct {p0}, Ljoa/zipper/editor/SettingsActivity;->b()V

    goto/16 :goto_a1

    .line 7
    :pswitch_27
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 8
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 9
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "DIRPATH"

    .line 10
    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "DEFAULT_FOLDER"

    .line 11
    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 12
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 13
    sget-object p1, Ljoa/zipper/editor/SettingsActivity;->v:Ljoa/zipper/editor/SettingsActivity$s;

    iput-object p2, p1, Ljoa/zipper/editor/SettingsActivity$s;->j:Ljava/lang/String;

    .line 14
    iget-object p1, p0, Ljoa/zipper/editor/SettingsActivity;->i:Landroid/preference/Preference;

    invoke-virtual {p1, p2}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_a1

    .line 15
    :pswitch_4b
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 16
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 17
    invoke-virtual {p3, p2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 18
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 19
    invoke-direct {p0}, Ljoa/zipper/editor/SettingsActivity;->b()V

    goto :goto_a1

    :cond_61
    const/4 p3, 0x1

    if-ne p2, p3, :cond_65

    goto :goto_a1

    :cond_65
    if-nez p2, :cond_a1

    const-string p2, ""

    if-eq p1, p3, :cond_8b

    const/4 p3, 0x2

    if-eq p1, p3, :cond_8b

    packed-switch p1, :pswitch_data_b8

    goto :goto_a1

    .line 20
    :pswitch_72
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 21
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "DIRECT_INTENT2"

    const-string v1, "insert"

    .line 22
    invoke-interface {p1, p3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 23
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 24
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 25
    invoke-direct {p0}, Ljoa/zipper/editor/SettingsActivity;->b()V

    goto :goto_a1

    .line 26
    :cond_8b
    :pswitch_8b
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 27
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "DIRECT_INTENT"

    .line 28
    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 29
    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 30
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 31
    invoke-direct {p0}, Ljoa/zipper/editor/SettingsActivity;->b()V

    :cond_a1
    :goto_a1
    return-void

    :pswitch_data_a2
    .packed-switch 0x1
        :pswitch_4b
        :pswitch_4b
        :pswitch_e
        :pswitch_27
        :pswitch_4b
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
    .end packed-switch

    :pswitch_data_b8
    .packed-switch 0x5
        :pswitch_8b
        :pswitch_72
        :pswitch_72
        :pswitch_72
        :pswitch_72
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 2
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    iput-object p1, p0, Ljoa/zipper/editor/SettingsActivity;->b:Landroid/preference/PreferenceManager;

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/SettingsActivity;->a()V

    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onPause()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0}, Landroid/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method protected onResume()V
    .registers 2

    .line 1
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onResume()V

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/SettingsActivity;->a:Landroid/preference/PreferenceScreen;

    invoke-virtual {v0}, Landroid/preference/PreferenceScreen;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/SettingsActivity;->b()V

    return-void
.end method

.method public setContentView(I)V
    .registers 6

    .line 1
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0c0020

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const v1, 0x7f09004e

    .line 2
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 3
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 4
    invoke-virtual {p0}, Landroid/preference/PreferenceActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    return-void
.end method
