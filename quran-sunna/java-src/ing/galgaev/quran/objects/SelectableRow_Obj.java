package ing.galgaev.quran.objects;

/* loaded from: classes.dex */
public class SelectableRow_Obj {
    String name;
    int pose;
    boolean selected;

    public SelectableRow_Obj(int i, String str, boolean z) {
        this.pose = 0;
        this.name = null;
        this.selected = false;
        this.pose = i;
        this.name = str;
        this.selected = z;
    }

    public int getPos() {
        return this.pose;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public boolean isSelected() {
        return this.selected;
    }

    public void setSelected(boolean z) {
        this.selected = z;
    }
}
