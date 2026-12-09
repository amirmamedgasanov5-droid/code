.class Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$2;
.super Ljava/lang/Object;
.source "KrepostAddDuaAdapter.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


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

    .line 252
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$2;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 2

    .line 260
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$2;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->val$isRemoved:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_0

    .line 261
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$2;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->ctx:Landroid/content/Context;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$2;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-wide v0, v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->val$timeStamp:J

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/Notif/Notif_Scheduler;->removeAlarmTaskReminder(Landroid/content/Context;J)V

    .line 262
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$2;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->db_add_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4$2;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;

    iget-wide v0, v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$4;->val$timeStamp:J

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/database/DB_Dua_Add;->removeDua(J)V

    :cond_0
    return-void
.end method
