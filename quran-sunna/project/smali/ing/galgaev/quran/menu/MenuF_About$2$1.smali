.class Ling/galgaev/quran/menu/MenuF_About$2$1;
.super Ljava/lang/Object;
.source "MenuF_About.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_About$2;->onPreferenceClick(Landroid/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/menu/MenuF_About$2;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_About$2;)V
    .locals 0

    .line 78
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_About$2$1;->this$1:Ling/galgaev/quran/menu/MenuF_About$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 81
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_About$2$1;->this$1:Ling/galgaev/quran/menu/MenuF_About$2;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ling/galgaev/quran/menu/MenuF_About;->access$102(Ling/galgaev/quran/menu/MenuF_About;I)I

    .line 82
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_About$2$1;->this$1:Ling/galgaev/quran/menu/MenuF_About$2;

    iget-object v0, v0, Ling/galgaev/quran/menu/MenuF_About$2;->this$0:Ling/galgaev/quran/menu/MenuF_About;

    invoke-static {v0, v1}, Ling/galgaev/quran/menu/MenuF_About;->access$302(Ling/galgaev/quran/menu/MenuF_About;Z)Z

    return-void
.end method
