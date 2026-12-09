package app.sakina.reader.models;

import app.sakina.reader.R;

public class PanelItem {
    private boolean group;
    private int iconId;
    private String name;
    private String prefName;
    private boolean selectable;

    public PanelItem(String str) {
        this.iconId = R.drawable.ic_menu_star;
        this.name = null;
        this.prefName = null;
        this.group = false;
        this.selectable = false;
        this.name = str;
    }

    public PanelItem(String str, int i) {
        this.iconId = R.drawable.ic_menu_star;
        this.name = null;
        this.prefName = null;
        this.group = false;
        this.selectable = false;
        this.name = str;
        this.iconId = i;
    }

    public PanelItem(String str, boolean z) {
        this.iconId = R.drawable.ic_menu_star;
        this.name = null;
        this.prefName = null;
        this.group = false;
        this.selectable = false;
        this.name = str;
        this.group = z;
    }

    public PanelItem(String str, String str2, int i) {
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
