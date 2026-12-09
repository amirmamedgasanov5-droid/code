package app.sakina.reader.models;

import app.sakina.reader.contracts.ItemReminder;

public class ModelTaskSeparator implements ItemReminder {
    public static final int TYPE_DAYINWEEK = 2131755434;
    public static final int TYPE_EVERYDAY = 2131755435;
    public static final int TYPE_FUTURE = 2131755436;
    public static final int TYPE_ONETIME = 2131755437;
    public static final int TYPE_OVERDUE = 2131755438;
    public static final int TYPE_TODAY = 2131755439;
    public static final int TYPE_TOMORROW = 2131755440;
    private int type;

    @Override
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
