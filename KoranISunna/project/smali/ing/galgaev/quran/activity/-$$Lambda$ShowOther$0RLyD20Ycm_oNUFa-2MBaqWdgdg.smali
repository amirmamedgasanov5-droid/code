.class public final synthetic Ling/galgaev/quran/activity/-$$Lambda$ShowOther$0RLyD20Ycm_oNUFa-2MBaqWdgdg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Ling/galgaev/quran/activity/ShowOther;

.field private final synthetic f$1:Landroid/widget/PopupWindow;


# direct methods
.method public synthetic constructor <init>(Ling/galgaev/quran/activity/ShowOther;Landroid/widget/PopupWindow;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/activity/-$$Lambda$ShowOther$0RLyD20Ycm_oNUFa-2MBaqWdgdg;->f$0:Ling/galgaev/quran/activity/ShowOther;

    iput-object p2, p0, Ling/galgaev/quran/activity/-$$Lambda$ShowOther$0RLyD20Ycm_oNUFa-2MBaqWdgdg;->f$1:Landroid/widget/PopupWindow;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ling/galgaev/quran/activity/-$$Lambda$ShowOther$0RLyD20Ycm_oNUFa-2MBaqWdgdg;->f$0:Ling/galgaev/quran/activity/ShowOther;

    iget-object v1, p0, Ling/galgaev/quran/activity/-$$Lambda$ShowOther$0RLyD20Ycm_oNUFa-2MBaqWdgdg;->f$1:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/activity/ShowOther;->lambda$showQuranPagePopup$0$ShowOther(Landroid/widget/PopupWindow;Landroid/view/View;)V

    return-void
.end method
