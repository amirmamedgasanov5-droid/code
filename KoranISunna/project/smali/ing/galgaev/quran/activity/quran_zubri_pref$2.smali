.class Ling/galgaev/quran/activity/quran_zubri_pref$2;
.super Ljava/lang/Object;
.source "quran_zubri_pref.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/quran_zubri_pref;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/quran_zubri_pref;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/quran_zubri_pref;)V
    .locals 0

    .line 355
    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$2;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 359
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 361
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v1, "otKogoPrishel"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 364
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$2;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    const-class v2, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 366
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$2;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-static {p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->access$100(Ling/galgaev/quran/activity/quran_zubri_pref;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 367
    sget-object p1, Ling/galgaev/quran/Q_Naizust;->imenaSHORT:[Ljava/lang/String;

    const-string v1, "imenaShort"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 368
    sget-object p1, Ling/galgaev/quran/Q_Naizust;->imenaFULL:[Ljava/lang/String;

    const-string v1, "imenaFull"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 372
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$2;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    const-class v2, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 374
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$2;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-static {p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->access$100(Ling/galgaev/quran/activity/quran_zubri_pref;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 378
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$2;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/activity/quran_zubri_pref;->startActivity(Landroid/content/Intent;)V

    .line 379
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref$2;->this$0:Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->finish()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f09005a
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
