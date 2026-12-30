.class Ljoa/zipper/editor/control/FileOpenDialog$j$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljoa/zipper/editor/control/FileOpenDialog$j;->a([Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lj/b/a/a/b;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljoa/zipper/editor/control/FileOpenDialog$j;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lj/b/a/a/b;Lj/b/a/a/b;)I
    .registers 3

    .line 1
    iget-object p1, p1, Lj/b/a/a/b;->b:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lj/b/a/a/b;->b:Ljava/io/File;

    .line 2
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    .line 3
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Lj/b/a/a/b;

    check-cast p2, Lj/b/a/a/b;

    invoke-virtual {p0, p1, p2}, Ljoa/zipper/editor/control/FileOpenDialog$j$a;->a(Lj/b/a/a/b;Lj/b/a/a/b;)I

    move-result p1

    return p1
.end method
