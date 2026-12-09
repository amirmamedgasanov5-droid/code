.class Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$1;
.super Ljava/lang/Object;
.source "HadisNavaviPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->zagaolovok(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)V
    .locals 0

    .line 193
    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 197
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    check-cast p1, [I

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041d\u043e\u043c\u0435\u0440 \u0417\u0430\u0433\u043e\u043b\u043e\u0432\u043a\u0430 -  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 201
    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/ShowInZagolovokCommon;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 202
    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-static {v1, p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->access$100(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;[I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "zagolovok"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x0

    .line 203
    aget p1, p1, v1

    const-string v1, "nomerStranici"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 204
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->access$200(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)[Ljava/lang/String;

    move-result-object p1

    const-string v1, "shara"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "pref_SorokHadisov"

    const-string v1, "otKogoPrishel"

    .line 205
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 206
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 207
    sget-object p1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->imenaSHORT:[Ljava/lang/String;

    const-string v1, "imenaShort"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 208
    sget-object p1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->imenaFULL:[Ljava/lang/String;

    const-string v1, "imenaFull"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 209
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
