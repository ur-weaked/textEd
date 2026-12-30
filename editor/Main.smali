.class public Ljoa/zipper/editor/Main;
.super Ljoa/zipper/editor/PermissionBaseActivity;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/JotaDocumentWatcher;
.implements Ljoa/zipper/editor/text/EditText$ShortcutListener;
.implements Ljoa/zipper/editor/n$a;
.implements Landroid/view/View$OnClickListener;
.implements Ljoa/zipper/editor/j;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/Main$u1;,
        Ljoa/zipper/editor/Main$w1;,
        Ljoa/zipper/editor/Main$x1;,
        Ljoa/zipper/editor/Main$v1;
    }
.end annotation


# static fields
.field public static C0:Z = false


# instance fields
.field private A:Landroid/view/ViewGroup;

.field private A0:Ljoa/zipper/editor/Main$w1;

.field private B:Landroid/view/ViewGroup;

.field private B0:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private C:Landroid/view/ViewGroup;

.field private D:Landroid/view/ViewGroup;

.field private E:Landroid/view/ViewGroup;

.field private F:Landroid/view/ViewGroup;

.field private G:Landroid/view/ViewGroup;

.field private H:Landroid/view/ViewGroup;

.field private I:Landroid/view/ViewGroup;

.field private J:Landroid/view/ViewGroup;

.field private K:Landroid/view/MenuItem;

.field private L:Ljava/lang/String;

.field private M:Ljava/lang/String;

.field private N:F

.field private O:Ljoa/zipper/editor/n;

.field private P:Ljoa/zipper/editor/task/OpenInputStreamTask;

.field private Q:I

.field private R:Landroid/content/Intent;

.field private S:I

.field private T:Ljava/lang/Runnable;

.field private U:Ljoa/zipper/editor/q/d;

.field private V:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljoa/zipper/editor/l$b;",
            ">;"
        }
    .end annotation
.end field

.field private W:Z

.field private X:Ljoa/zipper/editor/SettingsActivity$s;

.field private Y:Ljoa/zipper/editor/SettingsActivity$p;

.field private Z:Z

.field private a:Ljoa/zipper/editor/text/EditText;

.field private a0:Z

.field private b:Landroid/widget/LinearLayout;

.field private b0:J

.field private c:Landroid/widget/EditText;

.field private c0:Ljava/lang/String;

.field private d:Landroid/widget/ImageButton;

.field private d0:Ljava/io/File;

.field private e:Landroid/widget/ImageButton;

.field private e0:Ljava/lang/CharSequence;

.field private f:Landroid/widget/CheckedTextView;

.field private f0:Ljava/lang/CharSequence;

.field private g:Landroid/widget/ImageButton;

.field private g0:Landroidx/appcompat/view/ActionMode;

.field private h:Landroid/widget/LinearLayout;

.field private h0:Landroid/view/Menu;

.field private i:Landroid/widget/EditText;

.field private i0:Landroid/view/LayoutInflater;

.field private j:Landroid/widget/Button;

.field private j0:Landroid/app/ProgressDialog;

.field private k:Landroid/widget/Button;

.field private k0:Ljava/lang/Runnable;

.field private l:Landroid/widget/ImageView;

.field private l0:Ljoa/zipper/editor/q/a;

.field private m:Landroidx/drawerlayout/widget/DrawerLayout;

.field private m0:Ljava/lang/Runnable;

.field private n:Landroid/widget/ListView;

.field private n0:Ljava/lang/Runnable;

.field private o:Landroid/view/ViewGroup;

.field private o0:Ljava/lang/Runnable;

.field private p:Landroid/widget/Button;

.field private p0:Ljoa/zipper/editor/Main$v1;

.field private q:Landroidx/appcompat/app/ActionBarDrawerToggle;

.field private q0:Ljoa/zipper/editor/Main$v1;

.field private r:Ljoa/zipper/editor/Main$u1;

.field private r0:Ljoa/zipper/editor/Main$v1;

.field private s:Landroid/widget/HorizontalScrollView;

.field private s0:Ljoa/zipper/editor/Main$v1;

.field private t:Landroid/view/ViewGroup;

.field private t0:Ljava/lang/Runnable;

.field private u:Landroid/view/ViewGroup;

.field private u0:Ljava/lang/Runnable;

.field private v:Landroid/view/ViewGroup;

.field private v0:Ljoa/zipper/editor/Main$x1;

.field private w:Landroid/view/ViewGroup;

.field private w0:Ljava/lang/Runnable;

.field private x:Landroid/view/ViewGroup;

.field private x0:Ljava/lang/Runnable;

.field private y:Landroid/view/ViewGroup;

.field private y0:Ljoa/zipper/editor/u/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljoa/zipper/editor/u/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private z:Landroid/view/ViewGroup;

.field private z0:Ljoa/zipper/editor/l$a;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/PermissionBaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Ljoa/zipper/editor/Main;->T:Ljava/lang/Runnable;

    .line 3
    new-instance v0, Ljoa/zipper/editor/q/d;

    invoke-direct {v0}, Ljoa/zipper/editor/q/d;-><init>()V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Ljoa/zipper/editor/Main;->Z:Z

    .line 5
    iput-boolean v0, p0, Ljoa/zipper/editor/Main;->a0:Z

    .line 6
    new-instance v0, Ljoa/zipper/editor/Main$z;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$z;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->m0:Ljava/lang/Runnable;

    .line 7
    new-instance v0, Ljoa/zipper/editor/Main$a0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$a0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->n0:Ljava/lang/Runnable;

    .line 8
    new-instance v0, Ljoa/zipper/editor/Main$b0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$b0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->o0:Ljava/lang/Runnable;

    .line 9
    new-instance v0, Ljoa/zipper/editor/Main$c0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$c0;-><init>(Ljoa/zipper/editor/Main;)V

    .line 10
    new-instance v0, Ljoa/zipper/editor/Main$d0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$d0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->p0:Ljoa/zipper/editor/Main$v1;

    .line 11
    new-instance v0, Ljoa/zipper/editor/Main$f0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$f0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->q0:Ljoa/zipper/editor/Main$v1;

    .line 12
    new-instance v0, Ljoa/zipper/editor/Main$g0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$g0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->r0:Ljoa/zipper/editor/Main$v1;

    .line 13
    new-instance v0, Ljoa/zipper/editor/Main$i0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$i0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->s0:Ljoa/zipper/editor/Main$v1;

    .line 14
    new-instance v0, Ljoa/zipper/editor/Main$j0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$j0;-><init>(Ljoa/zipper/editor/Main;)V

    .line 15
    new-instance v0, Ljoa/zipper/editor/Main$k0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$k0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->t0:Ljava/lang/Runnable;

    .line 16
    new-instance v0, Ljoa/zipper/editor/Main$l0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$l0;-><init>(Ljoa/zipper/editor/Main;)V

    .line 17
    new-instance v0, Ljoa/zipper/editor/Main$m0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$m0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->u0:Ljava/lang/Runnable;

    .line 18
    new-instance v0, Ljoa/zipper/editor/Main$n0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$n0;-><init>(Ljoa/zipper/editor/Main;)V

    .line 19
    new-instance v0, Ljoa/zipper/editor/Main$o0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$o0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->v0:Ljoa/zipper/editor/Main$x1;

    .line 20
    new-instance v0, Ljoa/zipper/editor/Main$p0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$p0;-><init>(Ljoa/zipper/editor/Main;)V

    .line 21
    new-instance v0, Ljoa/zipper/editor/Main$q0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$q0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->w0:Ljava/lang/Runnable;

    .line 22
    new-instance v0, Ljoa/zipper/editor/Main$r0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$r0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->x0:Ljava/lang/Runnable;

    .line 23
    new-instance v0, Ljoa/zipper/editor/Main$t0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$t0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->y0:Ljoa/zipper/editor/u/a;

    .line 24
    new-instance v0, Ljoa/zipper/editor/Main$u0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$u0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->z0:Ljoa/zipper/editor/l$a;

    .line 25
    new-instance v0, Ljoa/zipper/editor/Main$v0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$v0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->A0:Ljoa/zipper/editor/Main$w1;

    .line 26
    new-instance v0, Ljoa/zipper/editor/Main$w0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$w0;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->B0:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    return-void
.end method

