.class Ling/galgaev/quran/database/DB_Local_Text$1;
.super Ljava/lang/Object;
.source "DB_Local_Text.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/database/DB_Local_Text;->errorDataMsg(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/database/DB_Local_Text;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ling/galgaev/quran/database/DB_Local_Text;Ljava/lang/String;)V
    .locals 0

    .line 395
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text$1;->this$0:Ling/galgaev/quran/database/DB_Local_Text;

    iput-object p2, p0, Ling/galgaev/quran/database/DB_Local_Text$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 398
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text$1;->this$0:Ling/galgaev/quran/database/DB_Local_Text;

    invoke-static {v1}, Ling/galgaev/quran/database/DB_Local_Text;->access$000(Ling/galgaev/quran/database/DB_Local_Text;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Text$1;->val$msg:Ljava/lang/String;

    const/16 v3, 0x50

    const/16 v4, -0xc8

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method
