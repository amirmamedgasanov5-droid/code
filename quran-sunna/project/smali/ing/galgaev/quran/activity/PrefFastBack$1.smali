.class Ling/galgaev/quran/activity/PrefFastBack$1;
.super Ljava/lang/Object;
.source "PrefFastBack.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/PrefFastBack;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/PrefFastBack;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/PrefFastBack;)V
    .locals 0

    .line 142
    iput-object p1, p0, Ling/galgaev/quran/activity/PrefFastBack$1;->this$0:Ling/galgaev/quran/activity/PrefFastBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 147
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastBack$1;->this$0:Ling/galgaev/quran/activity/PrefFastBack;

    invoke-static {p1}, Ling/galgaev/quran/activity/PrefFastBack;->access$000(Ling/galgaev/quran/activity/PrefFastBack;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 148
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastBack$1;->this$0:Ling/galgaev/quran/activity/PrefFastBack;

    invoke-static {p1}, Ling/galgaev/quran/activity/PrefFastBack;->access$100(Ling/galgaev/quran/activity/PrefFastBack;)Ling/galgaev/quran/common/ThemeFontsConfig;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    .line 149
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastBack$1;->this$0:Ling/galgaev/quran/activity/PrefFastBack;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ling/galgaev/quran/activity/PrefFastBack;->access$002(Ling/galgaev/quran/activity/PrefFastBack;Z)Z

    :cond_0
    const-string p1, "myLogs"

    const-string p2, "prefBackSimple setOnItemSelectedListener "

    .line 151
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefFastBack$1;->this$0:Ling/galgaev/quran/activity/PrefFastBack;

    iget-object p1, p1, Ling/galgaev/quran/activity/PrefFastBack;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 154
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastBack$1;->this$0:Ling/galgaev/quran/activity/PrefFastBack;

    iget-boolean p2, p2, Ling/galgaev/quran/activity/PrefFastBack;->isDefault_back_mode:Z

    const-string p4, "fon_listmix"

    if-eqz p2, :cond_1

    .line 155
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "back_"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p4, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 157
    :cond_1
    iget-object p2, p0, Ling/galgaev/quran/activity/PrefFastBack$1;->this$0:Ling/galgaev/quran/activity/PrefFastBack;

    iget-object p2, p2, Ling/galgaev/quran/activity/PrefFastBack;->ninePatchArray:[Ljava/lang/String;

    aget-object p2, p2, p3

    invoke-interface {p1, p4, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 159
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
