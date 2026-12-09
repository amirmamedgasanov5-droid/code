package app.sakina.reader.contracts;

import android.content.Context;
import app.sakina.reader.models.CounterItem;
import app.sakina.reader.models.FavoriteGroup;
import java.util.ArrayList;
import java.util.List;

public interface PlayerFace {
    void destroyPlayer();

    boolean isPlayingNow();

    void karetkaVisible_ON_OFF();

    void listItemClicked(int i, int i2);

    void listItemLongClicked(int i, int i2);

    void onStart();

    void restoreStatePlayQuran(Context context, PlayerSyncUiFace playerSyncUiFace);

    void sPrefLoad();

    void setFirstPlayer();

    void setNewGroupsZakladki(ArrayList<FavoriteGroup> arrayList, List<ArrayList<CounterItem>> list);

    void setNewValueTempo(float f);

    void setPagerPos(int i);

    void setRange(int i, int i2, int i3);

    void setSecondPlayer();

    void setStopPlayer();

    void stateStop();
}
