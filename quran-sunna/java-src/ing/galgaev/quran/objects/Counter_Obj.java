package ing.galgaev.quran.objects;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes.dex */
public class Counter_Obj implements Parcelable {
    public static final Parcelable.Creator<Counter_Obj> CREATOR = new Parcelable.Creator<Counter_Obj>() { // from class: ing.galgaev.quran.objects.Counter_Obj.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Counter_Obj createFromParcel(Parcel parcel) {
            return new Counter_Obj(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Counter_Obj[] newArray(int i) {
            return new Counter_Obj[i];
        }
    };
    int counter;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Counter_Obj() {
    }

    public int getCounter() {
        return this.counter;
    }

    public void setCounter(int i) {
        this.counter = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.counter);
    }

    protected Counter_Obj(Parcel parcel) {
        this.counter = parcel.readInt();
    }
}
