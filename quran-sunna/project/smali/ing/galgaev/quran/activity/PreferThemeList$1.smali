.class Ling/galgaev/quran/activity/PreferThemeList$1;
.super Ljava/lang/Object;
.source "PreferThemeList.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/PreferThemeList;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/PreferThemeList;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/PreferThemeList;)V
    .locals 0

    .line 116
    iput-object p1, p0, Ling/galgaev/quran/activity/PreferThemeList$1;->this$0:Ling/galgaev/quran/activity/PreferThemeList;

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

    const-string p1, "myLogs"

    const-string p2, "prefBackSimple setOnItemSelectedListener "

    .line 119
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    iget-object p1, p0, Ling/galgaev/quran/activity/PreferThemeList$1;->this$0:Ling/galgaev/quran/activity/PreferThemeList;

    iget-object p1, p1, Ling/galgaev/quran/activity/PreferThemeList;->fontsConf:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1, p3}, Ling/galgaev/quran/common/ThemeFontsConfig;->chageTheme(I)V

    return-void
.end method
