package ing.galgaev.quran.objects;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class Stars_Group implements Parcelable {
    public static final Parcelable.Creator<Stars_Group> CREATOR = new Parcelable.Creator<Stars_Group>() { // from class: ing.galgaev.quran.objects.Stars_Group.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Stars_Group createFromParcel(Parcel parcel) {
            return new Stars_Group(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Stars_Group[] newArray(int i) {
            return new Stars_Group[i];
        }
    };
    private String Name;
    private int id;
    private List<Stars_Child> spisokChildov;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Stars_Group() {
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public String getName() {
        return this.Name;
    }

    public void setName(String str) {
        this.Name = str;
    }

    public List<Stars_Child> getSpisokChildov() {
        return this.spisokChildov;
    }

    public Stars_Child getOneChild(int i) {
        return this.spisokChildov.get(i);
    }

    public void setSpisokChildov(ArrayList<Stars_Child> arrayList) {
        this.spisokChildov = arrayList;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.Name);
        parcel.writeInt(this.id);
        parcel.writeTypedList(this.spisokChildov);
    }

    private Stars_Group(Parcel parcel) {
        this.Name = parcel.readString();
        this.id = parcel.readInt();
        this.spisokChildov = new ArrayList();
        parcel.readTypedList(this.spisokChildov, Stars_Child.CREATOR);
    }
}
