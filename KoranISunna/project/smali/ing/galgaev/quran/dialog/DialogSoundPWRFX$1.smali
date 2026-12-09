.class Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;
.super Ljava/lang/Object;
.source "DialogSoundPWRFX.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogSoundPWRFX;->spinnerListnerON()V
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

    .line 205
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p3

    .line 208
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "spinner setOnItemSelectedListener "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$002(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x2

    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    .line 224
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-static {v3}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$100(Ling/galgaev/quran/dialog/DialogSoundPWRFX;)V

    goto/16 :goto_0

    :cond_1
    add-int/lit8 v1, v1, -0x2

    .line 227
    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v6, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v6, v6, v1

    aget-object v6, v6, v3

    aget v6, v6, v3

    iget-object v7, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v7, v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v7, v7, v1

    aget-object v7, v7, v3

    aget v7, v7, v4

    iget-object v8, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v8, v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v8, v8, v1

    aget-object v8, v8, v3

    aget v8, v8, v2

    iget-object v9, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v10, v9, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v10, v10, v1

    aget-object v10, v10, v3

    const/4 v11, 0x3

    aget v10, v10, v11

    invoke-virtual {v9, v10}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getOnOff(F)Z

    move-result v9

    invoke-virtual {v5, v6, v7, v8, v9}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->setEQ3(FFFZ)V

    .line 229
    iget-object v12, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v12, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    aget v13, v5, v3

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    aget v14, v5, v4

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    aget v15, v5, v2

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    aget v16, v5, v11

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    const/4 v6, 0x4

    aget v17, v5, v6

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    const/4 v7, 0x5

    aget v18, v5, v7

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    const/4 v8, 0x6

    aget v19, v5, v8

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    const/4 v8, 0x7

    aget v20, v5, v8

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v8, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v8, v8, v1

    aget-object v8, v8, v4

    const/16 v9, 0x8

    aget v8, v8, v9

    invoke-virtual {v5, v8}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getOnOff(F)Z

    move-result v21

    invoke-virtual/range {v12 .. v21}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->setCompressor(FFFFFFFFZ)V

    .line 231
    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v8, v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v8, v8, v1

    aget-object v8, v8, v2

    aget v23, v8, v3

    iget-object v8, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v8, v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v8, v8, v1

    aget-object v8, v8, v2

    aget v24, v8, v4

    iget-object v8, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v8, v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v8, v8, v1

    aget-object v8, v8, v2

    aget v25, v8, v2

    iget-object v8, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v8, v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v8, v8, v1

    aget-object v8, v8, v2

    aget v26, v8, v11

    iget-object v8, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v9, v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v9, v9, v1

    aget-object v9, v9, v2

    aget v9, v9, v6

    invoke-virtual {v8, v9}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getOnOff(F)Z

    move-result v27

    move-object/from16 v22, v5

    invoke-virtual/range {v22 .. v27}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->setRever(FFFFZ)V

    .line 233
    iget-object v12, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v12, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v11

    aget v13, v5, v3

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v3, v3, v1

    aget-object v3, v3, v11

    aget v14, v3, v4

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v3, v3, v1

    aget-object v3, v3, v11

    aget v15, v3, v2

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v3, v3, v1

    aget-object v3, v3, v11

    aget v16, v3, v11

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v3, v3, v1

    aget-object v3, v3, v11

    aget v17, v3, v6

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v5, v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    aget-object v5, v5, v1

    aget-object v5, v5, v11

    aget v5, v5, v7

    invoke-virtual {v3, v5}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getOnOff(F)Z

    move-result v18

    invoke-virtual/range {v12 .. v18}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->setEcho(FFFFFZ)V

    .line 235
    :goto_0
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    add-int/2addr v1, v2

    const-string v2, "spinnerPos"

    invoke-interface {v3, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 236
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;->this$0:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-static {v1, v4}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->access$002(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
