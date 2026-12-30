.class public final synthetic Ljoa/zipper/editor/text/d;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljoa/zipper/editor/u/a;


# instance fields
.field private final synthetic a:Ljoa/zipper/editor/text/TextView;

.field private final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Ljoa/zipper/editor/text/TextView;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljoa/zipper/editor/text/d;->a:Ljoa/zipper/editor/text/TextView;

    iput p2, p0, Ljoa/zipper/editor/text/d;->b:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Ljoa/zipper/editor/text/d;->a:Ljoa/zipper/editor/text/TextView;

    iget v1, p0, Ljoa/zipper/editor/text/d;->b:I

    check-cast p1, Ljoa/zipper/editor/text/DynamicLayout;

    invoke-virtual {v0, v1, p1}, Ljoa/zipper/editor/text/TextView;->a(ILjoa/zipper/editor/text/DynamicLayout;)V

    return-void
.end method
