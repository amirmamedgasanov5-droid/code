.class Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;
.super Ljava/lang/Object;
.source "DialogSoundPWRFX.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/dialog/DialogSoundPWRFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogSoundPWRFX;)V
    .locals 0

    .line 425
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 14

    move-object v0, p0

    move/from16 v10, p2

    .line 428
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-static {v1}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$200(Ling/galgaev/quran/dialog/DialogSoundPWRFX;)V

    const-string v1, "myLogs"

    const-string v2, "switchListener"

    .line 429
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    .line 432
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getId()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    .line 435
    :pswitch_0
    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$300()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v11, v1, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 436
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$400()Ljava/lang/String;

    move-result-object v2

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v6, v7, v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$500()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v5, v7, v5

    invoke-interface {v2, v6, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$600()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v4, v7, v4

    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v4

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$700()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v3, v7, v3

    invoke-interface {v5, v6, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    invoke-static {v1, v2, v4, v3, v10}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$800(FFFFZ)V

    .line 437
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-static {v1, v10}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$902(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z

    goto/16 :goto_0

    .line 448
    :pswitch_1
    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1500()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v11, v1, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 449
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1600()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v6, v8, v6

    invoke-interface {v1, v7, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v6, v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1700()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v8, v5

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v6, v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1800()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v4, v8, v4

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v4

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v6, v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1900()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v3, v8, v3

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v6

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2000()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v2, v8, v2

    invoke-interface {v3, v7, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v7

    move v2, v5

    move v3, v4

    move v4, v6

    move v5, v7

    move/from16 v6, p2

    invoke-static/range {v1 .. v6}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEcho(FFFFFZ)V

    .line 450
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-static {v1, v10}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2102(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z

    goto/16 :goto_0

    .line 442
    :pswitch_2
    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1000()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v11, v1, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 443
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1100()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1200()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v4, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v4, v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1300()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    invoke-static {v1, v2, v3, v10}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEQ(FFFZ)V

    .line 444
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-static {v1, v10}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$1402(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z

    goto/16 :goto_0

    .line 454
    :pswitch_3
    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2200()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v11, v1, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 455
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2300()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v8, v6

    invoke-interface {v1, v7, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v6, v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2400()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v8, v5

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v6, v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2500()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v4, v8, v4

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v4

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v6, v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2600()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v8, v3

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v6

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2700()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v8, v2

    invoke-interface {v3, v7, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v7

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2800()Ljava/lang/String;

    move-result-object v3

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v9, 0x5

    aget v8, v8, v9

    invoke-interface {v2, v3, v8}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v8

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$2900()Ljava/lang/String;

    move-result-object v3

    sget-object v9, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v12, 0x6

    aget v9, v9, v12

    invoke-interface {v2, v3, v9}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v9

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$3000()Ljava/lang/String;

    move-result-object v3

    sget-object v12, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v13, 0x7

    aget v12, v12, v13

    invoke-interface {v2, v3, v12}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v12

    move v2, v5

    move v3, v4

    move v4, v6

    move v5, v7

    move v6, v8

    move v7, v9

    move v8, v12

    move/from16 v9, p2

    invoke-static/range {v1 .. v9}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    .line 456
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-static {v1, v10}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$3102(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z

    .line 461
    :goto_0
    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0902f5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
