.class Ling/galgaev/quran/activity/JuzeExt$1;
.super Ljava/lang/Object;
.source "JuzeExt.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/JuzeExt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/JuzeExt;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/JuzeExt;)V
    .locals 0

    .line 142
    iput-object p1, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 4

    const/4 p1, 0x0

    const/4 p2, 0x1

    if-nez p4, :cond_0

    const/4 p5, 0x1

    goto :goto_0

    :cond_0
    const/4 p5, 0x0

    :goto_0
    const/4 p6, 0x5

    if-ne p4, p6, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    or-int/2addr p5, v0

    const-string v0, "ing.galgaev.quran"

    const-string v1, "array"

    if-eqz p5, :cond_3

    const/4 p5, 0x2

    if-ne p4, p6, :cond_2

    const/4 p4, 0x2

    goto :goto_2

    :cond_2
    const/4 p4, 0x1

    .line 153
    :goto_2
    iget-object p6, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p6}, Ling/galgaev/quran/activity/JuzeExt;->getResources()Landroid/content/res/Resources;

    move-result-object p6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hisb_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p3, p4

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p6, p3, v1, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    goto :goto_4

    :cond_3
    if-ge p4, p6, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 p4, p4, -0x1

    .line 165
    :goto_3
    iget-object p5, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p5}, Ling/galgaev/quran/activity/JuzeExt;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rub_"

    invoke-virtual {p6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 p3, p3, 0x8

    add-int/2addr p3, p4

    invoke-virtual {p6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p5, p3, v1, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 170
    :goto_4
    iget-object p4, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p4}, Ling/galgaev/quran/activity/JuzeExt;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p3

    .line 171
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "nomerSuri = "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p5, p3, p1

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, " nomerAya = "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p5, p3, p2

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string p5, "myLogs"

    invoke-static {p5, p4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    iget-object p4, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p4}, Ling/galgaev/quran/activity/JuzeExt;->getApplication()Landroid/app/Application;

    move-result-object p4

    check-cast p4, Ling/galgaev/quran/MyApp;

    iget-object p4, p4, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz p4, :cond_5

    .line 176
    iget-object p4, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p4}, Ling/galgaev/quran/activity/JuzeExt;->getApplication()Landroid/app/Application;

    move-result-object p4

    check-cast p4, Ling/galgaev/quran/MyApp;

    iget-object p4, p4, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    aget p5, p3, p1

    aget p2, p3, p2

    invoke-virtual {p4, p5, p2}, Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V

    goto :goto_5

    .line 180
    :cond_5
    new-instance p4, Landroid/content/Intent;

    invoke-direct {p4}, Landroid/content/Intent;-><init>()V

    .line 182
    iget-object p5, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p5}, Ling/galgaev/quran/activity/JuzeExt;->getBaseContext()Landroid/content/Context;

    move-result-object p5

    const-class p6, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p4, p5, p6}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 183
    aget p5, p3, p1

    const-string p6, "nomerSuri"

    invoke-virtual {p4, p6, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 184
    aget p3, p3, p2

    sub-int/2addr p3, p2

    const-string p2, "nomerAya"

    invoke-virtual {p4, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 185
    iget-object p2, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p2, p4}, Ling/galgaev/quran/activity/JuzeExt;->startActivity(Landroid/content/Intent;)V

    .line 188
    :goto_5
    iget-object p2, p0, Ling/galgaev/quran/activity/JuzeExt$1;->this$0:Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p2}, Ling/galgaev/quran/activity/JuzeExt;->finish()V

    return p1
.end method
