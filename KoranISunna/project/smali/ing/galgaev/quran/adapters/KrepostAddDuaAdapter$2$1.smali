.class Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2$1;
.super Ljava/lang/Object;
.source "KrepostAddDuaAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;)V
    .locals 0

    .line 134
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 137
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;

    iget-object v0, v0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;

    iget-object v1, v1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$2;->val$duaViewHolder:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->getLayoutPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->removeDuaDialog(I)V

    return-void
.end method