.method static synthetic A(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->r0:Ljoa/zipper/editor/Main$v1;

    return-object p0
.end method

.method private A()V
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->isInTextSelectionMode()Z

    move-result v0

    if-nez v0, :cond_d

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->startTextSelectionMode()V

    .line 4
    :cond_d
    new-instance v0, Ljoa/zipper/editor/Main$q1;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$q1;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/Main;->g0:Landroidx/appcompat/view/ActionMode;

    return-void
.end method

.method static synthetic B(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->s0:Ljoa/zipper/editor/Main$v1;

    return-object p0
.end method

.method private B()V
    .registers 4

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->v:Ljava/lang/String;

    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v0, v0, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    .line 5
    :cond_e
    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->w:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_19

    .line 6
    iget-object v1, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget v1, v1, Ljoa/zipper/editor/q/d;->c:I

    .line 7
    :cond_19
    invoke-direct {p0, v0, v1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic C(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->t0:Ljava/lang/Runnable;

    return-object p0
.end method

.method private C()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->x()V

    return-void
.end method

.method static synthetic D(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->m0:Ljava/lang/Runnable;

    return-object p0
.end method

.method private D()V
    .registers 10

    .line 2
    :try_start_0
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v0, v0, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 4
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    const-string v2, "history"

    const/4 v3, 0x0

    .line 5
    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 6
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 7
    iget-object v4, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v4, v4, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    const-string v5, "%d,%d,%d"

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v6, v3

    const/4 v0, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v6, v0

    const/4 v0, 0x2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v6, v0

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 8
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4c} :catch_4d

    goto :goto_51

    :catch_4d
    move-exception v0

    .line 9
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_51
    :goto_51
    return-void
.end method

.method static synthetic E(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->u0:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic F(Ljoa/zipper/editor/Main;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Ljoa/zipper/editor/Main;->W:Z

    return p0
.end method

.method static synthetic G(Ljoa/zipper/editor/Main;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->v()V

    return-void
.end method

.method static synthetic H(Ljoa/zipper/editor/Main;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->M:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic I(Ljoa/zipper/editor/Main;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->L:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic J(Ljoa/zipper/editor/Main;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->n()V

    return-void
.end method

.method static synthetic K(Ljoa/zipper/editor/Main;)Landroid/view/MenuItem;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    return-object p0
.end method

.method static synthetic L(Ljoa/zipper/editor/Main;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->o()V

    return-void
.end method

.method static synthetic M(Ljoa/zipper/editor/Main;)Z
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->s()Z

    move-result p0

    return p0
.end method

.method static synthetic N(Ljoa/zipper/editor/Main;)Landroid/view/LayoutInflater;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->i0:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic O(Ljoa/zipper/editor/Main;)Landroid/widget/CheckedTextView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->f:Landroid/widget/CheckedTextView;

    return-object p0
.end method

.method static synthetic P(Ljoa/zipper/editor/Main;)Landroid/widget/LinearLayout;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->h:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic Q(Ljoa/zipper/editor/Main;)Landroid/widget/EditText;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->i:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic R(Ljoa/zipper/editor/Main;)Landroid/widget/Button;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->j:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;I)I
    .registers 2

    .line 5
    iput p1, p0, Ljoa/zipper/editor/Main;->Q:I

    return p1
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Landroid/content/Intent;)Landroid/content/Intent;
    .registers 2

    .line 12
    iput-object p1, p0, Ljoa/zipper/editor/Main;->R:Landroid/content/Intent;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->d:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Landroidx/appcompat/view/ActionMode;)Landroidx/appcompat/view/ActionMode;
    .registers 2

    .line 15
    iput-object p1, p0, Ljoa/zipper/editor/Main;->g0:Landroidx/appcompat/view/ActionMode;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Ljava/io/File;)Ljava/io/File;
    .registers 2

    .line 8
    iput-object p1, p0, Ljoa/zipper/editor/Main;->d0:Ljava/io/File;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 2

    .line 7
    iput-object p1, p0, Ljoa/zipper/editor/Main;->T:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 10
    iput-object p1, p0, Ljoa/zipper/editor/Main;->c0:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 2

    .line 4
    iput-object p1, p0, Ljoa/zipper/editor/Main;->V:Ljava/util/ArrayList;

    return-object p1
.end method

.method private a(Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;
    .registers 7

    const v0, 0x7f040161

    .line 235
    invoke-static {v0, p0}, Ljoa/zipper/editor/v/g;->a(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 236
    new-instance v1, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;-><init>(Landroid/content/Context;)V

    if-eqz v0, :cond_17

    .line 237
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x10

    if-lt v2, v3, :cond_17

    .line 238
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 239
    :cond_17
    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 240
    sget-object p2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 241
    new-instance p2, Ljoa/zipper/editor/Main$r;

    invoke-direct {p2, p0, p1}, Ljoa/zipper/editor/Main$r;-><init>(Ljoa/zipper/editor/Main;Landroid/view/MenuItem;)V

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 242
    new-instance p1, Ljoa/zipper/editor/Main$s;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/Main$s;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const/high16 p1, 0x40a00000    # 5.0f

    .line 243
    invoke-static {p0, p1}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    .line 244
    invoke-virtual {v1, p1, p1, p1, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    return-object v1
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Ljoa/zipper/editor/n;)Ljoa/zipper/editor/n;
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/Main;->O:Ljoa/zipper/editor/n;

    return-object p1
.end method

.method private a(Landroid/content/Intent;)V
    .registers 10

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 255
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    .line 256
    iget-object v2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v2}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v2

    .line 257
    iget-object v3, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v3}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v3

    const/4 v4, 0x1

    const v5, 0x7f0e012f

    const v6, 0x18c00

    if-eq v2, v3, :cond_39

    if-ge v3, v2, :cond_22

    goto :goto_25

    :cond_22
    move v7, v3

    move v3, v2

    move v2, v7

    :goto_25
    sub-int v0, v2, v3

    if-le v0, v6, :cond_31

    .line 258
    invoke-static {p0, v5, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 259
    :cond_31
    invoke-interface {v1, v3, v2}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 260
    :cond_39
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.action.SEND"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_66

    const-string v2, "android.intent.extra.TEXT"

    if-eqz v0, :cond_4d

    .line 261
    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_5a

    .line 262
    :cond_4d
    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v0

    if-gt v0, v6, :cond_5e

    .line 263
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 264
    :goto_5a
    :try_start_5a
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_5d
    .catch Landroid/content/ActivityNotFoundException; {:try_start_5a .. :try_end_5d} :catch_c0

    goto :goto_c0

    .line 265
    :cond_5e
    invoke-static {p0, v5, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 266
    :cond_66
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.SEARCH"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7e

    if-eqz v0, :cond_7d

    const-string v1, "query"

    .line 267
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 268
    :try_start_79
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_7c
    .catch Landroid/content/ActivityNotFoundException; {:try_start_79 .. :try_end_7c} :catch_c0

    goto :goto_c0

    :cond_7d
    return-void

    .line 269
    :cond_7e
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.adamrocker.android.simeji.ACTION_INTERCEPT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9c

    const-string v1, "replace_key"

    if-eqz v0, :cond_92

    .line 270
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_97

    :cond_92
    const-string v0, ""

    .line 271
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :goto_97
    const/4 v0, 0x2

    .line 272
    invoke-virtual {p0, p1, v0}, Landroidx/fragment/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_c0

    .line 273
    :cond_9c
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 274
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v0, v0, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    if-nez v0, :cond_b6

    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EditText;->isChanged()Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 275
    :cond_b6
    iget-object v0, p0, Ljoa/zipper/editor/Main;->v0:Ljoa/zipper/editor/Main$x1;

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/Main$x1;->a(Landroid/content/Intent;)V

    .line 276
    iget-object p1, p0, Ljoa/zipper/editor/Main;->v0:Ljoa/zipper/editor/Main$x1;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z

    :catch_c0
    :cond_c0
    :goto_c0
    return-void
.end method

.method private a(Landroid/content/Intent;Z)V
    .registers 11

    const-string v0, ""

    .line 35
    iput-object v0, p0, Ljoa/zipper/editor/Main;->L:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Ljoa/zipper/editor/Main;->M:Ljava/lang/String;

    .line 37
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/EditText;->isChanged()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 38
    new-instance v0, Ljoa/zipper/editor/Main$d;

    invoke-direct {v0, p0, p1, p2}, Ljoa/zipper/editor/Main$d;-><init>(Ljoa/zipper/editor/Main;Landroid/content/Intent;Z)V

    invoke-direct {p0, v0}, Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z

    return-void

    :cond_17
    const-string v1, "content"

    const-string v2, "file"

    const/4 v3, 0x0

    if-eqz p1, :cond_97

    .line 39
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    const-string v5, "android.intent.action.VIEW"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_97

    const/4 p2, -0x1

    .line 40
    iput p2, p0, Ljoa/zipper/editor/Main;->Q:I

    .line 41
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_37

    .line 42
    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 43
    :cond_37
    iget-object v4, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v4, v4, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    const-string v5, "charset"

    .line 44
    invoke-virtual {p1, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_50

    .line 45
    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 46
    invoke-static {p1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_50

    .line 47
    iput-object p1, p0, Ljoa/zipper/editor/Main;->M:Ljava/lang/String;

    move-object v4, p1

    .line 48
    :cond_50
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6f

    .line 49
    invoke-virtual {p2}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string p1, "line"

    .line 50
    invoke-virtual {p2, p1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_85

    .line 51
    :try_start_66
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ljoa/zipper/editor/Main;->Q:I
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_6c} :catch_6d

    goto :goto_85

    :catch_6d
    nop

    goto :goto_85

    .line 52
    :cond_6f
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_85

    .line 53
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    invoke-direct {p0, p2, v4, p1}, Ljoa/zipper/editor/Main;->a(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/StringBuilder;)Z

    move-result p2

    if-eqz p2, :cond_81

    return-void

    .line 55
    :cond_81
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 56
    :cond_85
    :goto_85
    invoke-static {v3}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_162

    .line 57
    iput-object v3, p0, Ljoa/zipper/editor/Main;->L:Ljava/lang/String;

    .line 58
    new-instance p1, Ljoa/zipper/editor/Main$e;

    invoke-direct {p1, p0, v3}, Ljoa/zipper/editor/Main$e;-><init>(Ljoa/zipper/editor/Main;Ljava/lang/String;)V

    invoke-direct {p0, v4, v3, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V

    goto/16 :goto_162

    :cond_97
    if-eqz p1, :cond_140

    .line 59
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v4, "android.intent.action.SEND"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_140

    .line 60
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v4, "android.intent.extra.TEXT"

    .line 61
    invoke-virtual {p1, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e2

    .line 62
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_162

    if-eqz p2, :cond_db

    .line 63
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_162

    .line 64
    iget-object p2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p2}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    .line 65
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 66
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-ge v1, v0, :cond_d6

    move v7, v1

    move v1, v0

    move v0, v7

    .line 67
    :cond_d6
    invoke-interface {p2, v0, v1, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    goto/16 :goto_162

    .line 68
    :cond_db
    iget-object p2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p2, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_162

    :cond_e2
    const-string p2, "android.intent.extra.STREAM"

    .line 69
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_162

    .line 70
    invoke-virtual {v0, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_162

    .line 71
    instance-of p2, p1, Landroid/net/Uri;

    if-eqz p2, :cond_162

    .line 72
    check-cast p1, Landroid/net/Uri;

    .line 73
    iget-object p2, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object p2, p2, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    .line 74
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 75
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11b

    .line 76
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 77
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 78
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_131

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_131

    move-object v3, p1

    goto :goto_131

    .line 79
    :cond_11b
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_131

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 81
    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/Main;->a(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/StringBuilder;)Z

    move-result p1

    if-eqz p1, :cond_12d

    return-void

    .line 82
    :cond_12d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 83
    :cond_131
    :goto_131
    invoke-static {v3}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_162

    .line 84
    new-instance p1, Ljoa/zipper/editor/Main$f;

    invoke-direct {p1, p0, v3}, Ljoa/zipper/editor/Main$f;-><init>(Ljoa/zipper/editor/Main;Ljava/lang/String;)V

    invoke-direct {p0, p2, v3, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V

    goto :goto_162

    .line 85
    :cond_140
    iget-object p1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean p1, p1, Ljoa/zipper/editor/SettingsActivity$s;->k:Z

    if-eqz p1, :cond_162

    .line 86
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->i()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_162

    .line 87
    array-length p2, p1

    if-lez p2, :cond_162

    .line 88
    iget-object p2, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object p2, p2, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljoa/zipper/editor/Main$g;

    invoke-direct {v1, p0, p1}, Ljoa/zipper/editor/Main$g;-><init>(Ljoa/zipper/editor/Main;[Ljava/io/File;)V

    invoke-direct {p0, p2, v0, v1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V

    :cond_162
    :goto_162
    return-void
.end method

.method private a(Landroid/net/Uri;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Ljoa/zipper/editor/u/a<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 205
    iget-object v0, p0, Ljoa/zipper/editor/Main;->P:Ljoa/zipper/editor/task/OpenInputStreamTask;

    if-eqz v0, :cond_7

    .line 206
    invoke-virtual {v0}, Ljoa/zipper/editor/task/OpenInputStreamTask;->a()V

    .line 207
    :cond_7
    new-instance v0, Ljoa/zipper/editor/task/OpenInputStreamTask;

    invoke-direct {v0, p0, p1, p2, p3}, Ljoa/zipper/editor/task/OpenInputStreamTask;-><init>(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->P:Ljoa/zipper/editor/task/OpenInputStreamTask;

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Void;

    const/4 p2, 0x0

    const/4 p3, 0x0

    aput-object p3, p1, p2

    .line 208
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/task/CommonTask;->a([Ljava/lang/Object;)V

    return-void
.end method

.method private a(Landroid/os/Bundle;)V
    .registers 5

    .line 16
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "LAUNCHED_TUTORIAL"

    .line 17
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_19

    .line 18
    new-instance p1, Landroid/content/Intent;

    const-class v0, Ljoa/zipper/editor/tutorial/TutorialAct;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x6

    .line 19
    invoke-virtual {p0, p1, v0}, Landroidx/fragment/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_56

    :cond_19
    if-nez p1, :cond_23

    .line 20
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Ljoa/zipper/editor/Main;->a(Landroid/content/Intent;Z)V

    goto :goto_56

    .line 21
    :cond_23
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const-string v2, "filename"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const-string v2, "charset"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    .line 23
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const-string v2, "linebreak"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Ljoa/zipper/editor/q/d;->c:I

    .line 24
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const-string v2, "changed"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, v0, Ljoa/zipper/editor/q/d;->d:Z

    .line 25
    iget-object p1, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iput-boolean v1, p1, Ljoa/zipper/editor/q/d;->e:Z

    .line 26
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-boolean p1, p1, Ljoa/zipper/editor/q/d;->d:Z

    invoke-virtual {v0, p1}, Ljoa/zipper/editor/text/EditText;->setChanged(Z)V

    .line 27
    :goto_56
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0xb

    if-lt p1, v0, :cond_64

    .line 28
    iget-object p1, p0, Ljoa/zipper/editor/Main;->l:Landroid/widget/ImageView;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_6b

    .line 29
    :cond_64
    iget-object p1, p0, Ljoa/zipper/editor/Main;->l:Landroid/widget/ImageView;

    const/16 v0, 0x7f

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(I)V

    .line 30
    :goto_6b
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object p1

    const-string v0, "READ_ONLY_MODE"

    invoke-virtual {p1, v0, v1}, Lj/b/a/c/a;->a(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_8e

    .line 31
    iget-object p1, p0, Ljoa/zipper/editor/Main;->l:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 32
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/EditText;->setReadOnly()V

    .line 33
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    new-instance v0, Ljoa/zipper/editor/Main$c;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$c;-><init>(Ljoa/zipper/editor/Main;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_95

    .line 34
    :cond_8e
    iget-object p1, p0, Ljoa/zipper/editor/Main;->l:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_95
    return-void
.end method

.method private a(Landroid/view/MenuItem;Landroid/view/Menu;)V
    .registers 7

    .line 245
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 246
    new-instance v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 247
    invoke-static {p0, v2}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result v3

    float-to-int v3, v3

    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 248
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f0800fb

    .line 249
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 250
    new-instance v1, Ljoa/zipper/editor/Main$t;

    invoke-direct {v1, p0, p2, p1}, Ljoa/zipper/editor/Main$t;-><init>(Ljoa/zipper/editor/Main;Landroid/view/Menu;Landroid/view/MenuItem;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    invoke-static {p0, v2}, Ljoa/zipper/editor/v/f;->a(Landroid/content/Context;F)F

    move-result p2

    float-to-int p2, p2

    .line 252
    invoke-virtual {v0, p2, p2, p2, p2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 253
    invoke-static {v0, p0}, Ljoa/zipper/editor/v/g;->a(Landroid/view/View;Landroid/content/Context;)V

    .line 254
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setActionView(Landroid/view/View;)Landroid/view/MenuItem;

    return-void
.end method

.method private a(Ljava/lang/String;I)V
    .registers 9

    .line 219
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iput-object p1, v0, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    .line 220
    iput p2, v0, Ljoa/zipper/editor/q/d;->c:I

    .line 221
    iget-object v1, v0, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    if-eqz v1, :cond_55

    .line 222
    iget-boolean v0, v0, Ljoa/zipper/editor/q/d;->e:Z

    if-nez v0, :cond_17

    .line 223
    new-instance v0, Ljoa/zipper/editor/Main$p;

    invoke-direct {v0, p0, v1}, Ljoa/zipper/editor/Main$p;-><init>(Ljoa/zipper/editor/Main;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, v0}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;ILjoa/zipper/editor/u/a;)V

    goto :goto_58

    .line 224
    :cond_17
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const/4 v2, 0x2

    if-nez p2, :cond_23

    const-string p2, "\r"

    goto :goto_2a

    :cond_23
    if-ne p2, v2, :cond_28

    const-string p2, "\r\n"

    goto :goto_2a

    :cond_28
    const-string p2, "\n"

    .line 225
    :goto_2a
    new-instance v3, Ljoa/zipper/editor/o;

    const/4 v4, 0x0

    new-instance v5, Ljoa/zipper/editor/Main$q;

    invoke-direct {v5, p0}, Ljoa/zipper/editor/Main$q;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-direct {v3, p0, v4, v5}, Ljoa/zipper/editor/o;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/CharSequence;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object p1, v4, v1

    aput-object p2, v4, v2

    const/4 p1, 0x3

    aput-object v0, v4, p1

    const/4 p1, 0x4

    .line 226
    iget-object p2, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean p2, p2, Ljoa/zipper/editor/SettingsActivity$s;->s:Z

    if-eqz p2, :cond_4d

    const-string p2, "true"

    goto :goto_4f

    :cond_4d
    const-string p2, "false"

    :goto_4f
    aput-object p2, v4, p1

    invoke-virtual {v3, v4}, Ljoa/zipper/editor/o;->c([Ljava/lang/CharSequence;)V

    goto :goto_58

    .line 227
    :cond_55
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->C()V

    :goto_58
    return-void
.end method

.method private a(Ljava/lang/String;ILjoa/zipper/editor/u/a;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljoa/zipper/editor/u/a<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const v0, 0x7f0e00fe

    .line 283
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 284
    iget-object v1, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v1, v1, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    const v1, 0x7f0e0112

    .line 285
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 286
    new-instance v2, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;-><init>(Landroid/content/Context;)V

    .line 287
    invoke-virtual {v2, v1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->c(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    .line 288
    invoke-virtual {v2, p1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    .line 289
    invoke-virtual {v2, p2}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a(I)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    .line 290
    invoke-virtual {v2, v0}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    const/4 p1, 0x0

    .line 291
    invoke-virtual {v2, p1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a(Z)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    new-instance p1, Ljoa/zipper/editor/Main$c1;

    invoke-direct {p1, p0, p3}, Ljoa/zipper/editor/Main$c1;-><init>(Ljoa/zipper/editor/Main;Ljoa/zipper/editor/u/a;)V

    const p2, 0x104000a

    .line 292
    invoke-virtual {v2, p2, p1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->b(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    new-instance p1, Ljoa/zipper/editor/Main$a1;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/Main$a1;-><init>(Ljoa/zipper/editor/Main;)V

    const/high16 p2, 0x1040000

    .line 293
    invoke-virtual {v2, p2, p1}, Ljoa/zipper/editor/control/SkinSaveConfirmDialog;->a(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSaveConfirmDialog;

    .line 294
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 277
    iget-object v0, p0, Ljoa/zipper/editor/Main;->V:Ljava/util/ArrayList;

    if-eqz v0, :cond_1d

    .line 278
    :try_start_4
    iget-object p1, p0, Ljoa/zipper/editor/Main;->y0:Ljoa/zipper/editor/u/a;

    invoke-interface {p1, p2}, Ljoa/zipper/editor/u/a;->a(Ljava/lang/Object;)V
    :try_end_9
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_9} :catch_a

    goto :goto_1c

    :catch_a
    move-exception p1

    .line 279
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    const p1, 0x7f0e0107

    const/4 p2, 0x0

    .line 280
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 281
    invoke-static {}, Lj/b/a/d/g;->a()V

    :goto_1c
    return-void

    .line 282
    :cond_1d
    new-instance v0, Ljoa/zipper/editor/l;

    iget-object p2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p2}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    iget-object p2, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v4, p2, Ljoa/zipper/editor/SettingsActivity$s;->a:Z

    iget-boolean v5, p2, Ljoa/zipper/editor/SettingsActivity$s;->b:Z

    iget-object v6, p0, Ljoa/zipper/editor/Main;->A0:Ljoa/zipper/editor/Main$w1;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/l;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;ZZLjoa/zipper/editor/l$a;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljoa/zipper/editor/u/a<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 295
    :try_start_0
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    invoke-virtual {v0}, Ljoa/zipper/editor/AbcTextEditor;->b()Ljoa/zipper/editor/r/c;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljoa/zipper/editor/r/c;->a(Ljava/lang/String;)Ljoa/zipper/editor/r/d;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 296
    invoke-virtual {v0}, Ljoa/zipper/editor/r/d;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 297
    invoke-virtual {v0}, Ljoa/zipper/editor/r/d;->a()Ljava/lang/String;

    move-result-object p1
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1b

    goto :goto_1f

    :catch_1b
    move-exception v0

    .line 298
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 299
    :cond_1f
    :goto_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\"\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const p2, 0x7f0e00fc

    invoke-virtual {p0, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const v0, 0x7f0e006c

    .line 300
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 301
    new-instance v1, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;-><init>(Landroid/content/Context;)V

    .line 302
    invoke-virtual {v1, v0}, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;->c(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    .line 303
    invoke-virtual {v1, p1}, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    .line 304
    invoke-virtual {v1, p2}, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;->b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    const/4 p1, 0x0

    .line 305
    invoke-virtual {v1, p1}, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;->a(Z)Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    const p1, 0x104000a

    new-instance p2, Ljoa/zipper/editor/Main$e1;

    invoke-direct {p2, p0, p3}, Ljoa/zipper/editor/Main$e1;-><init>(Ljoa/zipper/editor/Main;Ljoa/zipper/editor/u/a;)V

    .line 306
    invoke-virtual {v1, p1, p2}, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;->b(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    const/high16 p1, 0x1040000

    new-instance p2, Ljoa/zipper/editor/Main$d1;

    invoke-direct {p2, p0}, Ljoa/zipper/editor/Main$d1;-><init>(Ljoa/zipper/editor/Main;)V

    .line 307
    invoke-virtual {v1, p1, p2}, Ljoa/zipper/editor/control/SkinOpenConfirmDialog;->a(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinOpenConfirmDialog;

    .line 308
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Landroid/content/Intent;Z)V
    .registers 3

    .line 2
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/Main;->a(Landroid/content/Intent;Z)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Ljava/lang/String;I)V
    .registers 3

    .line 11
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 13
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/Main;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V
    .registers 4

    .line 6
    invoke-direct {p0, p1, p2, p3}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V

    return-void
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;ZZ)V
    .registers 3

    .line 14
    invoke-direct {p0, p1, p2}, Ljoa/zipper/editor/Main;->a(ZZ)V

    return-void
.end method

.method private a(Z)V
    .registers 14

    const-string v0, "ToolbarChangeLocActivity"

    const/4 v1, 0x0

    .line 111
    :try_start_3
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 112
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 113
    iget v2, v2, Landroid/util/DisplayMetrics;->scaledDensity:F

    iput v2, p0, Ljoa/zipper/editor/Main;->N:F

    .line 114
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 115
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "extra_toolbar_order_json"

    const-string v5, ""

    .line 116
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 117
    invoke-static {v3}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v4
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_30} :catch_23d

    const-string v5, "#"

    if-eqz v4, :cond_8b

    .line 118
    :try_start_34
    invoke-static {}, Ljoa/zipper/editor/v/d;->b()Ljoa/zipper/editor/v/d;

    move-result-object v4

    invoke-virtual {v4}, Ljoa/zipper/editor/v/d;->a()Lb/a/c/f;

    move-result-object v4

    const-class v6, Ljoa/zipper/editor/q/c;

    invoke-virtual {v4, v3, v6}, Lb/a/c/f;->a(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljoa/zipper/editor/q/c;

    if-eqz v4, :cond_8b

    .line 119
    iget-object v6, v4, Ljoa/zipper/editor/q/c;->a:Ljava/util/Vector;

    if-eqz v6, :cond_8b

    iget-object v6, v4, Ljoa/zipper/editor/q/c;->a:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v6

    if-lez v6, :cond_8b

    .line 120
    iget-object v3, v4, Ljoa/zipper/editor/q/c;->a:Ljava/util/Vector;

    new-instance v6, Ljoa/zipper/editor/q/b;

    invoke-direct {v6}, Ljoa/zipper/editor/q/b;-><init>()V

    invoke-static {v3, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 121
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 122
    iget-object v4, v4, Ljoa/zipper/editor/q/c;->a:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_67
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_87

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljoa/zipper/editor/q/b;

    .line 123
    iget-object v7, v6, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    invoke-virtual {v2, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_81

    .line 125
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    :cond_81
    iget-object v6, v6, Ljoa/zipper/editor/q/b;->b:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_67

    .line 127
    :cond_87
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_8b
    if-eqz p1, :cond_95

    .line 128
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_95

    const-string v3, "select#select_all#unselect#undo#redo#save#saveas#copy#cut#paste#close#open#tab#enter#search"

    .line 129
    :cond_95
    invoke-static {v3}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_254

    .line 130
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "#hide"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 131
    iget-object v3, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 132
    new-instance v3, Ljava/util/StringTokenizer;

    invoke-direct {v3, p1, v5}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 133
    :goto_b7
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v4

    if-eqz v4, :cond_232

    .line 134
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v4

    .line 135
    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljoa/zipper/editor/q/b;

    if-eqz v5, :cond_cf

    .line 136
    iget-boolean v5, v5, Ljoa/zipper/editor/q/b;->c:Z

    if-nez v5, :cond_cf

    goto/16 :goto_22e

    :cond_cf
    if-lez p1, :cond_10b

    const/high16 v5, 0x3f800000    # 1.0f

    .line 137
    invoke-static {p0, v5}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result v5

    float-to-int v5, v5

    const/high16 v6, 0x41a00000    # 20.0f

    .line 138
    invoke-static {p0, v6}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result v6

    float-to-int v6, v6

    const/high16 v7, 0x40400000    # 3.0f

    .line 139
    invoke-static {p0, v7}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result v8

    float-to-int v8, v8

    .line 140
    invoke-static {p0, v7}, Lj/b/a/d/g;->a(Landroid/content/Context;F)F

    move-result v7

    float-to-int v7, v7

    .line 141
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 142
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f06009a

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getColor(I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/view/View;->setBackgroundColor(I)V

    .line 143
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 144
    invoke-virtual {v10, v8, v1, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 145
    iget-object v5, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    invoke-virtual {v5, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_10b
    if-nez p1, :cond_10f

    const/4 v5, 0x5

    goto :goto_110

    :cond_10f
    const/4 v5, 0x0

    .line 146
    :goto_110
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42480000    # 50.0f

    iget v8, p0, Ljoa/zipper/editor/Main;->N:F

    mul-float v8, v8, v7

    float-to-int v7, v8

    const/4 v8, -0x1

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float v5, v5

    .line 147
    iget v7, p0, Ljoa/zipper/editor/Main;->N:F

    mul-float v5, v5, v7

    float-to-int v5, v5

    invoke-virtual {v6, v5, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const-string v5, "select"

    .line 148
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_137

    .line 149
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->B:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_137
    const-string v5, "select_all"

    .line 150
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_148

    .line 151
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->C:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_148
    const-string v5, "unselect"

    .line 152
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_159

    .line 153
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->D:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_159
    const-string v5, "undo"

    .line 154
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16a

    .line 155
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->z:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_16a
    const-string v5, "redo"

    .line 156
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17b

    .line 157
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->A:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_17b
    const-string v5, "save"

    .line 158
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18c

    .line 159
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->u:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_18c
    const-string v5, "saveas"

    .line 160
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19d

    .line 161
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->v:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_19d
    const-string v5, "copy"

    .line 162
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1ae

    .line 163
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->w:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_1ae
    const-string v5, "cut"

    .line 164
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1bf

    .line 165
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->x:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_22e

    :cond_1bf
    const-string v5, "paste"

    .line 166
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1cf

    .line 167
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->y:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_22e

    :cond_1cf
    const-string v5, "close"

    .line 168
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1df

    .line 169
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->E:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_22e

    :cond_1df
    const-string v5, "open"

    .line 170
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1ef

    .line 171
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->F:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_22e

    :cond_1ef
    const-string v5, "tab"

    .line 172
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1ff

    .line 173
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->G:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_22e

    :cond_1ff
    const-string v5, "enter"

    .line 174
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_20f

    .line 175
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->H:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_22e

    :cond_20f
    const-string v5, "search"

    .line 176
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_21f

    .line 177
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->I:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_22e

    :cond_21f
    const-string v5, "hide"

    .line 178
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22e

    .line 179
    iget-object v4, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    iget-object v5, p0, Ljoa/zipper/editor/Main;->J:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_22e
    :goto_22e
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_b7

    .line 180
    :cond_232
    iget-object p1, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->invalidate()V

    .line 181
    iget-object p1, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->requestLayout()V
    :try_end_23c
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_23c} :catch_23d

    goto :goto_254

    :catch_23d
    move-exception p1

    .line 182
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 183
    :try_start_241
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 184
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 185
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 186
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_24f
    .catch Ljava/lang/Exception; {:try_start_241 .. :try_end_24f} :catch_250

    goto :goto_254

    :catch_250
    move-exception p1

    .line 187
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_254
    :goto_254
    return-void
.end method

.method private a(ZZ)V
    .registers 5

    .line 349
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 350
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-ltz v0, :cond_3d

    if-ltz v1, :cond_3d

    if-eqz p1, :cond_2a

    if-eqz p2, :cond_20

    add-int/lit8 p1, v1, -0x1

    if-ge v0, p1, :cond_3d

    .line 351
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0, v1}, Ljoa/zipper/editor/text/EditText;->setSelection(II)V

    goto :goto_3d

    :cond_20
    if-lez v0, :cond_3d

    .line 352
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0, v1}, Ljoa/zipper/editor/text/EditText;->setSelection(II)V

    goto :goto_3d

    :cond_2a
    if-eqz p2, :cond_34

    .line 353
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljoa/zipper/editor/text/EditText;->setSelection(II)V

    goto :goto_3d

    :cond_34
    add-int/lit8 v1, v1, -0x1

    if-le v1, v0, :cond_3d

    .line 354
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1, v0, v1}, Ljoa/zipper/editor/text/EditText;->setSelection(II)V

    :cond_3d
    :goto_3d
    return-void
.end method

.method private a(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/StringBuilder;)Z
    .registers 8

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 90
    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/Main;->a(Landroid/net/Uri;Ljava/lang/StringBuilder;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_d

    return v2

    :cond_d
    const-string v1, ""

    .line 91
    :try_start_f
    invoke-static {p0, p1}, Ljoa/zipper/editor/v/b;->a(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_16
    .catchall {:try_start_f .. :try_end_13} :catchall_14

    goto :goto_1a

    :catchall_14
    move-exception p1

    goto :goto_35

    :catch_16
    move-exception v3

    .line 92
    :try_start_17
    invoke-static {v3}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 93
    :goto_1a
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_30

    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljoa/zipper/editor/Main$h;

    invoke-direct {v3, p0, p2}, Ljoa/zipper/editor/Main$h;-><init>(Ljoa/zipper/editor/Main;Ljava/lang/String;)V

    invoke-direct {p0, p1, v0, v3}, Ljoa/zipper/editor/Main;->a(Landroid/net/Uri;Ljava/lang/String;Ljoa/zipper/editor/u/a;)V
    :try_end_2c
    .catchall {:try_start_17 .. :try_end_2c} :catchall_14

    .line 95
    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v2

    :cond_30
    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    return p1

    :goto_35
    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    throw p1
.end method

.method private a(Landroid/net/Uri;Ljava/lang/StringBuilder;)Z
    .registers 8

    const/4 v0, 0x0

    .line 97
    :try_start_1
    invoke-static {p0, p1, v0, v0}, Ljoa/zipper/editor/v/b;->b(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const-string v0, "_size"

    .line 98
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 99
    instance-of v1, v0, Ljava/lang/Long;

    if-eqz v1, :cond_18

    .line 100
    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_1a

    :cond_18
    const-wide/16 v0, 0x0

    :goto_1a
    const-string v2, "_display_name"

    .line 101
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3f

    .line 102
    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_3f

    .line 103
    check-cast p1, Ljava/lang/String;

    .line 104
    invoke-static {p1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 105
    invoke-static {p1}, Lj/b/a/d/g;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_36

    const-string p1, ""

    .line 106
    :cond_36
    invoke-static {p1}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 107
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    :cond_3f
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide p1

    const-wide/32 v2, 0x1400000

    cmp-long v4, v0, v2

    if-gtz v4, :cond_52

    cmp-long v2, v0, p1

    if-lez v2, :cond_62

    :cond_52
    const p1, 0x7f0e00f7

    const/4 p2, 0x1

    .line 109
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_5d} :catch_5e

    return p2

    :catch_5e
    move-exception p1

    .line 110
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_62
    const/4 p1, 0x0

    return p1
.end method

.method private a(Ljava/lang/Runnable;)Z
    .registers 12

    const/4 v0, 0x0

    .line 209
    iput-object v0, p0, Ljoa/zipper/editor/Main;->T:Ljava/lang/Runnable;

    .line 210
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EditText;->isChanged()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_59

    .line 211
    iput-object p1, p0, Ljoa/zipper/editor/Main;->T:Ljava/lang/Runnable;

    .line 212
    iget-object p1, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object p1, p1, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    const/4 v0, 0x1

    if-nez p1, :cond_1d

    const p1, 0x7f0e0055

    .line 213
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_28

    :cond_1d
    const v2, 0x7f0e0054

    new-array v3, v0, [Ljava/lang/Object;

    aput-object p1, v3, v1

    .line 214
    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_28
    move-object v3, p1

    const p1, 0x7f0e0053

    .line 215
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const p1, 0x7f0e00c2

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const p1, 0x7f0e00a4

    .line 216
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const p1, 0x7f0e0084

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljoa/zipper/editor/Main$m;

    invoke-direct {v7, p0}, Ljoa/zipper/editor/Main$m;-><init>(Ljoa/zipper/editor/Main;)V

    new-instance v8, Ljoa/zipper/editor/Main$n;

    invoke-direct {v8, p0}, Ljoa/zipper/editor/Main$n;-><init>(Ljoa/zipper/editor/Main;)V

    new-instance v9, Ljoa/zipper/editor/Main$o;

    invoke-direct {v9, p0}, Ljoa/zipper/editor/Main$o;-><init>(Ljoa/zipper/editor/Main;)V

    move-object v1, p0

    .line 217
    invoke-virtual/range {v1 .. v9}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return v0

    :cond_59
    if-eqz p1, :cond_5e

    .line 218
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_5e
    return v1
.end method

.method static synthetic a(Ljoa/zipper/editor/Main;Z)Z
    .registers 2

    .line 9
    iput-boolean p1, p0, Ljoa/zipper/editor/Main;->W:Z

    return p1
.end method

.method static synthetic b(Ljoa/zipper/editor/Main;I)I
    .registers 2

    .line 4
    iput p1, p0, Ljoa/zipper/editor/Main;->S:I

    return p1
.end method

.method static synthetic b(Ljoa/zipper/editor/Main;)Landroid/widget/ImageButton;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->e:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic b(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 3
    iput-object p1, p0, Ljoa/zipper/editor/Main;->M:Ljava/lang/String;

    return-object p1
.end method

.method private b(Ljava/lang/String;)V
    .registers 9

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/Main;->V:Ljava/util/ArrayList;

    if-eqz v0, :cond_a

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/Main;->A0:Ljoa/zipper/editor/Main$w1;

    invoke-virtual {p1}, Ljoa/zipper/editor/Main$w1;->a()V

    return-void

    .line 8
    :cond_a
    new-instance v0, Ljoa/zipper/editor/l;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v4, v1, Ljoa/zipper/editor/SettingsActivity$s;->a:Z

    iget-boolean v5, v1, Ljoa/zipper/editor/SettingsActivity$s;->b:Z

    iget-object v6, p0, Ljoa/zipper/editor/Main;->A0:Ljoa/zipper/editor/Main$w1;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Ljoa/zipper/editor/l;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;ZZLjoa/zipper/editor/l$a;)V

    return-void
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/Main;->z0:Ljoa/zipper/editor/l$a;

    invoke-interface {v0, p2}, Ljoa/zipper/editor/l$a;->a(Ljava/lang/Object;)V

    .line 10
    new-instance v1, Ljoa/zipper/editor/l;

    iget-object p2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p2}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    iget-object p2, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v5, p2, Ljoa/zipper/editor/SettingsActivity$s;->a:Z

    iget-boolean v6, p2, Ljoa/zipper/editor/SettingsActivity$s;->b:Z

    iget-object v7, p0, Ljoa/zipper/editor/Main;->z0:Ljoa/zipper/editor/l$a;

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v7}, Ljoa/zipper/editor/l;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;ZZLjoa/zipper/editor/l$a;)V

    return-void
.end method

.method static synthetic b(Ljoa/zipper/editor/Main;Landroid/content/Intent;)V
    .registers 2

    .line 5
    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic b(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)Z
    .registers 2

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method static synthetic c(Ljoa/zipper/editor/Main;)Landroid/widget/Button;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->k:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic c(Ljoa/zipper/editor/Main;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/Main;->L:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic d(Ljoa/zipper/editor/Main;)Landroid/widget/LinearLayout;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->b:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic d(Ljoa/zipper/editor/Main;Ljava/lang/String;)V
    .registers 2

    .line 2
    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->b(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic e(Ljoa/zipper/editor/Main;)Ljava/lang/CharSequence;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->f0:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static synthetic f(Ljoa/zipper/editor/Main;)Ljava/lang/CharSequence;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->e0:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static synthetic g(Ljoa/zipper/editor/Main;)Landroid/widget/ListView;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->n:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic h(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$u1;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->r:Ljoa/zipper/editor/Main$u1;

    return-object p0
.end method

.method static synthetic i(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/text/EditText;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    return-object p0
.end method

.method static synthetic j(Ljoa/zipper/editor/Main;)Landroid/view/ViewGroup;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->o:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic k(Ljoa/zipper/editor/Main;)Landroidx/drawerlayout/widget/DrawerLayout;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    return-object p0
.end method

.method static synthetic l(Ljoa/zipper/editor/Main;)Ljava/util/ArrayList;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->V:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic m(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/n;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->O:Ljoa/zipper/editor/n;

    return-object p0
.end method

.method private m()V
    .registers 3

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_14

    .line 3
    invoke-static {p0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->getManager(Landroid/content/Context;)Landroid/text/ClipboardManager;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 4
    new-instance v1, Ljoa/zipper/editor/Main$i;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/Main$i;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->addPrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    :cond_14
    return-void
.end method

.method static synthetic n(Ljoa/zipper/editor/Main;)I
    .registers 1

    .line 1
    iget p0, p0, Ljoa/zipper/editor/Main;->Q:I

    return p0
.end method

.method private n()V
    .registers 5

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/SettingsActivity;->c(Landroid/content/Context;)Ljoa/zipper/editor/SettingsActivity$s;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->d:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setNameDirectIntent(Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljoa/zipper/editor/text/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->e:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->f:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setTextSize(F)V

    .line 7
    :try_start_27
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_63

    .line 8
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 9
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_63

    .line 10
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    .line 11
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 12
    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_4d} :catch_4e

    goto :goto_63

    :catch_4e
    move-exception v0

    .line 13
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 14
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    const v1, 0x7f0e005c

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/SettingsActivity$s;->g:Ljava/lang/String;

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    const-string v1, ""

    iput-object v1, v0, Ljoa/zipper/editor/SettingsActivity$s;->h:Ljava/lang/String;

    .line 16
    :cond_63
    :goto_63
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->l:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setHorizontallyScrolling(Z)V

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->o:I

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setTextColor(I)V

    .line 18
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->p:I

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setHighlightColor(I)V

    .line 19
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->n:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 20
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->r:Z

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->enableUnderline(Z)V

    .line 21
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->q:I

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setUnderlineColor(I)V

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->t:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/EditText;->setShortcutSettings(Ljava/util/HashMap;)V

    .line 23
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->y:Z

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/EditText;->setUseVolumeKey(Z)V

    .line 24
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v2, :cond_c5

    .line 25
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v3, v1, Ljoa/zipper/editor/SettingsActivity$s;->B:Ljava/lang/String;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->z:I

    invoke-virtual {v0, v3, v1}, Ljoa/zipper/editor/text/TextView;->setWrapWidth(Ljava/lang/String;I)V

    goto :goto_d0

    .line 26
    :cond_c5
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v3, v1, Ljoa/zipper/editor/SettingsActivity$s;->C:Ljava/lang/String;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->A:I

    invoke-virtual {v0, v3, v1}, Ljoa/zipper/editor/text/TextView;->setWrapWidth(Ljava/lang/String;I)V

    .line 27
    :goto_d0
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v3, v1, Ljoa/zipper/editor/SettingsActivity$s;->E:Ljava/lang/String;

    iget v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->D:I

    invoke-virtual {v0, v3, v1}, Ljoa/zipper/editor/text/TextView;->setTabWidth(Ljava/lang/String;I)V

    .line 28
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->F:Ljava/lang/String;

    const-string v1, "CENTERING"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0xb

    if-eqz v0, :cond_ef

    .line 29
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/EditText;->setDpadCenterFunction(I)V

    goto :goto_11c

    .line 30
    :cond_ef
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->F:Ljava/lang/String;

    const-string v3, "ENTER"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_103

    .line 31
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/EditText;->setDpadCenterFunction(I)V

    goto :goto_11c

    .line 32
    :cond_103
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->F:Ljava/lang/String;

    const-string v3, "CONTEXTMENU"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_117

    .line 33
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/EditText;->setDpadCenterFunction(I)V

    goto :goto_11c

    .line 34
    :cond_117
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/EditText;->setDpadCenterFunction(I)V

    .line 35
    :goto_11c
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->G:Z

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setShowLineNumbers(Z)V

    .line 36
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0, v2}, Ljoa/zipper/editor/text/TextView;->enableBlinkCursor(Z)V

    .line 37
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->j:Ljava/lang/String;

    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13a

    .line 38
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->j:Ljava/lang/String;

    iput-object v0, p0, Ljoa/zipper/editor/Main;->c0:Ljava/lang/String;

    .line 39
    :cond_13a
    invoke-static {}, Ljoa/zipper/editor/text/Styled;->clearCharWidthArray()V

    return-void
.end method

.method static synthetic o(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$p;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->Y:Ljoa/zipper/editor/SettingsActivity$p;

    return-object p0
.end method

.method private o()V
    .registers 3

    :try_start_0
    const-string v0, ""

    .line 2
    invoke-static {v0, p0}, Ljoa/zipper/editor/text/util/ClipboardInterface;->setText(Ljava/lang/CharSequence;Landroid/content/Context;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_a

    :catch_6
    move-exception v0

    .line 3
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 4
    :goto_a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/Main;->r:Ljoa/zipper/editor/Main$u1;

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/Main$u1;->b(Ljava/util/ArrayList;)V

    return-void
.end method

.method private p()V
    .registers 4

    .line 2
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 3
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v1, 0x2

    .line 4
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x5

    .line 5
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/16 v2, 0xb

    if-ne v1, v2, :cond_24

    const/16 v1, 0x11

    if-lt v0, v1, :cond_24

    const/16 v1, 0x19

    if-gt v0, v1, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    if-eqz v0, :cond_30

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const v1, 0x7f0e0064

    invoke-virtual {v0, v1}, Ljoa/zipper/editor/text/TextView;->setHint(I)V

    goto :goto_4c

    .line 7
    :cond_30
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03000a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 8
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    .line 9
    array-length v2, v0

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 10
    iget-object v2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    aget-object v0, v0, v1

    invoke-virtual {v2, v0}, Ljoa/zipper/editor/text/TextView;->setHint(Ljava/lang/CharSequence;)V

    :goto_4c
    return-void
.end method

.method static synthetic p(Ljoa/zipper/editor/Main;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->B()V

    return-void
.end method

.method private q()Ljava/io/File;
    .registers 3

    .line 2
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->c0:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_25

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->j:Ljava/lang/String;

    invoke-static {v0}, Lj/b/a/d/f;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 5
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->j:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_25

    .line 6
    :cond_21
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    :cond_25
    :goto_25
    return-object v0
.end method

.method static synthetic q(Ljoa/zipper/editor/Main;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->D()V

    return-void
.end method

.method static synthetic r(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->T:Ljava/lang/Runnable;

    return-object p0
.end method

.method private r()V
    .registers 4

    const-string v0, "input_method"

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method static synthetic s(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/q/d;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    return-object p0
.end method

.method private s()Z
    .registers 3

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic t(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/SettingsActivity$s;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    return-object p0
.end method

.method private t()V
    .registers 4

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-ltz v0, :cond_25

    if-eq v0, v1, :cond_1c

    add-int/lit8 v2, v0, 0x1

    if-lt v1, v2, :cond_25

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v2, v0, v1}, Ljoa/zipper/editor/text/EditText;->setSelection(II)V

    goto :goto_25

    :cond_1c
    if-gt v0, v1, :cond_25

    .line 5
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/EditText;->setSelection(I)V

    :cond_25
    :goto_25
    return-void
.end method

.method static synthetic u(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->p0:Ljoa/zipper/editor/Main$v1;

    return-object p0
.end method

.method private u()V
    .registers 4

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v0

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v1

    if-ltz v0, :cond_1f

    if-eq v0, v1, :cond_18

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v0, v1}, Ljoa/zipper/editor/text/EditText;->setSelection(II)V

    goto :goto_1f

    .line 5
    :cond_18
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/text/EditText;->setSelection(I)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method static synthetic v(Ljoa/zipper/editor/Main;)Landroid/widget/EditText;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->c:Landroid/widget/EditText;

    return-object p0
.end method

.method private v()V
    .registers 11

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->q()Ljava/io/File;

    move-result-object v0

    const v1, 0x7f0e006c

    .line 3
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 4
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v6, v0, Ljoa/zipper/editor/SettingsActivity$s;->u:Ljava/lang/String;

    const v0, 0x7f0e0106

    .line 5
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljoa/zipper/editor/Main$x;

    invoke-direct {v9, p0}, Ljoa/zipper/editor/Main$x;-><init>(Ljoa/zipper/editor/Main;)V

    const/16 v5, 0xe

    const/4 v8, 0x0

    move-object v2, p0

    .line 6
    invoke-static/range {v2 .. v9}, Ljoa/zipper/editor/control/FileOpenDialog;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLj/b/a/a/d/a;)Ljoa/zipper/editor/control/FileOpenDialog;

    return-void
.end method

.method static synthetic w(Ljoa/zipper/editor/Main;)Ljoa/zipper/editor/Main$v1;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->q0:Ljoa/zipper/editor/Main$v1;

    return-object p0
.end method

.method private w()V
    .registers 6

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3
    :try_start_5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_7} :catch_5e

    const/16 v2, 0xb

    const-string v3, "clipboard"

    if-ge v1, v2, :cond_2b

    .line 4
    :try_start_d
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/text/ClipboardManager;

    .line 5
    invoke-virtual {v1}, Landroid/text/ClipboardManager;->hasText()Z

    move-result v2

    if-eqz v2, :cond_62

    .line 6
    invoke-virtual {v1}, Landroid/text/ClipboardManager;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_62

    .line 8
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_62

    .line 9
    :cond_2b
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 10
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    if-eqz v2, :cond_62

    const/4 v2, 0x0

    .line 11
    :goto_38
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ClipData;->getItemCount()I

    move-result v3

    if-ge v2, v3, :cond_62

    .line 12
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v3

    .line 13
    invoke-virtual {v3, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    .line 14
    invoke-virtual {v3}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 15
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5b

    .line 16
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_5b} :catch_5e

    :cond_5b
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    :catch_5e
    move-exception v1

    .line 17
    invoke-static {v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 18
    :cond_62
    :goto_62
    iget-object v1, p0, Ljoa/zipper/editor/Main;->r:Ljoa/zipper/editor/Main$u1;

    invoke-virtual {v1, v0}, Ljoa/zipper/editor/Main$u1;->b(Ljava/util/ArrayList;)V

    return-void
.end method

.method private x()V
    .registers 11

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v0, v0, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    .line 3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 5
    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v1

    const/16 v2, 0x14

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    .line 6
    invoke-interface {v0, v2, v1}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_28
    if-ge v2, v1, :cond_59

    .line 9
    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ge v4, v5, :cond_33

    goto :goto_59

    :cond_33
    const/16 v5, 0x5c

    if-eq v4, v5, :cond_56

    const/16 v5, 0x2f

    if-eq v4, v5, :cond_56

    const/16 v5, 0x3a

    if-eq v4, v5, :cond_56

    const/16 v5, 0x2a

    if-eq v4, v5, :cond_56

    const/16 v5, 0x3f

    if-eq v4, v5, :cond_56

    const/16 v5, 0x22

    if-eq v4, v5, :cond_56

    const/16 v5, 0x3c

    if-eq v4, v5, :cond_56

    const/16 v5, 0x3e

    if-eq v4, v5, :cond_56

    .line 10
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    .line 11
    :cond_59
    :goto_59
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_64

    const-string v0, "untitled"

    .line 12
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_64
    const-string v0, ".txt"

    .line 13
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Ljoa/zipper/editor/Main;->q()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :cond_7a
    move-object v3, v0

    .line 15
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-object v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->v:Ljava/lang/String;

    .line 16
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_89

    .line 17
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v0, v0, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    :cond_89
    move-object v5, v0

    .line 18
    iget-object v0, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget v0, v0, Ljoa/zipper/editor/SettingsActivity$s;->w:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_95

    .line 19
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget v0, v0, Ljoa/zipper/editor/q/d;->c:I

    :cond_95
    move v6, v0

    const v0, 0x7f0e00db

    .line 20
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xe

    const v0, 0x7f0e0112

    .line 21
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    new-instance v9, Ljoa/zipper/editor/Main$y;

    invoke-direct {v9, p0}, Ljoa/zipper/editor/Main$y;-><init>(Ljoa/zipper/editor/Main;)V

    move-object v1, p0

    .line 22
    invoke-static/range {v1 .. v9}, Ljoa/zipper/editor/control/FileSaveDialog;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ZLj/b/a/a/d/a;)Ljoa/zipper/editor/control/FileSaveDialog;

    return-void
.end method

.method static synthetic x(Ljoa/zipper/editor/Main;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->C()V

    return-void
.end method

.method static synthetic y(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->n0:Ljava/lang/Runnable;

    return-object p0
.end method

.method private y()V
    .registers 4

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const v1, 0x7f0e00d0

    .line 2
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f0e00ab

    .line 3
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const v1, 0x7f0e005a

    .line 4
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const v1, 0x7f0e0056

    .line 5
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const v1, 0x7f0e010b

    .line 6
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const v1, 0x7f0e00cf

    .line 7
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const v1, 0x7f0e00ce

    .line 8
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljoa/zipper/editor/Main$v;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/Main$v;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {p0, v1, v0, v2}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method static synthetic z(Ljoa/zipper/editor/Main;)Ljava/lang/Runnable;
    .registers 1

    .line 1
    iget-object p0, p0, Ljoa/zipper/editor/Main;->o0:Ljava/lang/Runnable;

    return-object p0
.end method

.method private z()V
    .registers 4

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const v1, 0x7f0e00d3

    .line 2
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f0e00d4

    .line 3
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const v1, 0x7f0e00da

    .line 4
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const v1, 0x7f0e00db

    .line 5
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const v1, 0x7f0e00d7

    .line 6
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const v1, 0x7f0e00d6

    .line 7
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const v1, 0x7f0e00d2

    .line 8
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const v1, 0x7f0e00d5

    .line 9
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    const v1, 0x7f0e00d8

    .line 10
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    const v1, 0x7f0e00d9

    .line 11
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    const v1, 0x7f0e00d1

    .line 12
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljoa/zipper/editor/Main$u;

    invoke-direct {v2, p0}, Ljoa/zipper/editor/Main$u;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {p0, v1, v0, v2}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 1

    .line 188
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->j()V

    return-void
.end method

.method public a(I)V
    .registers 3

    .line 201
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/TextView;->length()I

    move-result v0

    if-ne v0, p1, :cond_1a

    .line 202
    iget-object p1, p0, Ljoa/zipper/editor/Main;->k0:Ljava/lang/Runnable;

    if-eqz p1, :cond_17

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_17

    .line 203
    iget-object p1, p0, Ljoa/zipper/editor/Main;->k0:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_17
    const/4 p1, 0x0

    .line 204
    iput-object p1, p0, Ljoa/zipper/editor/Main;->k0:Ljava/lang/Runnable;

    :cond_1a
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 6

    .line 344
    :try_start_0
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 345
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    .line 346
    iget-object v2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v2}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2

    if-ge v2, v1, :cond_17

    move v3, v2

    move v2, v1

    move v1, v3

    .line 347
    :cond_17
    invoke-interface {v0, v1, v2, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1b

    goto :goto_1f

    :catch_1b
    move-exception p1

    .line 348
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_1f
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 6

    .line 330
    new-instance v0, Ljoa/zipper/editor/control/SkinAlertDialog;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/SkinAlertDialog;-><init>(Landroid/content/Context;)V

    .line 331
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinAlertDialog;->b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertDialog;

    .line 332
    invoke-virtual {v0, p2}, Ljoa/zipper/editor/control/SkinAlertDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertDialog;

    const/4 p1, 0x0

    .line 333
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinAlertDialog;->a(Z)Ljoa/zipper/editor/control/SkinAlertDialog;

    new-instance p1, Ljoa/zipper/editor/Main$n1;

    invoke-direct {p1, p0, p4}, Ljoa/zipper/editor/Main$n1;-><init>(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)V

    .line 334
    invoke-virtual {v0, p3, p1}, Ljoa/zipper/editor/control/SkinAlertDialog;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertDialog;

    .line 335
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 8

    .line 323
    new-instance v0, Ljoa/zipper/editor/control/SkinAlertDialog;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/SkinAlertDialog;-><init>(Landroid/content/Context;)V

    .line 324
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinAlertDialog;->b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertDialog;

    .line 325
    invoke-virtual {v0, p2}, Ljoa/zipper/editor/control/SkinAlertDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertDialog;

    const/4 p1, 0x0

    .line 326
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinAlertDialog;->a(Z)Ljoa/zipper/editor/control/SkinAlertDialog;

    new-instance p1, Ljoa/zipper/editor/Main$l1;

    invoke-direct {p1, p0, p5}, Ljoa/zipper/editor/Main$l1;-><init>(Ljoa/zipper/editor/Main;Landroid/content/DialogInterface$OnClickListener;)V

    .line 327
    invoke-virtual {v0, p3, p1}, Ljoa/zipper/editor/control/SkinAlertDialog;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertDialog;

    new-instance p1, Ljoa/zipper/editor/Main$k1;

    invoke-direct {p1, p0, p6}, Ljoa/zipper/editor/Main$k1;-><init>(Ljoa/zipper/editor/Main;Landroid/content/DialogInterface$OnClickListener;)V

    .line 328
    invoke-virtual {v0, p4, p1}, Ljoa/zipper/editor/control/SkinAlertDialog;->a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertDialog;

    .line 329
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lj/b/a/a/d/a;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lj/b/a/a/d/a<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 336
    new-instance v0, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;-><init>(Landroid/content/Context;)V

    .line 337
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->c(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    .line 338
    invoke-virtual {v0, p2}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    .line 339
    invoke-virtual {v0, p3}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    const/4 p1, 0x0

    .line 340
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->a(Z)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    new-instance p1, Ljoa/zipper/editor/Main$p1;

    invoke-direct {p1, p0, p6}, Ljoa/zipper/editor/Main$p1;-><init>(Ljoa/zipper/editor/Main;Lj/b/a/a/d/a;)V

    .line 341
    invoke-virtual {v0, p4, p1}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    new-instance p1, Ljoa/zipper/editor/Main$o1;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/Main$o1;-><init>(Ljoa/zipper/editor/Main;)V

    .line 342
    invoke-virtual {v0, p5, p1}, Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;->a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertNumberInputDialog;

    .line 343
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 10

    .line 315
    new-instance v0, Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;-><init>(Landroid/content/Context;)V

    .line 316
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;->b(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;

    .line 317
    invoke-virtual {v0, p2}, Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;

    const/4 p1, 0x0

    .line 318
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;->a(Z)Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;

    new-instance p1, Ljoa/zipper/editor/Main$j1;

    invoke-direct {p1, p0, p6}, Ljoa/zipper/editor/Main$j1;-><init>(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)V

    .line 319
    invoke-virtual {v0, p3, p1}, Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;->c(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;

    new-instance p1, Ljoa/zipper/editor/Main$i1;

    invoke-direct {p1, p0, p7}, Ljoa/zipper/editor/Main$i1;-><init>(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)V

    .line 320
    invoke-virtual {v0, p4, p1}, Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;->b(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;

    new-instance p1, Ljoa/zipper/editor/Main$h1;

    invoke-direct {p1, p0, p8}, Ljoa/zipper/editor/Main$h1;-><init>(Ljoa/zipper/editor/Main;Ljava/lang/Runnable;)V

    .line 321
    invoke-virtual {v0, p5, p1}, Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;->a(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinAlertYesNoCancelDialog;

    .line 322
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public a(Ljava/lang/String;[Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .registers 5

    .line 309
    new-instance v0, Ljoa/zipper/editor/control/SkinSelectCancelDialog;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/SkinSelectCancelDialog;-><init>(Landroid/content/Context;)V

    .line 310
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/SkinSelectCancelDialog;

    const/4 p1, 0x1

    .line 311
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->a(Z)Ljoa/zipper/editor/control/SkinSelectCancelDialog;

    new-instance p1, Ljoa/zipper/editor/Main$g1;

    invoke-direct {p1, p0, p3}, Ljoa/zipper/editor/Main$g1;-><init>(Ljoa/zipper/editor/Main;Landroid/content/DialogInterface$OnClickListener;)V

    .line 312
    invoke-virtual {v0, p2, p1}, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->a([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSelectCancelDialog;

    new-instance p1, Ljoa/zipper/editor/Main$f1;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/Main$f1;-><init>(Ljoa/zipper/editor/Main;)V

    const/high16 p2, 0x1040000

    .line 313
    invoke-virtual {v0, p2, p1}, Ljoa/zipper/editor/control/SkinSelectCancelDialog;->a(ILandroid/content/DialogInterface$OnClickListener;)Ljoa/zipper/editor/control/SkinSelectCancelDialog;

    .line 314
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;II)V
    .registers 8

    .line 189
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x0

    .line 190
    iput-object v0, p0, Ljoa/zipper/editor/Main;->O:Ljoa/zipper/editor/n;

    if-eqz p1, :cond_30

    .line 191
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1, p3}, Ljoa/zipper/editor/text/EditText;->setEncoding(Ljava/lang/String;)V

    .line 192
    iget-object v1, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iput-object p2, v1, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    .line 193
    iput-object p3, v1, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    .line 194
    iput p4, v1, Ljoa/zipper/editor/q/d;->c:I

    const/4 p3, 0x0

    .line 195
    iput-boolean p3, v1, Ljoa/zipper/editor/q/d;->e:Z

    .line 196
    iput-object v0, p0, Ljoa/zipper/editor/Main;->V:Ljava/util/ArrayList;

    .line 197
    iget-object p4, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p4, p1}, Ljoa/zipper/editor/text/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1, p3}, Ljoa/zipper/editor/text/EditText;->setChanged(Z)V

    .line 199
    new-instance p1, Ljoa/zipper/editor/Main$j;

    invoke-direct {p1, p0, p5, p2}, Ljoa/zipper/editor/Main$j;-><init>(Ljoa/zipper/editor/Main;ILjava/lang/String;)V

    iput-object p1, p0, Ljoa/zipper/editor/Main;->k0:Ljava/lang/Runnable;

    goto :goto_33

    .line 200
    :cond_30
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->j()V

    :goto_33
    return-void
.end method

.method protected a(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 228
    invoke-super {p0, p1}, Ljoa/zipper/editor/PermissionBaseActivity;->a(Ljava/util/List;)V

    if-eqz p1, :cond_35

    .line 229
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_35

    .line 230
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 231
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 p1, 0x0

    .line 232
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 233
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    .line 234
    :cond_32
    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Landroid/os/Bundle;)V

    :cond_35
    return-void
.end method

.method f()V
    .registers 2

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/SettingsActivity;->b(Landroid/content/Context;)Ljoa/zipper/editor/SettingsActivity$p;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/Main;->Y:Ljoa/zipper/editor/SettingsActivity$p;

    return-void
.end method

.method public g()Ljoa/zipper/editor/q/a;
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main;->l0:Ljoa/zipper/editor/q/a;

    return-object v0
.end method

.method public h()Ljoa/zipper/editor/text/EditText;
    .registers 2

    .line 2
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    return-object v0
.end method

.method public i()[Ljava/io/File;
    .registers 9

    const/4 v0, 0x0

    const-string v1, "history"

    .line 2
    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 3
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4
    invoke-virtual {v2, v2}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 5
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    .line 6
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1b
    :goto_1b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_67

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 7
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 8
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_1b

    .line 9
    check-cast v5, Ljava/lang/String;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 10
    array-length v6, v5

    const/4 v7, 0x3

    if-lt v6, v7, :cond_1b

    .line 11
    :try_start_3b
    new-instance v6, Ljoa/zipper/editor/Main$l;

    invoke-direct {v6, p0}, Ljoa/zipper/editor/Main$l;-><init>(Ljoa/zipper/editor/Main;)V

    .line 12
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iput-object v4, v6, Ljoa/zipper/editor/Main$l;->a:Ljava/lang/String;

    const/4 v4, 0x2

    .line 13
    aget-object v4, v5, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v6, Ljoa/zipper/editor/Main$l;->b:J

    .line 14
    new-instance v4, Ljava/io/File;

    iget-object v5, v6, Ljoa/zipper/editor/Main$l;->a:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 15
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_61} :catch_62

    goto :goto_1b

    :catch_62
    move-exception v4

    .line 16
    invoke-static {v4}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    goto :goto_1b

    .line 17
    :cond_67
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_6f

    const/4 v0, 0x0

    return-object v0

    .line 18
    :cond_6f
    new-instance v3, Ljoa/zipper/editor/Main$e0;

    invoke-direct {v3, p0}, Ljoa/zipper/editor/Main$e0;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 19
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/16 v4, 0x14

    if-le v3, v4, :cond_81

    const/16 v3, 0x14

    .line 20
    :cond_81
    new-array v4, v3, [Ljava/io/File;

    .line 21
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    :goto_87
    if-ge v0, v5, :cond_ad

    if-ge v0, v3, :cond_9b

    .line 22
    new-instance v6, Ljava/io/File;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljoa/zipper/editor/Main$l;

    iget-object v7, v7, Ljoa/zipper/editor/Main$l;->a:Ljava/lang/String;

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 23
    aput-object v6, v4, v0

    goto :goto_aa

    .line 24
    :cond_9b
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljoa/zipper/editor/Main$l;

    iget-object v7, v7, Ljoa/zipper/editor/Main$l;->a:Ljava/lang/String;

    invoke-interface {v6, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :goto_aa
    add-int/lit8 v0, v0, 0x1

    goto :goto_87

    .line 25
    :cond_ad
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-object v4
.end method

.method public j()V
    .registers 2

    .line 2
    :try_start_0
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_9

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_9
    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_11

    :catch_d
    move-exception v0

    .line 5
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :goto_11
    return-void
.end method

.method public k()Z
    .registers 4

    const/4 v0, 0x0

    .line 2
    :try_start_1
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    .line 3
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v1

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v2}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v2
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_12} :catch_16

    if-eq v1, v2, :cond_1a

    const/4 v0, 0x1

    goto :goto_1a

    :catch_16
    move-exception v1

    .line 5
    invoke-static {v1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    :cond_1a
    :goto_1a
    return v0
.end method

.method public l()V
    .registers 3

    .line 2
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 3
    :cond_7
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_12

    return-void

    .line 4
    :cond_12
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    const v1, 0x7f0e011d

    .line 5
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 8
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 9
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 12

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-ne p2, v3, :cond_b4

    const-string v4, "CHARSET"

    const-string v5, "FILEPATH"

    const/4 v6, 0x2

    if-eqz p1, :cond_97

    if-eq p1, v2, :cond_67

    if-eq p1, v6, :cond_40

    if-eq p1, v0, :cond_29

    const/4 v0, 0x5

    if-eq p1, v0, :cond_24

    const/4 v0, 0x6

    if-eq p1, v0, :cond_1b

    goto/16 :goto_ce

    .line 1
    :cond_1b
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Ljoa/zipper/editor/Main;->a(Landroid/content/Intent;Z)V

    goto/16 :goto_ce

    .line 2
    :cond_24
    invoke-direct {p0, v2}, Ljoa/zipper/editor/Main;->a(Z)V

    goto/16 :goto_ce

    .line 3
    :cond_29
    iget-object v0, p0, Ljoa/zipper/editor/Main;->R:Landroid/content/Intent;

    .line 4
    iget v2, p0, Ljoa/zipper/editor/Main;->S:I

    .line 5
    invoke-virtual {p3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    .line 6
    invoke-virtual {v0, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    if-ne v2, v6, :cond_3b

    .line 7
    :try_start_36
    invoke-virtual {p0, v0, v2}, Landroidx/fragment/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_ce

    .line 8
    :cond_3b
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_3e} :catch_ce

    goto/16 :goto_ce

    .line 9
    :cond_40
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "replace_key"

    .line 10
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ce

    .line 11
    iget-object v2, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v2}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    .line 12
    iget-object v3, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v3}, Ljoa/zipper/editor/text/TextView;->getSelectionStart()I

    move-result v3

    .line 13
    iget-object v4, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v4}, Ljoa/zipper/editor/text/TextView;->getSelectionEnd()I

    move-result v4

    if-ge v4, v3, :cond_63

    move v7, v4

    move v4, v3

    move v3, v7

    .line 14
    :cond_63
    invoke-interface {v2, v3, v4, v0}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    goto :goto_ce

    .line 15
    :cond_67
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 16
    iget-object v2, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    .line 17
    iget-object v2, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iput-boolean v1, v2, Ljoa/zipper/editor/q/d;->e:Z

    .line 18
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_83

    .line 19
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_87

    .line 20
    :cond_83
    iget-object v2, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v2, v2, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    :cond_87
    const-string v4, "LINEBREAK"

    .line 21
    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_93

    .line 22
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget v0, v0, Ljoa/zipper/editor/q/d;->c:I

    .line 23
    :cond_93
    invoke-direct {p0, v2, v0}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;I)V

    goto :goto_ce

    .line 24
    :cond_97
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 25
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 26
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 27
    new-instance v4, Ljoa/zipper/editor/n;

    invoke-direct {v4, p0, p0, v3}, Ljoa/zipper/editor/n;-><init>(Landroidx/appcompat/app/AppCompatActivity;Ljoa/zipper/editor/n$a;I)V

    iput-object v4, p0, Ljoa/zipper/editor/Main;->O:Ljoa/zipper/editor/n;

    new-array v3, v6, [Ljava/lang/String;

    aput-object v5, v3, v1

    aput-object v0, v3, v2

    .line 28
    invoke-virtual {v4, v3}, Ljoa/zipper/editor/n;->c([Ljava/lang/String;)V

    goto :goto_ce

    :cond_b4
    if-ne p2, v2, :cond_ce

    if-eq p1, v0, :cond_b9

    goto :goto_ce

    .line 29
    :cond_b9
    new-instance v0, Landroid/content/Intent;

    const v2, 0x7f0e0103

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v0, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 30
    :try_start_cb
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_ce
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_ce} :catch_ce

    :catch_ce
    :cond_ce
    :goto_ce
    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Ljoa/zipper/editor/Main;->R:Landroid/content/Intent;

    .line 32
    iput v1, p0, Ljoa/zipper/editor/Main;->S:I

    .line 33
    invoke-super {p0, p1, p2, p3}, Ljoa/zipper/editor/PermissionBaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 1
    :try_start_0
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_b

    :catch_4
    move-exception v0

    .line 2
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 3
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_b
    return-void
.end method

.method public onChanged()V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EditText;->isChanged()Z

    move-result v0

    const/4 v1, 0x0

    .line 2
    iput-object v1, p0, Ljoa/zipper/editor/Main;->V:Ljava/util/ArrayList;

    const v1, 0x7f0e0029

    .line 3
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 4
    iget-object v2, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v2, v2, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    if-eqz v2, :cond_23

    .line 5
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v2, v2, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    :cond_23
    if-eqz v0, :cond_36

    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "*"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 8
    :cond_36
    invoke-virtual {p0, v1}, Ljoa/zipper/editor/Main;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 13

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/Main;->a0:Z

    .line 2
    iget-object v1, p0, Ljoa/zipper/editor/Main;->u:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_c

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->B()V

    goto/16 :goto_170

    .line 4
    :cond_c
    iget-object v1, p0, Ljoa/zipper/editor/Main;->v:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_15

    .line 5
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->C()V

    goto/16 :goto_170

    .line 6
    :cond_15
    iget-object v1, p0, Ljoa/zipper/editor/Main;->w:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_21

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto/16 :goto_170

    .line 8
    :cond_21
    iget-object v1, p0, Ljoa/zipper/editor/Main;->x:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_2d

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto/16 :goto_170

    .line 10
    :cond_2d
    iget-object v1, p0, Ljoa/zipper/editor/Main;->y:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_39

    .line 11
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto/16 :goto_170

    .line 12
    :cond_39
    iget-object v1, p0, Ljoa/zipper/editor/Main;->z:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_45

    .line 13
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto/16 :goto_170

    .line 14
    :cond_45
    iget-object v1, p0, Ljoa/zipper/editor/Main;->A:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_52

    .line 15
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto/16 :goto_170

    .line 16
    :cond_52
    iget-object v1, p0, Ljoa/zipper/editor/Main;->C:Landroid/view/ViewGroup;

    const/4 v2, 0x1

    if-ne v1, p1, :cond_5e

    .line 17
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1, v2}, Ljoa/zipper/editor/text/EditText;->doFunction(I)Z

    goto/16 :goto_170

    .line 18
    :cond_5e
    iget-object v1, p0, Ljoa/zipper/editor/Main;->B:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_6c

    .line 19
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const v0, 0x1020028

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    goto/16 :goto_170

    .line 20
    :cond_6c
    iget-object v1, p0, Ljoa/zipper/editor/Main;->D:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_7a

    .line 21
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const v0, 0x1020029

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    goto/16 :goto_170

    .line 22
    :cond_7a
    iget-object v1, p0, Ljoa/zipper/editor/Main;->G:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_8c

    .line 23
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    new-instance v1, Landroid/view/KeyEvent;

    const/16 v2, 0x3d

    invoke-direct {v1, v0, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p1, v2, v1}, Ljoa/zipper/editor/text/TextView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    goto/16 :goto_170

    .line 24
    :cond_8c
    iget-object v1, p0, Ljoa/zipper/editor/Main;->H:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_9e

    .line 25
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    new-instance v1, Landroid/view/KeyEvent;

    const/16 v2, 0x42

    invoke-direct {v1, v0, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p1, v2, v1}, Ljoa/zipper/editor/text/TextView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    goto/16 :goto_170

    .line 26
    :cond_9e
    iget-object v0, p0, Ljoa/zipper/editor/Main;->I:Landroid/view/ViewGroup;

    if-ne v0, p1, :cond_a9

    .line 27
    iget-object p1, p0, Ljoa/zipper/editor/Main;->x0:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto/16 :goto_170

    .line 28
    :cond_a9
    iget-object v0, p0, Ljoa/zipper/editor/Main;->J:Landroid/view/ViewGroup;

    if-ne v0, p1, :cond_ce

    .line 29
    iget-object p1, p0, Ljoa/zipper/editor/Main;->s:Landroid/widget/HorizontalScrollView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 30
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->invalidateOptionsMenu()V

    .line 31
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object p1

    const-string v0, "TOOLBAR_HIDE"

    invoke-virtual {p1, v0, v2}, Lj/b/a/c/a;->b(Ljava/lang/String;Z)V

    .line 32
    iget-object p1, p0, Ljoa/zipper/editor/Main;->s:Landroid/widget/HorizontalScrollView;

    new-instance v0, Ljoa/zipper/editor/Main$x0;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$x0;-><init>(Ljoa/zipper/editor/Main;)V

    const-wide/16 v1, 0x32

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/HorizontalScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_170

    .line 33
    :cond_ce
    iget-object v0, p0, Ljoa/zipper/editor/Main;->F:Landroid/view/ViewGroup;

    if-ne v0, p1, :cond_d9

    .line 34
    iget-object p1, p0, Ljoa/zipper/editor/Main;->n0:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z

    goto/16 :goto_170

    .line 35
    :cond_d9
    iget-object v0, p0, Ljoa/zipper/editor/Main;->E:Landroid/view/ViewGroup;

    if-ne v0, p1, :cond_e4

    .line 36
    iget-object p1, p0, Ljoa/zipper/editor/Main;->o0:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z

    goto/16 :goto_170

    .line 37
    :cond_e4
    iget-object v0, p0, Ljoa/zipper/editor/Main;->p:Landroid/widget/Button;

    const v1, 0x7f0e0033

    const v2, 0x7f0e0105

    const v3, 0x7f0e0104

    if-ne v0, p1, :cond_10f

    .line 38
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const p1, 0x7f0e00ee

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 39
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljoa/zipper/editor/Main$y0;

    invoke-direct {v9, p0}, Ljoa/zipper/editor/Main$y0;-><init>(Ljoa/zipper/editor/Main;)V

    const/4 v10, 0x0

    move-object v4, p0

    .line 40
    invoke-virtual/range {v4 .. v10}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_170

    .line 41
    :cond_10f
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j:Landroid/widget/Button;

    if-ne v0, p1, :cond_14b

    .line 42
    iget-object p1, p0, Ljoa/zipper/editor/Main;->V:Ljava/util/ArrayList;

    if-eqz p1, :cond_170

    .line 43
    iget-object p1, p0, Ljoa/zipper/editor/Main;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 44
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_170

    .line 45
    iget-object v0, p0, Ljoa/zipper/editor/Main;->i:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 46
    iget-object v1, p0, Ljoa/zipper/editor/Main;->X:Ljoa/zipper/editor/SettingsActivity$s;

    iget-boolean v1, v1, Ljoa/zipper/editor/SettingsActivity$s;->a:Z

    if-eqz v1, :cond_147

    const-string v1, "\\n"

    const-string v2, "\n"

    .line 47
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\t"

    const-string v2, "\t"

    .line 48
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 49
    :cond_147
    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_170

    .line 50
    :cond_14b
    iget-object v0, p0, Ljoa/zipper/editor/Main;->k:Landroid/widget/Button;

    if-ne v0, p1, :cond_170

    .line 51
    iget-object p1, p0, Ljoa/zipper/editor/Main;->V:Ljava/util/ArrayList;

    if-eqz p1, :cond_170

    .line 52
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const p1, 0x7f0e00fd

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 53
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljoa/zipper/editor/Main$z0;

    invoke-direct {v9, p0}, Ljoa/zipper/editor/Main$z0;-><init>(Ljoa/zipper/editor/Main;)V

    const/4 v10, 0x0

    move-object v4, p0

    .line 54
    invoke-virtual/range {v4 .. v10}, Ljoa/zipper/editor/Main;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)V

    :cond_170
    :goto_170
    return-void
.end method

.method public onCommand(I)Z
    .registers 4

    const/4 v0, 0x7

    const/4 v1, 0x1

    if-eq p1, v0, :cond_25

    const/16 v0, 0x11

    if-eq p1, v0, :cond_1f

    packed-switch p1, :pswitch_data_2a

    const/4 p1, 0x0

    return p1

    .line 1
    :pswitch_d
    iget-object p1, p0, Ljoa/zipper/editor/Main;->o0:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z

    return v1

    .line 2
    :pswitch_13
    iget-object p1, p0, Ljoa/zipper/editor/Main;->n0:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z

    return v1

    .line 3
    :pswitch_19
    iget-object p1, p0, Ljoa/zipper/editor/Main;->x0:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v1

    .line 4
    :cond_1f
    iget-object p1, p0, Ljoa/zipper/editor/Main;->u0:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v1

    .line 5
    :cond_25
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->B()V

    return v1

    nop

    :pswitch_data_2a
    .packed-switch 0xc
        :pswitch_19
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 14

    .line 1
    invoke-super {p0, p1}, Ljoa/zipper/editor/PermissionBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 2
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->f()V

    const v0, 0x7f0c005f

    .line 3
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(I)V

    .line 4
    sget-object v0, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    invoke-virtual {v0, p0}, Ljoa/zipper/editor/AbcTextEditor;->a(Ljoa/zipper/editor/Main;)V

    .line 5
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/Main;->B0:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const/4 v0, 0x3

    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setVolumeControlStream(I)V

    const v1, 0x7f090154

    .line 7
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Ljoa/zipper/editor/text/EditText;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    .line 8
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljoa/zipper/editor/Main;->c0:Ljava/lang/String;

    .line 9
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->n()V

    .line 10
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1, p0}, Ljoa/zipper/editor/text/EditText;->setMainAct(Ljoa/zipper/editor/j;)V

    .line 11
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1, p0}, Ljoa/zipper/editor/text/EditText;->setDocumentChangedListener(Ljoa/zipper/editor/text/JotaDocumentWatcher;)V

    .line 12
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v1, p0}, Ljoa/zipper/editor/text/EditText;->setShortcutListener(Ljoa/zipper/editor/text/EditText$ShortcutListener;)V

    .line 13
    iget-object v1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljoa/zipper/editor/text/EditText;->setChanged(Z)V

    const v1, 0x7f090111

    .line 14
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->b:Landroid/widget/LinearLayout;

    const v1, 0x7f0900fc

    .line 15
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->h:Landroid/widget/LinearLayout;

    const v1, 0x7f090064

    .line 16
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->c:Landroid/widget/EditText;

    const v1, 0x7f090030

    .line 17
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->d:Landroid/widget/ImageButton;

    const v1, 0x7f09002d

    .line 18
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->e:Landroid/widget/ImageButton;

    const v1, 0x7f090041

    .line 19
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckedTextView;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->f:Landroid/widget/CheckedTextView;

    const v1, 0x7f09002f

    .line 20
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->g:Landroid/widget/ImageButton;

    const v1, 0x7f090063

    .line 21
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->i:Landroid/widget/EditText;

    const v1, 0x7f090032

    .line 22
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->j:Landroid/widget/Button;

    const v1, 0x7f090033

    .line 23
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->k:Landroid/widget/Button;

    const v1, 0x7f0900f9

    .line 24
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->l:Landroid/widget/ImageView;

    const v1, 0x7f09008b

    .line 25
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/HorizontalScrollView;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->s:Landroid/widget/HorizontalScrollView;

    const v1, 0x7f090162

    .line 26
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    const v1, 0x7f090107

    .line 27
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->u:Landroid/view/ViewGroup;

    const v1, 0x7f09010a

    .line 28
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->v:Landroid/view/ViewGroup;

    const v1, 0x7f090050

    .line 29
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->w:Landroid/view/ViewGroup;

    const v1, 0x7f090053

    .line 30
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->x:Landroid/view/ViewGroup;

    const v1, 0x7f0900e9

    .line 31
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->y:Landroid/view/ViewGroup;

    const v1, 0x7f090175

    .line 32
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->z:Landroid/view/ViewGroup;

    const v1, 0x7f0900fb

    .line 33
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->A:Landroid/view/ViewGroup;

    const v1, 0x7f090123

    .line 34
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->B:Landroid/view/ViewGroup;

    const v1, 0x7f090124

    .line 35
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->C:Landroid/view/ViewGroup;

    const v1, 0x7f090178

    .line 36
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->D:Landroid/view/ViewGroup;

    const v1, 0x7f090047

    .line 37
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->E:Landroid/view/ViewGroup;

    const v1, 0x7f0900e3

    .line 38
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->F:Landroid/view/ViewGroup;

    const v1, 0x7f090145

    .line 39
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->G:Landroid/view/ViewGroup;

    const v1, 0x7f090069

    .line 40
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->H:Landroid/view/ViewGroup;

    const v1, 0x7f09011b

    .line 41
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->I:Landroid/view/ViewGroup;

    const v1, 0x7f090088

    .line 42
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->J:Landroid/view/ViewGroup;

    const v1, 0x7f09005f

    .line 43
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x7f0900a2

    .line 44
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->o:Landroid/view/ViewGroup;

    const v1, 0x7f090044

    .line 45
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->n:Landroid/widget/ListView;

    const v1, 0x7f090043

    .line 46
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->p:Landroid/widget/Button;

    const-string v1, "layout_inflater"

    .line 47
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    iput-object v1, p0, Ljoa/zipper/editor/Main;->i0:Landroid/view/LayoutInflater;

    .line 48
    iget-object v1, p0, Ljoa/zipper/editor/Main;->u:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 49
    iget-object v1, p0, Ljoa/zipper/editor/Main;->v:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    iget-object v1, p0, Ljoa/zipper/editor/Main;->w:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 51
    iget-object v1, p0, Ljoa/zipper/editor/Main;->x:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 52
    iget-object v1, p0, Ljoa/zipper/editor/Main;->y:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    iget-object v1, p0, Ljoa/zipper/editor/Main;->z:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    iget-object v1, p0, Ljoa/zipper/editor/Main;->A:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    iget-object v1, p0, Ljoa/zipper/editor/Main;->B:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    iget-object v1, p0, Ljoa/zipper/editor/Main;->C:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    iget-object v1, p0, Ljoa/zipper/editor/Main;->D:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    iget-object v1, p0, Ljoa/zipper/editor/Main;->F:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    iget-object v1, p0, Ljoa/zipper/editor/Main;->E:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    iget-object v1, p0, Ljoa/zipper/editor/Main;->G:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    iget-object v1, p0, Ljoa/zipper/editor/Main;->H:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    iget-object v1, p0, Ljoa/zipper/editor/Main;->I:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    iget-object v1, p0, Ljoa/zipper/editor/Main;->J:Landroid/view/ViewGroup;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    iget-object v1, p0, Ljoa/zipper/editor/Main;->p:Landroid/widget/Button;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    iget-object v1, p0, Ljoa/zipper/editor/Main;->j:Landroid/widget/Button;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    iget-object v1, p0, Ljoa/zipper/editor/Main;->k:Landroid/widget/Button;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object v1

    const-string v3, "TOOLBAR_HIDE"

    invoke-virtual {v1, v3, v2}, Lj/b/a/c/a;->a(Ljava/lang/String;Z)Z

    move-result v1

    const/16 v3, 0x8

    if-eqz v1, :cond_232

    .line 68
    iget-object v1, p0, Ljoa/zipper/editor/Main;->s:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 69
    :cond_232
    iget-object v1, p0, Ljoa/zipper/editor/Main;->c:Landroid/widget/EditText;

    new-instance v4, Ljoa/zipper/editor/Main$k;

    invoke-direct {v4, p0}, Ljoa/zipper/editor/Main$k;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 70
    iget-object v1, p0, Ljoa/zipper/editor/Main;->c:Landroid/widget/EditText;

    new-instance v4, Ljoa/zipper/editor/Main$w;

    invoke-direct {v4, p0}, Ljoa/zipper/editor/Main$w;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 71
    iget-object v1, p0, Ljoa/zipper/editor/Main;->c:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 72
    iget-object v0, p0, Ljoa/zipper/editor/Main;->c:Landroid/widget/EditText;

    new-instance v1, Ljoa/zipper/editor/Main$h0;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/Main$h0;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 73
    iget-object v0, p0, Ljoa/zipper/editor/Main;->d:Landroid/widget/ImageButton;

    new-instance v1, Ljoa/zipper/editor/Main$s0;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/Main$s0;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v0, p0, Ljoa/zipper/editor/Main;->e:Landroid/widget/ImageButton;

    new-instance v1, Ljoa/zipper/editor/Main$b1;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/Main$b1;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object v0, p0, Ljoa/zipper/editor/Main;->f:Landroid/widget/CheckedTextView;

    new-instance v1, Ljoa/zipper/editor/Main$m1;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/Main$m1;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckedTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    iget-object v0, p0, Ljoa/zipper/editor/Main;->g:Landroid/widget/ImageButton;

    new-instance v1, Ljoa/zipper/editor/Main$r1;

    invoke-direct {v1, p0}, Ljoa/zipper/editor/Main$r1;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 78
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setHomeButtonEnabled(Z)V

    .line 79
    iget-object v0, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    const v4, 0x7f0800ff

    const v5, 0x800003

    invoke-virtual {v0, v4, v5}, Landroidx/drawerlayout/widget/DrawerLayout;->setDrawerShadow(II)V

    .line 80
    new-instance v0, Ljoa/zipper/editor/Main$s1;

    iget-object v9, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    const v10, 0x7f0e0060

    const v11, 0x7f0e005f

    move-object v6, v0

    move-object v7, p0

    move-object v8, p0

    invoke-direct/range {v6 .. v11}, Ljoa/zipper/editor/Main$s1;-><init>(Ljoa/zipper/editor/Main;Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;II)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->q:Landroidx/appcompat/app/ActionBarDrawerToggle;

    .line 81
    iget-object v4, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v4, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->setDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    .line 82
    iget-object v0, p0, Ljoa/zipper/editor/Main;->n:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v4, Ljoa/zipper/editor/Main$t1;

    invoke-direct {v4, p0}, Ljoa/zipper/editor/Main$t1;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v0, v4}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 83
    iget-object v0, p0, Ljoa/zipper/editor/Main;->n:Landroid/widget/ListView;

    new-instance v4, Ljoa/zipper/editor/Main$a;

    invoke-direct {v4, p0}, Ljoa/zipper/editor/Main$a;-><init>(Ljoa/zipper/editor/Main;)V

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 84
    new-instance v0, Ljoa/zipper/editor/Main$u1;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$u1;-><init>(Ljoa/zipper/editor/Main;)V

    iput-object v0, p0, Ljoa/zipper/editor/Main;->r:Ljoa/zipper/editor/Main$u1;

    .line 85
    iget-object v4, p0, Ljoa/zipper/editor/Main;->n:Landroid/widget/ListView;

    invoke-virtual {v4, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 86
    invoke-static {p0}, Landroidx/lifecycle/ViewModelProviders;->of(Landroidx/fragment/app/FragmentActivity;)Landroidx/lifecycle/ViewModelProvider;

    move-result-object v0

    const-class v4, Ljoa/zipper/editor/q/a;

    invoke-virtual {v0, v4}, Landroidx/lifecycle/ViewModelProvider;->get(Ljava/lang/Class;)Landroidx/lifecycle/ViewModel;

    move-result-object v0

    check-cast v0, Ljoa/zipper/editor/q/a;

    iput-object v0, p0, Ljoa/zipper/editor/Main;->l0:Ljoa/zipper/editor/q/a;

    .line 87
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->w()V

    .line 88
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->m()V

    .line 89
    iget-object v0, p0, Ljoa/zipper/editor/Main;->o0:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 90
    invoke-direct {p0, v2}, Ljoa/zipper/editor/Main;->a(Z)V

    .line 91
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    const v4, 0x7f080199

    .line 92
    invoke-virtual {v0, v4}, Landroidx/appcompat/app/ActionBar;->setIcon(I)V

    .line 93
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_30c

    const-string v4, "extra_no_advertise"

    .line 94
    invoke-virtual {v0, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_30c

    .line 95
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ljoa/zipper/editor/Main;->Z:Z

    .line 96
    :cond_30c
    iget-boolean v0, p0, Ljoa/zipper/editor/Main;->Z:Z

    if-nez v0, :cond_313

    .line 97
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->p()V

    .line 98
    :cond_313
    iput-boolean v1, p0, Ljoa/zipper/editor/Main;->Z:Z

    if-eqz v1, :cond_321

    const v0, 0x7f09001b

    .line 99
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 100
    :cond_321
    invoke-virtual {p0}, Ljoa/zipper/editor/PermissionBaseActivity;->b()Z

    move-result v0

    if-eqz v0, :cond_32b

    .line 101
    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Landroid/os/Bundle;)V

    goto :goto_349

    :cond_32b
    const p1, 0x7f0e00ed

    .line 102
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 103
    sget-object p1, Ljoa/zipper/editor/AbcTextEditor;->d:Ljoa/zipper/editor/AbcTextEditor;

    invoke-virtual {p1}, Ljoa/zipper/editor/AbcTextEditor;->a()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Ljoa/zipper/editor/Main$b;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/Main$b;-><init>(Ljoa/zipper/editor/Main;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 104
    :goto_349
    invoke-static {p0}, Ljoa/zipper/editor/v/a;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 4

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main;->h0:Landroid/view/Menu;

    .line 2
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 3
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->s()Z

    move-result v0

    if-eqz v0, :cond_34

    const v0, 0x7f0900b5

    .line 4
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x7f0800d2

    .line 5
    invoke-direct {p0, v0, v1}, Ljoa/zipper/editor/Main;->a(Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    move-result-object v1

    .line 6
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setActionView(Landroid/view/View;)Landroid/view/MenuItem;

    const v0, 0x7f0900bc

    .line 7
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x7f0800d3

    .line 8
    invoke-direct {p0, v0, v1}, Ljoa/zipper/editor/Main;->a(Landroid/view/MenuItem;I)Ljoa/zipper/editor/control/autorepeat/AutoRepeatImageView;

    move-result-object v1

    .line 9
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setActionView(Landroid/view/View;)Landroid/view/MenuItem;

    :cond_34
    const v0, 0x7f0900c1

    .line 10
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    .line 11
    invoke-direct {p0, v0, p1}, Ljoa/zipper/editor/Main;->a(Landroid/view/MenuItem;Landroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .registers 3

    .line 1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 2
    invoke-static {p0}, Ljoa/zipper/editor/v/a;->b(Ljava/lang/Object;)V

    .line 3
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Ljoa/zipper/editor/Main;->B0:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_19

    .line 5
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    .line 7
    :cond_19
    iget-object v0, p0, Ljoa/zipper/editor/Main;->P:Ljoa/zipper/editor/task/OpenInputStreamTask;

    if-eqz v0, :cond_20

    .line 8
    invoke-virtual {v0}, Ljoa/zipper/editor/task/OpenInputStreamTask;->a()V

    :cond_20
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 8

    const/4 v0, 0x4

    if-ne p1, v0, :cond_86

    .line 1
    iget-object p1, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object p2, p0, Ljoa/zipper/editor/Main;->o:Landroid/view/ViewGroup;

    invoke-virtual {p1, p2}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(Landroid/view/View;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_16

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v0, p0, Ljoa/zipper/editor/Main;->o:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    return p2

    .line 3
    :cond_16
    iget-object p1, p0, Ljoa/zipper/editor/Main;->g0:Landroidx/appcompat/view/ActionMode;

    if-eqz p1, :cond_21

    .line 4
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->finish()V

    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, Ljoa/zipper/editor/Main;->g0:Landroidx/appcompat/view/ActionMode;

    return p2

    .line 6
    :cond_21
    iget-object p1, p0, Ljoa/zipper/editor/Main;->b:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2f

    .line 7
    iget-object p1, p0, Ljoa/zipper/editor/Main;->g:Landroid/widget/ImageButton;

    invoke-virtual {p1}, Landroid/widget/ImageButton;->performClick()Z

    return p2

    .line 8
    :cond_2f
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->k()Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    const v0, 0x1020029

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/TextView;->onTextContextMenuItem(I)Z

    return p2

    .line 10
    :cond_3e
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/EditText;->isChanged()Z

    move-result p1

    if-eqz p1, :cond_52

    .line 11
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->D()V

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/Main;->m0:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Ljoa/zipper/editor/Main;->a(Ljava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_85

    return p2

    .line 13
    :cond_52
    iget-boolean p1, p0, Ljoa/zipper/editor/Main;->a0:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_6d

    iget-wide v1, p0, Ljoa/zipper/editor/Main;->b0:J

    const-wide/16 v3, 0x7d0

    add-long/2addr v1, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long p1, v1, v3

    if-lez p1, :cond_6d

    .line 14
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->D()V

    .line 15
    iget-object p1, p0, Ljoa/zipper/editor/Main;->m0:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_6f

    .line 16
    :cond_6d
    iput-boolean v0, p0, Ljoa/zipper/editor/Main;->a0:Z

    .line 17
    :goto_6f
    iget-boolean p1, p0, Ljoa/zipper/editor/Main;->a0:Z

    if-nez p1, :cond_85

    .line 18
    iput-boolean p2, p0, Ljoa/zipper/editor/Main;->a0:Z

    const p1, 0x7f0e00fa

    .line 19
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljoa/zipper/editor/Main;->b0:J

    :cond_85
    return p2

    .line 22
    :cond_86
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_6

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/Main;->a0:Z

    :cond_6
    const/16 v0, 0x54

    if-ne p1, v0, :cond_11

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/Main;->x0:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x1

    return p1

    .line 3
    :cond_11
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onLowMemory()V
    .registers 1

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onLowMemory()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 4

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onNewIntent(Landroid/content/Intent;)V

    if-eqz p1, :cond_14

    const-string v0, "extra_no_advertise"

    .line 2
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x0

    .line 3
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ljoa/zipper/editor/Main;->Z:Z

    .line 4
    :cond_14
    iget-boolean v0, p0, Ljoa/zipper/editor/Main;->Z:Z

    if-eqz v0, :cond_24

    const v0, 0x7f09001b

    .line 5
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_24
    const/4 v0, 0x1

    .line 6
    invoke-direct {p0, p1, v0}, Ljoa/zipper/editor/Main;->a(Landroid/content/Intent;Z)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 7

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Ljoa/zipper/editor/Main;->a0:Z

    .line 2
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v1, 0x1

    const v2, 0x102002c

    if-ne p1, v2, :cond_2a

    .line 3
    iget-object p1, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v0, p0, Ljoa/zipper/editor/Main;->o:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 4
    iget-object p1, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v0, p0, Ljoa/zipper/editor/Main;->o:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    goto :goto_29

    .line 5
    :cond_1f
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->r()V

    .line 6
    iget-object p1, p0, Ljoa/zipper/editor/Main;->m:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v0, p0, Ljoa/zipper/editor/Main;->o:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(Landroid/view/View;)V

    :goto_29
    return v1

    :cond_2a
    const v2, 0x7f0900bb

    if-ne p1, v2, :cond_33

    .line 7
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->z()V

    return v1

    :cond_33
    const v2, 0x7f0900b8

    if-ne p1, v2, :cond_3c

    .line 8
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->y()V

    return v1

    :cond_3c
    const v2, 0x7f0900c6

    if-ne p1, v2, :cond_47

    .line 9
    iget-object p1, p0, Ljoa/zipper/editor/Main;->x0:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v1

    :cond_47
    const v2, 0x7f0900c2

    if-ne p1, v2, :cond_57

    .line 10
    new-instance p1, Landroid/content/Intent;

    const-class v0, Ljoa/zipper/editor/SettingsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 11
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return v1

    :cond_57
    const v2, 0x7f0900b7

    if-ne p1, v2, :cond_62

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/Main;->w0:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v1

    :cond_62
    const v2, 0x7f0900c9

    const/4 v3, 0x5

    if-ne p1, v2, :cond_73

    .line 13
    new-instance p1, Landroid/content/Intent;

    const-class v0, Ljoa/zipper/editor/ToolbarLocChangeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 14
    invoke-virtual {p0, p1, v3}, Landroidx/fragment/app/FragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return v1

    :cond_73
    const v2, 0x7f0900ca

    if-ne p1, v2, :cond_7c

    .line 15
    invoke-static {p0}, Lj/b/a/d/g;->a(Landroid/content/Context;)V

    return v1

    :cond_7c
    const v2, 0x7f0900be

    if-ne p1, v2, :cond_8e

    const p1, 0x7f0e0029

    .line 16
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Version: 1.6.2"

    invoke-static {p0, p1, v0}, Lj/b/a/d/g;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_8e
    const v2, 0x7f0900ba

    if-ne p1, v2, :cond_a4

    .line 17
    new-instance p1, Ljoa/zipper/editor/control/EmoticonDialog;

    invoke-direct {p1, p0}, Ljoa/zipper/editor/control/EmoticonDialog;-><init>(Landroid/content/Context;)V

    const-string v0, "Emoticon"

    .line 18
    invoke-virtual {p1, v0}, Ljoa/zipper/editor/control/EmoticonDialog;->a(Ljava/lang/String;)Ljoa/zipper/editor/control/EmoticonDialog;

    .line 19
    invoke-virtual {p1, v1}, Ljoa/zipper/editor/control/EmoticonDialog;->a(Z)Ljoa/zipper/editor/control/EmoticonDialog;

    .line 20
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return v1

    :cond_a4
    const v2, 0x7f0900c7

    if-ne p1, v2, :cond_af

    .line 21
    iget-object p1, p0, Ljoa/zipper/editor/Main;->B:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->performClick()Z

    return v1

    :cond_af
    const v2, 0x7f0900b6

    if-ne p1, v2, :cond_ba

    .line 22
    iget-object p1, p0, Ljoa/zipper/editor/Main;->D:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->performClick()Z

    return v1

    :cond_ba
    const v2, 0x7f0900bc

    if-ne p1, v2, :cond_cf

    .line 23
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->k()Z

    move-result p1

    if-eqz p1, :cond_ca

    .line 24
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->A()V

    goto/16 :goto_1d4

    .line 25
    :cond_ca
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->u()V

    goto/16 :goto_1d4

    :cond_cf
    const v2, 0x7f0900b5

    if-ne p1, v2, :cond_e4

    .line 26
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->k()Z

    move-result p1

    if-eqz p1, :cond_df

    .line 27
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->A()V

    goto/16 :goto_1d4

    .line 28
    :cond_df
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->t()V

    goto/16 :goto_1d4

    :cond_e4
    const v2, 0x7f0900c3

    if-ne p1, v2, :cond_131

    .line 29
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/EditText;->isReadOnlyMode()Z

    move-result p1

    const-string v3, "READ_ONLY_MODE"

    if-eqz p1, :cond_113

    .line 30
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/EditText;->setWriteable()V

    .line 31
    iget-object p1, p0, Ljoa/zipper/editor/Main;->l:Landroid/widget/ImageView;

    const/16 v4, 0x8

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 32
    iget-object p1, p0, Ljoa/zipper/editor/Main;->h0:Landroid/view/Menu;

    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    if-eqz p1, :cond_10a

    .line 33
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 34
    :cond_10a
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object p1

    invoke-virtual {p1, v3, v0}, Lj/b/a/c/a;->b(Ljava/lang/String;Z)V

    goto/16 :goto_1d4

    .line 35
    :cond_113
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/EditText;->setReadOnly()V

    .line 36
    iget-object p1, p0, Ljoa/zipper/editor/Main;->l:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 37
    iget-object p1, p0, Ljoa/zipper/editor/Main;->h0:Landroid/view/Menu;

    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    if-eqz p1, :cond_128

    .line 38
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 39
    :cond_128
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object p1

    invoke-virtual {p1, v3, v1}, Lj/b/a/c/a;->b(Ljava/lang/String;Z)V

    goto/16 :goto_1d4

    :cond_131
    const v2, 0x7f0900c8

    if-ne p1, v2, :cond_185

    .line 40
    sget-object p1, Ljoa/zipper/editor/q/g;->b:Ljoa/zipper/editor/q/g;

    invoke-virtual {p1}, Ljoa/zipper/editor/q/g;->a()Z

    move-result p1

    xor-int/2addr p1, v1

    .line 41
    sget-object v2, Ljoa/zipper/editor/q/g;->b:Ljoa/zipper/editor/q/g;

    invoke-virtual {v2, p1}, Ljoa/zipper/editor/q/g;->a(Z)V

    if-eqz p1, :cond_1d4

    new-array p1, v3, [Ljava/lang/Object;

    const v2, 0x7f0e006d

    .line 42
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    const v0, 0x7f0e006c

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v1

    const/4 v0, 0x2

    const v2, 0x7f0e00d6

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    const/4 v0, 0x3

    const v2, 0x7f0e0109

    .line 43
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    const/4 v0, 0x4

    const v2, 0x7f0e0108

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    const-string v0, "Ctrl+S=%s\nCtrl+O=%s\nCtrl+N=%s...\n\nVolume Up=%s\u25b2\nVolume Down=%s\u25bc\n\n"

    .line 44
    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 45
    new-instance v0, Ljoa/zipper/editor/control/b;

    invoke-direct {v0, p0}, Ljoa/zipper/editor/control/b;-><init>(Landroid/content/Context;)V

    .line 46
    invoke-virtual {v0, p1}, Ljoa/zipper/editor/control/b;->a(Ljava/lang/String;)V

    goto :goto_1d4

    :cond_185
    const v2, 0x7f0900c1

    if-ne p1, v2, :cond_1d4

    .line 47
    iget-object p1, p0, Ljoa/zipper/editor/Main;->s:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_1d4

    .line 48
    iget-object p1, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    if-eqz p1, :cond_1be

    invoke-interface {p1}, Landroid/view/MenuItem;->getActionView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1be

    .line 49
    iget-object p1, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    invoke-interface {p1}, Landroid/view/MenuItem;->getActionView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object p1

    if-eqz p1, :cond_1b5

    .line 50
    iget-object p1, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    invoke-interface {p1}, Landroid/view/MenuItem;->getActionView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/animation/Animation;->cancel()V

    .line 51
    :cond_1b5
    iget-object p1, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    invoke-interface {p1}, Landroid/view/MenuItem;->getActionView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    .line 52
    :cond_1be
    iget-object p1, p0, Ljoa/zipper/editor/Main;->s:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 53
    iget-object p1, p0, Ljoa/zipper/editor/Main;->t:Landroid/view/ViewGroup;

    invoke-static {p1}, Ljoa/zipper/editor/v/e;->a(Landroid/view/ViewGroup;)V

    .line 54
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->invalidateOptionsMenu()V

    .line 55
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object p1

    const-string v2, "TOOLBAR_HIDE"

    invoke-virtual {p1, v2, v0}, Lj/b/a/c/a;->b(Ljava/lang/String;Z)V

    :cond_1d4
    :goto_1d4
    return v1
.end method

.method protected onPause()V
    .registers 1

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    .line 2
    invoke-direct {p0}, Ljoa/zipper/editor/Main;->D()V

    return-void
.end method

.method protected onPostCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onPostCreate(Landroid/os/Bundle;)V

    .line 2
    iget-object p1, p0, Ljoa/zipper/editor/Main;->q:Landroidx/appcompat/app/ActionBarDrawerToggle;

    invoke-virtual {p1}, Landroidx/appcompat/app/ActionBarDrawerToggle;->syncState()V

    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .registers 10

    const v0, 0x7f0900b7

    .line 1
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 2
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_d
    const v0, 0x7f0900c3

    .line 3
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/16 v2, 0x21

    const-string v3, "  "

    const/4 v4, 0x1

    if-eqz v0, :cond_57

    .line 4
    invoke-static {}, Lj/b/a/c/a;->a()Lj/b/a/c/a;

    move-result-object v5

    const-string v6, "READ_ONLY_MODE"

    invoke-virtual {v5, v6, v1}, Lj/b/a/c/a;->a(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2b

    .line 5
    invoke-interface {v0, v4}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto :goto_2e

    .line 6
    :cond_2b
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 7
    :goto_2e
    new-instance v5, Ljoa/zipper/editor/control/a;

    const v6, 0x7f080128

    invoke-direct {v5, p0, v6}, Ljoa/zipper/editor/control/a;-><init>(Landroid/content/Context;I)V

    .line 8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 9
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v7, 0x7f0e00e3

    .line 10
    invoke-virtual {p0, v7}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    new-instance v7, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 12
    invoke-virtual {v7, v5, v1, v4, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 13
    invoke-interface {v0, v7}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    :cond_57
    const v0, 0x7f0900c8

    .line 14
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_92

    .line 15
    sget-object v5, Ljoa/zipper/editor/q/g;->b:Ljoa/zipper/editor/q/g;

    invoke-virtual {v5}, Ljoa/zipper/editor/q/g;->a()Z

    move-result v5

    .line 16
    invoke-interface {v0, v5}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 17
    new-instance v5, Ljoa/zipper/editor/control/a;

    const v6, 0x7f080125

    invoke-direct {v5, p0, v6}, Ljoa/zipper/editor/control/a;-><init>(Landroid/content/Context;I)V

    .line 18
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f0e00e8

    .line 20
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 22
    invoke-virtual {v3, v5, v1, v4, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 23
    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 24
    :cond_92
    iget-object v0, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    if-eqz v0, :cond_a9

    .line 25
    iget-object v0, p0, Ljoa/zipper/editor/Main;->s:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_a4

    .line 26
    iget-object v0, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_a9

    .line 27
    :cond_a4
    iget-object v0, p0, Ljoa/zipper/editor/Main;->K:Landroid/view/MenuItem;

    invoke-interface {v0, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 28
    :cond_a9
    :goto_a9
    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 1
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_8

    :catch_4
    move-exception v0

    .line 2
    invoke-static {v0}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 3
    :goto_8
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 4
    :cond_13
    :try_start_13
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const-string v1, "filename"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const-string v1, "charset"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    .line 6
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const-string v1, "linebreak"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Ljoa/zipper/editor/q/d;->c:I

    .line 7
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    const-string v1, "changed"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, v0, Ljoa/zipper/editor/q/d;->d:Z

    .line 8
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-boolean v0, v0, Ljoa/zipper/editor/q/d;->d:Z

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/EditText;->setChanged(Z)V
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_44} :catch_45

    goto :goto_49

    :catch_45
    move-exception p1

    .line 9
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 10
    :goto_49
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_59

    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p1}, Ljoa/zipper/editor/text/TextView;->length()I

    move-result p1

    if-nez p1, :cond_86

    .line 11
    :cond_59
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->g()Ljoa/zipper/editor/q/a;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/q/a;->a()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_86

    .line 12
    iget-object p1, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->g()Ljoa/zipper/editor/q/a;

    move-result-object v0

    invoke-virtual {v0}, Ljoa/zipper/editor/q/a;->a()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Ljoa/zipper/editor/text/EditText;->setText2(Ljava/lang/CharSequence;)V

    .line 13
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->g()Ljoa/zipper/editor/q/a;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/q/a;->a()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_86
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 2
    invoke-static {p0}, Lj/b/a/d/d;->a(Landroid/content/Context;)Z

    move-result v0

    sput-boolean v0, Ljoa/zipper/editor/Main;->C0:Z

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 1
    iget-object v0, p0, Ljoa/zipper/editor/Main;->j0:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 2
    :cond_b
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v0, v0, Ljoa/zipper/editor/q/d;->a:Ljava/lang/String;

    const-string v1, "filename"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget-object v0, v0, Ljoa/zipper/editor/q/d;->b:Ljava/lang/String;

    const-string v1, "charset"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Ljoa/zipper/editor/Main;->U:Ljoa/zipper/editor/q/d;

    iget v0, v0, Ljoa/zipper/editor/q/d;->c:I

    const-string v1, "linebreak"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 5
    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EditText;->isChanged()Z

    move-result v0

    const-string v1, "changed"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 6
    :try_start_31
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_34} :catch_35

    goto :goto_39

    :catch_35
    move-exception p1

    .line 7
    invoke-static {p1}, Ljoa/zipper/editor/v/c;->a(Ljava/lang/Throwable;)V

    .line 8
    :goto_39
    invoke-virtual {p0}, Ljoa/zipper/editor/Main;->g()Ljoa/zipper/editor/q/a;

    move-result-object p1

    invoke-virtual {p1}, Ljoa/zipper/editor/q/a;->a()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    iget-object v0, p0, Ljoa/zipper/editor/Main;->a:Ljoa/zipper/editor/text/EditText;

    invoke-virtual {v0}, Ljoa/zipper/editor/text/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .registers 3

    .line 1
    iput-object p1, p0, Ljoa/zipper/editor/Main;->e0:Ljava/lang/CharSequence;

    iput-object p1, p0, Ljoa/zipper/editor/Main;->f0:Ljava/lang/CharSequence;

    .line 2
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    iget-object v0, p0, Ljoa/zipper/editor/Main;->f0:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method
