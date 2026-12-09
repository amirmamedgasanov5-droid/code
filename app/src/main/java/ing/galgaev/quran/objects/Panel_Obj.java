package ing.galgaev.quran.objects;

import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class Panel_Obj {
    private boolean group;
    private int iconId;
    private String name;
    private String prefName;
    private boolean selectable;

    public Panel_Obj(String str) {
        this.iconId = R.drawable.ic_menu_star;
        this.name = null;
        this.prefName = null;
        this.group = false;
        this.selectable = false;
        this.name = str;
    }

    public Panel_Obj(String str, int i) {
        this.iconId = R.drawable.ic_menu_star;
        this.name = null;
        this.prefName = null;
        this.group = false;
        this.selectable = false;
        this.name = str;
        this.iconId = i;
    }

    public Panel_Obj(String str, boolean z) {
        this.iconId = R.drawable.ic_menu_star;
        this.name = null;
        this.prefName = null;
        this.group = false;
        this.selectable = false;
        this.name = str;
        this.group = z;
    }

    public Panel_Obj(String str, String str2, int i) {
        this.iconId = R.drawable.ic_menu_star;
        this.name = null;
        this.prefName = null;
        this.group = false;
        this.selectable = false;
        this.selectable = true;
        this.iconId = i;
        this.name = str;
        this.prefName = str2;
    }

    public int getIconId() {
        return this.iconId;
    }

    public String getName() {
        return this.name;
    }

    public String getPrefName() {
        return this.prefName;
    }

    public boolean isGroup() {
        return this.group;
    }

    public boolean isSelectable() {
        return this.selectable;
    }
}
