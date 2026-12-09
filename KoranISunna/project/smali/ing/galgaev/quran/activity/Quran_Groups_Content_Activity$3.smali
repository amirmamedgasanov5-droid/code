.class Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$3;
.super Ljava/lang/Object;
.source "Quran_Groups_Content_Activity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->changeVisualCounter(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

.field final synthetic val$posElement:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;I)V
    .locals 0

    .line 513
    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$3;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    iput p2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$3;->val$posElement:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 517
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$3;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->curentFragment:Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    iget v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$3;->val$posElement:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->setCounter(I)V

    return-void
.end method
