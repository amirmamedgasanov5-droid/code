.class Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;
.super Ljava/lang/Object;
.source "UlyamaSaid_Actitvity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;

.field final synthetic val$ivRefresh:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;Landroid/widget/ImageView;)V
    .locals 0

    .line 101
    iput-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;->this$0:Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;

    iput-object p2, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;->val$ivRefresh:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 104
    iget-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;->val$ivRefresh:Landroid/widget/ImageView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 106
    iget-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;->this$0:Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;

    invoke-static {p1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->access$200(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2$1;-><init>(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 113
    iget-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;->this$0:Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;

    invoke-static {p1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->access$200(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2$2;-><init>(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;)V

    const-wide/16 v1, 0x320

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
