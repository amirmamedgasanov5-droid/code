.class Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;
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

    .line 1168
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1172
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1500(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 1173
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->waiting()V

    return-void

    .line 1177
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$108(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    .line 1180
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result p1

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->kol_ayatov:[I

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$700(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget v0, v0, v1

    if-le p1, v0, :cond_1

    .line 1181
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1, v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$102(Ling/galgaev/quran/common/PlayQuran_Visual_Original;I)I

    .line 1184
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    iget-boolean p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz p1, :cond_2

    .line 1185
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$1700(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    goto :goto_0

    .line 1187
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-virtual {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseMP()V

    .line 1188
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual_Original;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    :goto_0
    return-void
.end method
