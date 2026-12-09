package ing.galgaev.quran.objects;

import ing.galgaev.quran.intrface.ItemDua;

/* loaded from: classes.dex */
public class ModelDuaSeparator implements ItemDua {
    public static final int TYPE_FUTURE = 2131755436;
    public static final int TYPE_OVERDUE = 2131755438;
    public static final int TYPE_TODAY = 2131755439;
    public static final int TYPE_TOMORROW = 2131755440;
    private int type;

    @Override // ing.galgaev.quran.intrface.ItemDua
    public boolean isDua() {
        return false;
    }

    public ModelDuaSeparator(int i) {
        this.type = i;
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }
}
