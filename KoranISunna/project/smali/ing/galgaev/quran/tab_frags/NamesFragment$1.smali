.class Ling/galgaev/quran/tab_frags/NamesFragment$1;
.super Ljava/lang/Object;
.source "NamesFragment.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/tab_frags/NamesFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/tab_frags/NamesFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/tab_frags/NamesFragment;)V
    .locals 0

    .line 92
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/NamesFragment$1;->this$0:Ling/galgaev/quran/tab_frags/NamesFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 96
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 97
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    return-void
.end method
