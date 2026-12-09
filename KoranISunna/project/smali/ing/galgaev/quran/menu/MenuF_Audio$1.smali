.class Ling/galgaev/quran/menu/MenuF_Audio$1;
.super Ljava/lang/Object;
.source "MenuF_Audio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/menu/MenuF_Audio;->startDialogAfterTime()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/menu/MenuF_Audio;


# direct methods
.method constructor <init>(Ling/galgaev/quran/menu/MenuF_Audio;)V
    .locals 0

    .line 72
    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio$1;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 77
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$1;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    iget-boolean v0, v0, Ling/galgaev/quran/menu/MenuF_Audio;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$1;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-static {v0}, Ling/galgaev/quran/menu/MenuF_Audio;->access$000(Ling/galgaev/quran/menu/MenuF_Audio;)V

    goto :goto_0

    .line 80
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio$1;->this$0:Ling/galgaev/quran/menu/MenuF_Audio;

    invoke-static {v0}, Ling/galgaev/quran/menu/MenuF_Audio;->access$100(Ling/galgaev/quran/menu/MenuF_Audio;)V

    :goto_0
    return-void
.end method
