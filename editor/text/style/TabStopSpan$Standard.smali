.class public Ljoa/zipper/editor/text/style/TabStopSpan$Standard;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljoa/zipper/editor/text/style/TabStopSpan;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/style/TabStopSpan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Standard"
.end annotation


# instance fields
.field private a:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Ljoa/zipper/editor/text/style/TabStopSpan$Standard;->a:I

    return-void
.end method


# virtual methods
.method public getTabStop()I
    .registers 2

    .line 1
    iget v0, p0, Ljoa/zipper/editor/text/style/TabStopSpan$Standard;->a:I

    return v0
.end method
