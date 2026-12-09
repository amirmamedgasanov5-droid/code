package ing.galgaev.quran.bookmarks;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes.dex */
public class Tag implements Parcelable {
    public static final Parcelable.Creator<Tag> CREATOR = new Parcelable.Creator<Tag>() { // from class: ing.galgaev.quran.bookmarks.Tag.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Tag createFromParcel(Parcel parcel) {
            return new Tag(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Tag[] newArray(int i) {
            return new Tag[i];
        }
    };
    public final int id;
    public final String name;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Tag(int i, String str) {
        this.id = i;
        this.name = str;
    }

    public Tag(Parcel parcel) {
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
        Tag tag = (Tag) obj;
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

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeLong(this.id);
        parcel.writeString(this.name);
    }
}
