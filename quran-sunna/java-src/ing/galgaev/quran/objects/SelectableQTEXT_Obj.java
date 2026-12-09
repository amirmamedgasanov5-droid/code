package ing.galgaev.quran.objects;

/* loaded from: classes.dex */
public class SelectableQTEXT_Obj {
    boolean isDB_Ready;
    String name;
    int pose;
    boolean selected;

    public SelectableQTEXT_Obj(int i, String str, boolean z, boolean z2) {
        this.pose = 0;
        this.name = null;
        this.selected = false;
        this.isDB_Ready = false;
        this.pose = i;
        this.name = str;
        this.isDB_Ready = z;
        this.selected = z2;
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

    public boolean isDBready() {
        return this.isDB_Ready;
    }

    public void setDBready(boolean z) {
        this.isDB_Ready = z;
    }

    public boolean isSelected() {
        return this.selected;
    }

    public void setSelected(boolean z) {
        this.selected = z;
    }
}
