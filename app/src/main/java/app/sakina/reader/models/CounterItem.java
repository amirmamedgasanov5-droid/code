package app.sakina.reader.models;

import android.os.Parcel;
import android.os.Parcelable;

public class CounterItem implements Parcelable {
    public static final Parcelable.Creator<CounterItem> CREATOR = new Parcelable.Creator<CounterItem>() {
        @Override
        public CounterItem createFromParcel(Parcel parcel) {
            return new CounterItem(parcel);
        }

        @Override
        public CounterItem[] newArray(int i) {
            return new CounterItem[i];
        }
    };
    int counter;

    @Override
    public int describeContents() {
        return 0;
    }

    public CounterItem() {
    }

    public int getCounter() {
        return this.counter;
    }

    public void setCounter(int i) {
        this.counter = i;
    }

    @Override
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.counter);
    }

    protected CounterItem(Parcel parcel) {
        this.counter = parcel.readInt();
    }
}
