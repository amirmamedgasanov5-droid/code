package app.sakina.reader.models;

import java.util.ArrayList;

public class JuzGroup {
    private String Name;
    private ArrayList<JuzChild> SpisokChildov;

    public String getName() {
        return this.Name;
    }

    public void setName(String str) {
        this.Name = str;
    }

    public ArrayList<JuzChild> getSpisokChildov() {
        return this.SpisokChildov;
    }

    public void setSpisokChildov(ArrayList<JuzChild> arrayList) {
        this.SpisokChildov = arrayList;
    }
}
