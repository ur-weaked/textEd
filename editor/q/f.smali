.class public Ljoa/zipper/editor/q/f;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljoa/zipper/editor/q/f$a;
    }
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/io/File;

.field public d:Ljoa/zipper/editor/q/f$a;

.field public e:I


# direct methods
.method public constructor <init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Ljoa/zipper/editor/q/f;->d:Ljoa/zipper/editor/q/f$a;

    .line 3
    iput-object p2, p0, Ljoa/zipper/editor/q/f;->a:Ljava/lang/String;

    .line 4
    iput-object p3, p0, Ljoa/zipper/editor/q/f;->b:Ljava/lang/String;

    .line 5
    iput p4, p0, Ljoa/zipper/editor/q/f;->e:I

    return-void
.end method

.method public constructor <init>(Ljoa/zipper/editor/q/f$a;Ljava/lang/String;Ljava/lang/String;ILjava/io/File;)V
    .registers 6

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Ljoa/zipper/editor/q/f;->d:Ljoa/zipper/editor/q/f$a;

    .line 8
    iput-object p2, p0, Ljoa/zipper/editor/q/f;->a:Ljava/lang/String;

    .line 9
    iput-object p3, p0, Ljoa/zipper/editor/q/f;->b:Ljava/lang/String;

    .line 10
    iput p4, p0, Ljoa/zipper/editor/q/f;->e:I

    .line 11
    iput-object p5, p0, Ljoa/zipper/editor/q/f;->c:Ljava/io/File;

    return-void
.end method
