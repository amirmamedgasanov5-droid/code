.class Ling/galgaev/quran/activity/KrepostAddDua_Activity$3;
.super Ljava/lang/Object;
.source "KrepostAddDua_Activity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/KrepostAddDua_Activity;->showAlert_Dialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)V
    .locals 0

    .line 134
    iput-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity$3;->this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 136
    iget-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity$3;->this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;

    const-string p2, "user_dua"

    invoke-static {p1, p2}, Ling/galgaev/quran/iodata/DB_ImExport;->importDB(Landroid/content/Context;Ljava/lang/String;)V

    .line 137
    iget-object p1, p0, Ling/galgaev/quran/activity/KrepostAddDua_Activity$3;->this$0:Ling/galgaev/quran/activity/KrepostAddDua_Activity;

    invoke-static {p1}, Ling/galgaev/quran/activity/KrepostAddDua_Activity;->access$000(Ling/galgaev/quran/activity/KrepostAddDua_Activity;)Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->notifyDataSetChanged()V

    return-void
.end method
