.class Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2$2;
.super Ljava/lang/Object;
.source "UlyamaSaid_Actitvity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;)V
    .locals 0

    .line 113
    iput-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2$2;->this$1:Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 116
    iget-object v0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2$2;->this$1:Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;

    iget-object v0, v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;->val$ivRefresh:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
