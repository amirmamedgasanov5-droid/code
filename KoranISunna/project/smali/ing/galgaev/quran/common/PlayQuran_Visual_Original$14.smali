.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Visual_Original;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 1140
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1144
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1500(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 1145
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->waiting()V

    return-void

    .line 1150
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$110(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    .line 1152
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result p1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_2

    .line 1154
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-boolean p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz p1, :cond_1

    .line 1155
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1700(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    goto :goto_0

    .line 1159
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseMP()V

    .line 1160
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    goto :goto_0

    .line 1163
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$102(Ling/galgaev/quran/common/PlayQuran_Visual_Original;I)I

    :goto_0
    return-void
.end method
