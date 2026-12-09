.class Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;
.super Ljava/lang/Object;
.source "QuranChteciListChooseAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)V
    .locals 0

    .line 203
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 209
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ChtecObj;

    if-eqz p1, :cond_3

    .line 212
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 215
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$400(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "SelectedChtecBezintrvl"

    goto :goto_0

    :cond_0
    const-string v1, "SelectedChtecInterval"

    :goto_0
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ChtecObj;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 216
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$400(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "Indx_Chtec_Bezintrvl"

    goto :goto_1

    :cond_1
    const-string v1, "Indx_Chtec_Interval"

    :goto_1
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ChtecObj;->getIndxPos()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 218
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 220
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ChtecObj;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 223
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$400(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ChtecObj;->getIndxPos()I

    move-result v1

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_2

    .line 224
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$500(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ChtecObj;->getValue()Ljava/lang/String;

    move-result-object p1

    const-string v2, ""

    invoke-static {v0, p1, v2}, Ling/galgaev/quran/activity/VaiMessage;->getMsgChtecNotReady(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 229
    :cond_2
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$500(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0x50

    const/16 v3, 0x64

    invoke-direct {p1, v1, v0, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 231
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$1;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$500(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_3
    return-void
.end method
