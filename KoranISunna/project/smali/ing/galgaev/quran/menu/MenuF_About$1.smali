.class Ling/galgaev/quran/menu/MenuF_About$1;
.super Ljava/lang/Object;
.source "MenuF_About.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_About;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_About;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_About;)V
    .locals 0

    .line 49
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$1;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 1

    .line 52
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$1;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_About;->TAG:Ljava/lang/String;

    const-string v0, "\u041d\u0430\u0436\u0430\u043b\u0438 \u043d\u0430  "

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$1;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_About;->access$000(Ling/galgaev/quran/menu/MenuF_About;)V

    const/4 p1, 0x1

    return p1
.end method
