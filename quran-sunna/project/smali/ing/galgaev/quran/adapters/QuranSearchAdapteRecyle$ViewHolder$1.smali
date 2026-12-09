.class Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;
.super Ljava/lang/Object;
.source "QuranSearchAdapteRecyle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

.field final synthetic val$this$0:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;)V
    .locals 0

    .line 94
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;->val$this$0:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->access$000(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;)Ling/galgaev/quran/intrface/MyAdapterClickListner;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->getAdapterPosition()I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ling/galgaev/quran/intrface/MyAdapterClickListner;->simpleClick(ILandroid/view/View;)V

    .line 98
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->access$100(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->getAdapterPosition()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const v0, 0x7f080239

    .line 99
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method
