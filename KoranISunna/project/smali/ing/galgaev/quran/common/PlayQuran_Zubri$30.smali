.class Ling/galgaev/quran/common/PlayQuran_Zubri$30;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Zubri;->showToast(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

.field final synthetic val$mes:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/String;)V
    .locals 0

    .line 2212
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$30;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$30;->val$mes:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2215
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$30;->this$0:Ling/galgaev/quran/common/PlayQuran_Zubri;

    invoke-static {v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri$30;->val$mes:Ljava/lang/String;

    const/16 v3, 0x50

    const/16 v4, 0x64

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method
