.class Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;
.super Ljava/lang/Object;
.source "QuranChteciListChooseAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 236
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 242
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ChtecObj;

    .line 244
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$600(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$600(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QuranG isFromView"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    invoke-virtual {p1, p2}, Ling/galgaev/quran/objects/ChtecObj;->setSelected(Z)V

    .line 251
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ChtecObj;->getIndxPos()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 252
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    iget-object p2, p2, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 254
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->stars:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 255
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->stars:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 257
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->stars:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 261
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$700(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->stars:Ljava/util/Set;

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 263
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 267
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->notifyDataSetChanged()V

    return-void
.end method
