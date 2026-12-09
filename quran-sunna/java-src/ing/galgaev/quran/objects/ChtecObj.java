package ing.galgaev.quran.objects;

/* loaded from: classes.dex */
public class ChtecObj {
    private int indxInArray;
    private boolean selected;
    private String title;
    private String value;

    public int getIndxPos() {
        return this.indxInArray;
    }

    public void setIndxPos(int i) {
        this.indxInArray = i;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public String getValue() {
        return this.value;
    }

    public void setValue(String str) {
        this.value = str;
    }

    public boolean isSelected() {
        return this.selected;
    }

    public void setSelected(boolean z) {
        this.selected = z;
    }
}
