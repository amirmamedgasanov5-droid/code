package ing.galgaev.quran.objects;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* loaded from: classes.dex */
public class QuranSort_Objs {
    static final int PLACE_ALL = 0;
    static final int PLACE_MEDINA = 2;
    static final int PLACE_MEKKA = 1;
    static final int SORT_CHRONOLOGY = 1;
    static final int SORT_COLOR = 2;
    static final int SORT_NONE = 0;
    private boolean isChronology;
    private boolean isMekkanSurs;
    private ArrayList<Integer> posMedina;
    private ArrayList<Integer> posMekka;
    private static final boolean[] sursMekka = {true, false, false, false, false, true, true, false, false, true, true, true, false, true, true, true, true, true, true, true, true, false, true, false, true, true, true, true, true, true, true, true, false, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, true, true, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true, true, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, true, true, true, true, true, true, true, true, true, true, false, true, true, true, true};
    private static final int[] snisposlanChronology = {5, 87, 89, 92, 112, 55, 39, 88, 113, 51, 52, 53, 96, 72, 54, 70, 50, 69, 44, 45, 73, 103, 74, 102, 42, 47, 48, 49, 85, 84, 57, 75, 90, 58, 43, 41, 56, 38, 59, 60, 61, 62, 63, 64, 65, 66, 95, 111, 106, 34, 67, 76, 23, 37, 97, 46, 94, 105, 101, 91, 109, 110, 104, 108, 99, 107, 77, 2, 78, 79, 71, 40, 3, 4, 31, 98, 33, 80, 81, 24, 7, 82, 86, 83, 27, 36, 8, 68, 10, 35, 26, 9, 11, 12, 28, 1, 25, 100, 93, 14, 30, 16, 13, 32, 19, 29, 17, 15, 18, 114, 6, 22, 20, 21};
    private List<QuranSort_oneObjc> list = new ArrayList();
    private int stateSort = 0;
    private int statePlace = 0;

    public QuranSort_Objs() {
        generateMekkaMedin();
    }

    public void setSortChrono() {
        sortChrono();
        this.stateSort = 1;
    }

    public void setSortNone() {
        sortINDX();
        this.stateSort = 0;
    }

    public void setPlaceMedina() {
        this.statePlace = 2;
    }

    public void setPlaceMekka() {
        this.statePlace = 1;
    }

    public void setPlaceALL() {
        this.statePlace = 0;
    }

    public boolean isSortChrono() {
        return this.stateSort == 1;
    }

    public boolean isPlaceMedina() {
        return this.statePlace == 2;
    }

    public boolean isPlaceMekka() {
        return this.statePlace == 1;
    }

    public boolean isPlaceALL() {
        return this.statePlace == 0;
    }

    public int getPlacePos(int i) {
        int i2 = this.statePlace;
        if (i2 == 2) {
            return this.posMedina.get(i).intValue();
        }
        return i2 == 1 ? this.posMekka.get(i).intValue() : i;
    }

    public int getPoryadokPos(int i) {
        return this.stateSort == 1 ? this.list.get(i).indx : i;
    }

    private void generateMekkaMedin() {
        this.posMedina = new ArrayList<>();
        this.posMekka = new ArrayList<>();
        int i = 0;
        while (true) {
            boolean[] zArr = sursMekka;
            if (i >= zArr.length) {
                break;
            }
            if (zArr[i]) {
                this.posMekka.add(Integer.valueOf(i));
            } else {
                this.posMedina.add(Integer.valueOf(i));
            }
            i++;
        }
        for (int i2 = 0; i2 < sursMekka.length; i2++) {
            QuranSort_oneObjc quranSort_oneObjc = new QuranSort_oneObjc();
            quranSort_oneObjc.setIndx(i2);
            quranSort_oneObjc.setChronoNum(snisposlanChronology[i2]);
            this.list.add(quranSort_oneObjc);
        }
    }

    private void sortChrono() {
        Collections.sort(this.list, new Comparator<QuranSort_oneObjc>() { // from class: ing.galgaev.quran.objects.QuranSort_Objs.1
            @Override // java.util.Comparator
            public int compare(QuranSort_oneObjc quranSort_oneObjc, QuranSort_oneObjc quranSort_oneObjc2) {
                if (quranSort_oneObjc.chrono < quranSort_oneObjc2.chrono) {
                    return -1;
                }
                return quranSort_oneObjc.chrono == quranSort_oneObjc2.chrono ? 0 : 1;
            }
        });
    }

    private void sortINDX() {
        Collections.sort(this.list, new Comparator<QuranSort_oneObjc>() { // from class: ing.galgaev.quran.objects.QuranSort_Objs.2
            @Override // java.util.Comparator
            public int compare(QuranSort_oneObjc quranSort_oneObjc, QuranSort_oneObjc quranSort_oneObjc2) {
                if (quranSort_oneObjc.indx < quranSort_oneObjc2.indx) {
                    return -1;
                }
                return quranSort_oneObjc.indx == quranSort_oneObjc2.indx ? 0 : 1;
            }
        });
    }

    public int getCount() {
        int i = this.statePlace;
        if (i == 0) {
            return 114;
        }
        if (i == 1) {
            return this.posMekka.size();
        }
        if (i == 2) {
            return this.posMedina.size();
        }
        return 0;
    }
}
