package ing.galgaev.quran.common;

import android.content.Context;
import android.content.SharedPreferences;
import ing.galgaev.quran.saview.VaiToast;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Random;
import java.util.Set;
import java.util.TreeSet;

/* loaded from: classes.dex */
public class PrefStarsCommon {
    static String P_KEY = "stars";
    Context ctx;
    String key;
    SharedPreferences sPref;
    Set<String> stars;
    int[] starsINT;

    public PrefStarsCommon(Context context, String str) {
        this.key = P_KEY;
        this.ctx = context;
        openPref(str);
    }

    public PrefStarsCommon(Context context, String str, String str2) {
        this.key = P_KEY + str2;
        this.ctx = context;
        openPref(str);
    }

    private void openPref(String str) {
        this.sPref = this.ctx.getSharedPreferences(str, 0);
        this.stars = getSortedSetFromPref();
    }

    private Set<String> getSortedSetFromPref() {
        this.stars = this.sPref.getStringSet(this.key, new HashSet());
        TreeSet treeSet = new TreeSet();
        treeSet.addAll(this.stars);
        return treeSet;
    }

    public void addOrRemoveStar(int i) {
        String valueOf = String.valueOf(i);
        SharedPreferences.Editor edit = this.sPref.edit();
        if (!this.stars.contains(valueOf)) {
            this.stars.add(valueOf);
            showToast("Закладка добавлена");
        } else {
            this.stars.remove(valueOf);
            showToast("Закладка Удалена");
        }
        edit.putStringSet(this.key, this.stars);
        edit.putInt("trick", new Random().nextInt(1000));
        edit.apply();
    }

    public void removeStarInList(int i) {
        this.stars.remove(String.valueOf(this.starsINT[i]));
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putStringSet(this.key, this.stars);
        edit.apply();
    }

    public Set<String> getStarsPagesSet() {
        this.stars = getSortedSetFromPref();
        return this.stars;
    }

    public int[] getStarsPagesNums() {
        this.stars = getSortedSetFromPref();
        if (this.stars.size() != 0) {
            Iterator<String> it = this.stars.iterator();
            this.starsINT = new int[this.stars.size()];
            int i = 0;
            while (it.hasNext()) {
                this.starsINT[i] = Integer.parseInt(it.next());
                i++;
            }
            Arrays.sort(this.starsINT);
        }
        return this.starsINT;
    }

    public int getStarCorrectedNum(int i) {
        getStarsPagesNums();
        int[] iArr = this.starsINT;
        if (iArr == null || iArr.length <= 0) {
            return -1;
        }
        return iArr[i];
    }

    public boolean contains(int i) {
        for (int i2 : this.starsINT) {
            if (i2 == i) {
                return true;
            }
        }
        return false;
    }

    public void showToast(String str) {
        new VaiToast(this.ctx, str, 80, 70);
    }
}
