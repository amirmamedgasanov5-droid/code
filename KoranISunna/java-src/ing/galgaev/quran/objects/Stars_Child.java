package ing.galgaev.quran.objects;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes.dex */
public class Stars_Child implements Parcelable {
    public static final Parcelable.Creator<Stars_Child> CREATOR = new Parcelable.Creator<Stars_Child>() { // from class: ing.galgaev.quran.objects.Stars_Child.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Stars_Child createFromParcel(Parcel parcel) {
            return new Stars_Child(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Stars_Child[] newArray(int i) {
            return new Stars_Child[i];
        }
    };
    private int Image;
    private String aya;
    private int ayaNum;
    private String comment;
    private int id;
    private String note;
    private String perevod;
    private int suraNum;
    private String tafsir;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getNote() {
        return this.note;
    }

    public void setNote(String str) {
        this.note = str;
    }

    public String getComment() {
        return this.comment;
    }

    public void setComment(String str) {
        this.comment = str;
    }

    public Stars_Child() {
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public int getSuraNum() {
        return this.suraNum;
    }

    public int getAyaNum() {
        return this.ayaNum;
    }

    public String getAya() {
        return this.aya;
    }

    public String getPerevod() {
        return this.perevod;
    }

    public String getTafsir() {
        return this.tafsir;
    }

    public void setSuraNum(int i) {
        this.suraNum = i;
    }

    public void setAyaNum(int i) {
        this.ayaNum = i;
    }

    public void setAya(String str) {
        this.aya = str;
    }

    public void setPerevod(String str) {
        this.perevod = str;
    }

    public void setTafsir(String str) {
        this.tafsir = str;
    }

    public int getImage() {
        return this.Image;
    }

    public void setImage(int i) {
        this.Image = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.id);
        parcel.writeInt(this.suraNum);
        parcel.writeInt(this.ayaNum);
        parcel.writeString(this.note);
        parcel.writeString(this.comment);
    }

    protected Stars_Child(Parcel parcel) {
        this.id = parcel.readInt();
        this.suraNum = parcel.readInt();
        this.ayaNum = parcel.readInt();
        this.note = parcel.readString();
        this.comment = parcel.readString();
    }
}
