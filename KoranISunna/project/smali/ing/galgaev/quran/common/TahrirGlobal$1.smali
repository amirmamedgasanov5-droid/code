.class Ling/galgaev/quran/common/TahrirGlobal$1;
.super Ljava/lang/Object;
.source "TahrirGlobal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/TahrirGlobal;->regFonts()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/TahrirGlobal;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/TahrirGlobal;)V
    .locals 0

    .line 48
    iput-object p1, p0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 16

    move-object/from16 v0, p0

    .line 52
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    .line 53
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_EMPTY:Ljava/lang/String;

    const v3, 0x7f0903a3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const v5, 0x7f090398

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_2:Ljava/lang/String;

    const v6, 0x7f09039d

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_3:Ljava/lang/String;

    const v7, 0x7f09039e

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v1, v2, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_4:Ljava/lang/String;

    const v8, 0x7f09039f

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v1, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_5:Ljava/lang/String;

    const v9, 0x7f0903a0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v1, v2, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_6:Ljava/lang/String;

    const v10, 0x7f0903a1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v1, v2, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_7:Ljava/lang/String;

    const v11, 0x7f0903a2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v1, v2, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_9:Ljava/lang/String;

    const v4, 0x7f0903a4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v1, v2, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_10:Ljava/lang/String;

    const v12, 0x7f090399

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v1, v2, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_11:Ljava/lang/String;

    const v13, 0x7f09039a

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v1, v2, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_12:Ljava/lang/String;

    const v14, 0x7f09039b

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v1, v2, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v1, v1, Ling/galgaev/quran/common/TahrirGlobal;->mapTypefaces:Ljava/util/Map;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_13:Ljava/lang/String;

    const v15, 0x7f09039c

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v1, v2, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_8.ttf"

    invoke-static {v1, v2, v3}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 74
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_1.ttf"

    invoke-static {v1, v2, v5}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 75
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_2.ttf"

    invoke-static {v1, v2, v6}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 76
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_3.ttf"

    invoke-static {v1, v2, v7}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 77
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_4.ttf"

    invoke-static {v1, v2, v8}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 78
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_5.ttf"

    invoke-static {v1, v2, v9}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 79
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_6.ttf"

    invoke-static {v1, v2, v10}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 80
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_7.ttf"

    invoke-static {v1, v2, v11}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 82
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_9.ttf"

    invoke-static {v1, v2, v4}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 83
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_10.ttf"

    invoke-static {v1, v2, v12}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 84
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_11.ttf"

    invoke-static {v1, v2, v13}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 85
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_12.ttf"

    const v3, 0x7f09039b

    invoke-static {v1, v2, v3}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    .line 86
    iget-object v1, v0, Ling/galgaev/quran/common/TahrirGlobal$1;->this$0:Ling/galgaev/quran/common/TahrirGlobal;

    const-string v2, "Quran_13.ttf"

    invoke-static {v1, v2, v15}, Ling/galgaev/quran/common/TahrirGlobal;->access$000(Ling/galgaev/quran/common/TahrirGlobal;Ljava/lang/String;I)V

    return-void
.end method
