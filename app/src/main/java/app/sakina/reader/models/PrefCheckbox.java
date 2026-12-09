package app.sakina.reader.models;

public class PrefCheckbox {
    String code;
    String name;
    boolean selected;

    public PrefCheckbox(String str, String str2, boolean z) {
        this.code = null;
        this.name = null;
        this.selected = false;
        this.code = str;
        this.name = str2;
        this.selected = z;
    }

    public String getCode() {
        return this.code;
    }

    public void setCode(String str) {
        this.code = str;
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
