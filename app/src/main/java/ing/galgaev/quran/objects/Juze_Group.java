package ing.galgaev.quran.objects;

import java.util.ArrayList;

/* loaded from: classes.dex */
public class Juze_Group {
    private String Name;
    private ArrayList<Juze_Child> SpisokChildov;

    public String getName() {
        return this.Name;
    }

    public void setName(String str) {
        this.Name = str;
    }

    public ArrayList<Juze_Child> getSpisokChildov() {
        return this.SpisokChildov;
    }

    public void setSpisokChildov(ArrayList<Juze_Child> arrayList) {
        this.SpisokChildov = arrayList;
    }
}
