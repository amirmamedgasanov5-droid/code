.class Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$1;
.super Ljava/lang/Object;
.source "KrepostPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zagaolovok(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)V
    .locals 0

    .line 319
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 323
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    check-cast p1, [I

    .line 325
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 326
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/ShowInZagolovokCommon;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 329
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-static {v1, p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->access$100(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;[I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "zagolovok"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x0

    .line 330
    aget p1, p1, v1

    const-string v1, "nomerStranici"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 331
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->access$200(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)[Ljava/lang/String;

    move-result-object p1

    const-string v1, "shara"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "otKogoPrishel"

    const-string v1, "pref_Krepost"

    .line 332
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 333
    sget-object p1, Ling/galgaev/quran/activity/Krepost_Activity;->imenaSHORT:[Ljava/lang/String;

    const-string v1, "imenaShort"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 334
    sget-object p1, Ling/galgaev/quran/activity/Krepost_Activity;->imenaFULL:[Ljava/lang/String;

    const-string v1, "imenaFull"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 335
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
