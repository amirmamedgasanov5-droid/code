.class Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;
.super Ljava/lang/Object;
.source "QuranChteciSpinnerAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)V
    .locals 0

    .line 144
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 148
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->access$300(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QuranG isFromView"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->access$400(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/ChtecObj;

    invoke-virtual {v0, p2}, Ling/galgaev/quran/objects/ChtecObj;->setSelected(Z)V

    .line 157
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 158
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    iget-object p2, p2, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 160
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->stars:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 161
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->stars:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 163
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->stars:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 167
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->access$500(Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter$2;->this$0:Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChteciSpinnerAdapter;->stars:Ljava/util/Set;

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 170
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
