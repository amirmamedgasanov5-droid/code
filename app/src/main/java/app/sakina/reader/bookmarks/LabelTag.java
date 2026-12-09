package app.sakina.reader.bookmarks;

import android.os.Parcel;
import android.os.Parcelable;

public class LabelTag implements Parcelable {
    public static final Parcelable.Creator<LabelTag> CREATOR = new Parcelable.Creator<LabelTag>() {
        @Override
        public LabelTag createFromParcel(Parcel parcel) {
            return new LabelTag(parcel);
        }

        @Override
        public LabelTag[] newArray(int i) {
            return new LabelTag[i];
        }
    };
    public final int id;
    public final String name;

    @Override
    public int describeContents() {
        return 0;
    }

    public LabelTag(int i, String str) {
        this.id = i;
        this.name = str;
    }

    public LabelTag(Parcel parcel) {
        this.id = parcel.readInt();
        this.name = parcel.readString();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        LabelTag tag = (LabelTag) obj;
        return this.id == tag.id && this.name.equals(tag.name);
    }

    public int hashCode() {
        int i = this.id;
        return ((i ^ (i >>> 32)) * 31) + this.name.hashCode();
    }

    public String toString() {
        String str = this.name;
        return str == null ? super.toString() : str;
    }

    @Override
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeLong(this.id);
        parcel.writeString(this.name);
    }
}
