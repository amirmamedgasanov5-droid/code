.class Ling/galgaev/quran/download/QuranAudioDownloadFragment$1;
.super Ljava/lang/Object;
.source "QuranAudioDownloadFragment.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/download/QuranAudioDownloadFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V
    .locals 0

    .line 157
    iput-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 0

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 173
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->access$200(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V

    goto :goto_0

    .line 165
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->access$000(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V

    goto :goto_0

    .line 169
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$1;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-static {p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->access$100(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f090236
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
