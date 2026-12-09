package ing.galgaev.quran.intrface;

import android.content.Context;
import ing.galgaev.quran.objects.Counter_Obj;
import ing.galgaev.quran.objects.Stars_Group;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public interface PlayerZubriFace {
    void destroyPlayer();

    boolean isPlayingNow();

    void karetkaVisible_ON_OFF();

    void listItemClicked(int i, int i2);

    void listItemLongClicked(int i, int i2);

    void onStart();

    void restoreStatePlayQuran(Context context, PlayerSyncUiFace playerSyncUiFace);

    void sPrefLoad();

    void setFirstPlayer();

    void setNewGroupsZakladki(ArrayList<Stars_Group> arrayList, List<ArrayList<Counter_Obj>> list);

    void setNewValueTempo(float f);

    void setPagerPos(int i);

    void setRange(int i, int i2, int i3);

    void setSecondPlayer();

    void setStopPlayer();

    void stateStop();
}
