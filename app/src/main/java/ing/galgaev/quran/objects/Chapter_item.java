package ing.galgaev.quran.objects;

/* loaded from: classes.dex */
public class Chapter_item {
    String name_AR;
    String name_RU;
    String name_Trans;
    int pos_num;

    public void setName_AR(String str) {
        this.name_AR = str;
    }

    public void setName_RU(String str) {
        this.name_RU = str;
    }

    public void setName_Trans(String str) {
        this.name_Trans = str;
    }

    public void setPos_num(int i) {
        this.pos_num = i;
    }

    public String getName_AR() {
        return this.name_AR;
    }

    public String getName_RU() {
        return this.name_RU;
    }

    public String getName_Trans() {
        return this.name_Trans;
    }

    public int getPos_num() {
        return this.pos_num;
    }
}
