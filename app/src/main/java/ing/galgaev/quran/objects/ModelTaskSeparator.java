package ing.galgaev.quran.objects;

import ing.galgaev.quran.intrface.ItemReminder;

/* loaded from: classes.dex */
public class ModelTaskSeparator implements ItemReminder {
    public static final int TYPE_DAYINWEEK = 2131755434;
    public static final int TYPE_EVERYDAY = 2131755435;
    public static final int TYPE_FUTURE = 2131755436;
    public static final int TYPE_ONETIME = 2131755437;
    public static final int TYPE_OVERDUE = 2131755438;
    public static final int TYPE_TODAY = 2131755439;
    public static final int TYPE_TOMORROW = 2131755440;
    private int type;

    @Override // ing.galgaev.quran.intrface.ItemReminder
    public boolean isTask() {
        return false;
    }

    public ModelTaskSeparator(int i) {
        this.type = i;
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }
}
