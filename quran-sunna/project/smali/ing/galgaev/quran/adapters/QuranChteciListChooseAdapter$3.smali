.class Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$3;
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

    .line 272
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$3;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 276
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ChtecObj;

    .line 288
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 289
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$3;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$500(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "openFrag"

    const/4 v2, 0x1

    .line 290
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 291
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$3;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$400(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Z

    move-result v1

    const-string v2, "Bez_intervalnoe_chtenie"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 292
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ChtecObj;->getIndxPos()I

    move-result p1

    const-string v1, "indxChtec"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 294
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter$3;->this$0:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->access$500(Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
