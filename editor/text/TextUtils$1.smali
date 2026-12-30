.class final Ljoa/zipper/editor/text/TextUtils$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljoa/zipper/editor/text/TextUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Ljava/lang/CharSequence;
    .registers 5

    .line 2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    .line 3
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 4
    :cond_c
    new-instance v0, Landroid/text/SpannableString;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 5
    :goto_15
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-nez v1, :cond_1c

    return-object v0

    :cond_1c
    packed-switch v1, :pswitch_data_d6

    .line 6
    :pswitch_1f
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bogus span encoding "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 7
    :pswitch_36
    new-instance v1, Landroid/text/Annotation;

    invoke-direct {v1, p1}, Landroid/text/Annotation;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 8
    :pswitch_3f
    new-instance v1, Ljoa/zipper/editor/text/style/TextAppearanceSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/TextAppearanceSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 9
    :pswitch_48
    new-instance v1, Ljoa/zipper/editor/text/style/SubscriptSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/SubscriptSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 10
    :pswitch_51
    new-instance v1, Ljoa/zipper/editor/text/style/SuperscriptSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/SuperscriptSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 11
    :pswitch_5a
    new-instance v1, Ljoa/zipper/editor/text/style/TypefaceSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/TypefaceSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 12
    :pswitch_63
    new-instance v1, Ljoa/zipper/editor/text/style/BackgroundColorSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/BackgroundColorSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 13
    :pswitch_6c
    new-instance v1, Ljoa/zipper/editor/text/style/URLSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/URLSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 14
    :pswitch_75
    new-instance v1, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/LeadingMarginSpan$Standard;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 15
    :pswitch_7e
    new-instance v1, Ljoa/zipper/editor/text/style/QuoteSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/QuoteSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 16
    :pswitch_87
    new-instance v1, Ljoa/zipper/editor/text/style/BulletSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/BulletSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto :goto_15

    .line 17
    :pswitch_90
    new-instance v1, Ljoa/zipper/editor/text/style/StyleSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/StyleSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto/16 :goto_15

    .line 18
    :pswitch_9a
    new-instance v1, Ljoa/zipper/editor/text/style/UnderlineSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/UnderlineSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto/16 :goto_15

    .line 19
    :pswitch_a4
    new-instance v1, Ljoa/zipper/editor/text/style/StrikethroughSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/StrikethroughSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto/16 :goto_15

    .line 20
    :pswitch_ae
    new-instance v1, Ljoa/zipper/editor/text/style/ScaleXSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/ScaleXSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto/16 :goto_15

    .line 21
    :pswitch_b8
    new-instance v1, Ljoa/zipper/editor/text/style/RelativeSizeSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/RelativeSizeSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto/16 :goto_15

    .line 22
    :pswitch_c2
    new-instance v1, Ljoa/zipper/editor/text/style/ForegroundColorSpan;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/ForegroundColorSpan;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto/16 :goto_15

    .line 23
    :pswitch_cc
    new-instance v1, Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;

    invoke-direct {v1, p1}, Ljoa/zipper/editor/text/style/AlignmentSpan$Standard;-><init>(Landroid/os/Parcel;)V

    invoke-static {p1, v0, v1}, Ljoa/zipper/editor/text/TextUtils;->a(Landroid/os/Parcel;Landroid/text/Spannable;Ljava/lang/Object;)V

    goto/16 :goto_15

    :pswitch_data_d6
    .packed-switch 0x1
        :pswitch_cc
        :pswitch_c2
        :pswitch_b8
        :pswitch_ae
        :pswitch_a4
        :pswitch_9a
        :pswitch_90
        :pswitch_87
        :pswitch_7e
        :pswitch_75
        :pswitch_6c
        :pswitch_63
        :pswitch_5a
        :pswitch_51
        :pswitch_48
        :pswitch_1f
        :pswitch_3f
        :pswitch_36
    .end packed-switch
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextUtils$1;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Ljava/lang/CharSequence;
    .registers 2

    .line 2
    new-array p1, p1, [Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Ljoa/zipper/editor/text/TextUtils$1;->newArray(I)[Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method
