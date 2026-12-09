.class public interface abstract Ling/galgaev/quran/intrface/PlayerZubriFace;
.super Ljava/lang/Object;
.source "PlayerZubriFace.java"


# virtual methods
.method public abstract destroyPlayer()V
.end method

.method public abstract isPlayingNow()Z
.end method

.method public abstract karetkaVisible_ON_OFF()V
.end method

.method public abstract listItemClicked(II)V
.end method

.method public abstract listItemLongClicked(II)V
.end method

.method public abstract onStart()V
.end method

.method public abstract restoreStatePlayQuran(Landroid/content/Context;Ling/galgaev/quran/intrface/PlayerSyncUiFace;)V
.end method

.method public abstract sPrefLoad()V
.end method

.method public abstract setFirstPlayer()V
.end method

.method public abstract setNewGroupsZakladki(Ljava/util/ArrayList;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;",
            "Ljava/util/List<",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;>;)V"
        }
    .end annotation
.end method

.method public abstract setNewValueTempo(F)V
.end method

.method public abstract setPagerPos(I)V
.end method

.method public abstract setRange(III)V
.end method

.method public abstract setSecondPlayer()V
.end method

.method public abstract setStopPlayer()V
.end method

.method public abstract stateStop()V
.end method
