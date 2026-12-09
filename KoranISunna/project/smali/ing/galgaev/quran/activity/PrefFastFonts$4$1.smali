.class Ling/galgaev/quran/activity/PrefFastFonts$4$1;
.super Ljava/lang/Object;
.source "PrefFastFonts.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/PrefFastFonts$4;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/activity/PrefFastFonts$4;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/PrefFastFonts$4;)V
    .locals 0

    .line 361
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$4$1;->this$1:Ling/galgaev/quran/activity/PrefFastFonts$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 364
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$4$1;->this$1:Ling/galgaev/quran/activity/PrefFastFonts$4;

    iget-object p1, p1, Ling/galgaev/quran/activity/PrefFastFonts$4;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, p0, Ling/galgaev/quran/activity/PrefFastFonts$4$1;->this$1:Ling/galgaev/quran/activity/PrefFastFonts$4;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts$4;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    iget-object v0, v0, Ling/galgaev/quran/activity/PrefFastFonts;->prishol_Ot:Ljava/lang/String;

    iget-object v1, p0, Ling/galgaev/quran/activity/PrefFastFonts$4$1;->this$1:Ling/galgaev/quran/activity/PrefFastFonts$4;

    iget-object v1, v1, Ling/galgaev/quran/activity/PrefFastFonts$4;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-static {v1}, Ling/galgaev/quran/activity/PrefFastFonts;->access$000(Ling/galgaev/quran/activity/PrefFastFonts;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/activity/PrefFastFonts;->startUserColorSelect(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastFonts$4$1;->this$1:Ling/galgaev/quran/activity/PrefFastFonts$4;

    iget-object p1, p1, Ling/galgaev/quran/activity/PrefFastFonts$4;->this$0:Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/PrefFastFonts;->finish()V

    return-void
.end method
