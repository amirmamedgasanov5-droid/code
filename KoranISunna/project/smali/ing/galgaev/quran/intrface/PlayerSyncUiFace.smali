.class public interface abstract Ling/galgaev/quran/intrface/PlayerSyncUiFace;
.super Ljava/lang/Object;
.source "PlayerSyncUiFace.java"


# virtual methods
.method public abstract changeVisualCounter(I)V
.end method

.method public abstract changeWordColor(IILandroid/text/SpannableStringBuilder;)V
.end method

.method public abstract coloringListItem(I)V
.end method

.method public abstract notifyDataSetChanged()V
.end method

.method public abstract refreshAllCountersUI()V
.end method

.method public abstract removeColorListItem(ILandroid/text/SpannableStringBuilder;)V
.end method

.method public abstract resetAllListUI()V
.end method

.method public abstract restoreCounter(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation
.end method

.method public abstract scrolLV(I)V
.end method

.method public abstract setGreyBackAllListItems()V
.end method

.method public abstract setPlayingAyaNow(I)V
.end method

.method public abstract setWordIndx(II)V
.end method

.method public abstract wordBoxClear()V
.end method
