.class Ling/galgaev/quran/menu/MenuF_About$2;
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

    .line 60
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 4

    .line 68
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_About;->access$108(Ling/galgaev/quran/menu/MenuF_About;)I

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    iget-object p1, p1, Ling/galgaev/quran/menu/MenuF_About;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041d\u0430\u0436\u0430\u043b\u0438 \u0440\u0430\u0437  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-static {v1}, Ling/galgaev/quran/menu/MenuF_About;->access$100(Ling/galgaev/quran/menu/MenuF_About;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_About;->access$100(Ling/galgaev/quran/menu/MenuF_About;)I

    move-result p1

    const/4 v0, 0x7

    if-lt p1, v0, :cond_0

    .line 72
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_About;->access$200(Ling/galgaev/quran/menu/MenuF_About;)V

    .line 73
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ling/galgaev/quran/menu/MenuF_About;->access$102(Ling/galgaev/quran/menu/MenuF_About;I)I

    .line 76
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-static {p1}, Ling/galgaev/quran/menu/MenuF_About;->access$300(Ling/galgaev/quran/menu/MenuF_About;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 77
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-static {p1, v0}, Ling/galgaev/quran/menu/MenuF_About;->access$302(Ling/galgaev/quran/menu/MenuF_About;Z)Z

    .line 78
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v1, Ling/galgaev/quran/menu/MenuF_About$2$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/menu/MenuF_About$2$1;-><init>(Ling/galgaev/quran/menu/MenuF_About$2;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return v0
.end method
