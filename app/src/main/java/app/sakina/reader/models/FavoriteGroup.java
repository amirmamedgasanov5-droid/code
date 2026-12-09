package app.sakina.reader.models;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

public class FavoriteGroup implements Parcelable {
    public static final Parcelable.Creator<FavoriteGroup> CREATOR = new Parcelable.Creator<FavoriteGroup>() {
        @Override
        public FavoriteGroup createFromParcel(Parcel parcel) {
            return new FavoriteGroup(parcel);
        }

        @Override
        public FavoriteGroup[] newArray(int i) {
            return new FavoriteGroup[i];
        }
    };
    private String Name;
    private int id;
    private List<FavoriteChild> spisokChildov;

    @Override
    public int describeContents() {
        return 0;
    }

    public FavoriteGroup() {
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

    public List<FavoriteChild> getSpisokChildov() {
        return this.spisokChildov;
    }

    public FavoriteChild getOneChild(int i) {
        return this.spisokChildov.get(i);
    }

    public void setSpisokChildov(ArrayList<FavoriteChild> arrayList) {
        this.spisokChildov = arrayList;
    }

    @Override
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.Name);
        parcel.writeInt(this.id);
        parcel.writeTypedList(this.spisokChildov);
    }

    private FavoriteGroup(Parcel parcel) {
        this.Name = parcel.readString();
        this.id = parcel.readInt();
        this.spisokChildov = new ArrayList();
        parcel.readTypedList(this.spisokChildov, FavoriteChild.CREATOR);
    }
}
