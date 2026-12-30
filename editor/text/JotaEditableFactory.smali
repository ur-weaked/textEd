.class public Ljoa/zipper/editor/text/JotaEditableFactory;
.super Landroid/text/Editable$Factory;
.source "SourceFile"


# static fields
.field private static a:Landroid/text/Editable$Factory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljoa/zipper/editor/text/JotaEditableFactory;

    invoke-direct {v0}, Ljoa/zipper/editor/text/JotaEditableFactory;-><init>()V

    sput-object v0, Ljoa/zipper/editor/text/JotaEditableFactory;->a:Landroid/text/Editable$Factory;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Landroid/text/Editable$Factory;-><init>()V

    return-void
.end method

.method public static getInstance()Landroid/text/Editable$Factory;
    .registers 1

    .line 1
    sget-object v0, Ljoa/zipper/editor/text/JotaEditableFactory;->a:Landroid/text/Editable$Factory;

    return-object v0
.end method


# virtual methods
.method public newEditable(Ljava/lang/CharSequence;)Landroid/text/Editable;
    .registers 3

    .line 1
    instance-of v0, p1, Ljoa/zipper/editor/text/SpannableStringBuilder;

    if-eqz v0, :cond_7

    .line 2
    check-cast p1, Landroid/text/Editable;

    return-object p1

    .line 3
    :cond_7
    new-instance v0, Ljoa/zipper/editor/text/SpannableStringBuilder;

    invoke-direct {v0, p1}, Ljoa/zipper/editor/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    return-object v0
.end method
