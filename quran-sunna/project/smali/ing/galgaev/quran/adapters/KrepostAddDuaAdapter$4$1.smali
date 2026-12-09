.class Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$1;
.super Ljava/lang/Object;
.source "KrepostAddDuaAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;)V
    .locals 0

    .line 243
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$1;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 246
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$1;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$1;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-object v0, v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->db_add_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Dua_Add;->query()Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$1;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-wide v1, v1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->val$timeStamp:J

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;->getDua(J)Ling/galgaev/quran/objects/ModelDua;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->addDua(Ling/galgaev/quran/objects/ModelDua;Z)V

    .line 247
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$1;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->val$isRemoved:[Z

    aput-boolean v1, p1, v1

    return-void
.end method
