.class Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$2;
.super Ljava/lang/Object;
.source "QuranSearchAdapteRecyle.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 103
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$2;->val$this$0:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 106
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->access$000(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;)Ling/galgaev/quran/intrface/MyAdapterClickListner;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->getAdapterPosition()I

    move-result v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Ling/galgaev/quran/intrface/MyAdapterClickListner;->longClick(ILandroid/view/View;)V

    const/4 p1, 0x0

    return p1
.end method
