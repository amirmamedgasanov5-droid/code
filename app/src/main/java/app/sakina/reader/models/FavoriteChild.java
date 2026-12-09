package app.sakina.reader.models;

import android.os.Parcel;
import android.os.Parcelable;

public class FavoriteChild implements Parcelable {
    public static final Parcelable.Creator<FavoriteChild> CREATOR = new Parcelable.Creator<FavoriteChild>() {
        @Override
        public FavoriteChild createFromParcel(Parcel parcel) {
            return new FavoriteChild(parcel);
        }

        @Override
        public FavoriteChild[] newArray(int i) {
            return new FavoriteChild[i];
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

    @Override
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

    public FavoriteChild() {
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

    @Override
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.id);
        parcel.writeInt(this.suraNum);
        parcel.writeInt(this.ayaNum);
        parcel.writeString(this.note);
        parcel.writeString(this.comment);
    }

    protected FavoriteChild(Parcel parcel) {
        this.id = parcel.readInt();
        this.suraNum = parcel.readInt();
        this.ayaNum = parcel.readInt();
        this.note = parcel.readString();
        this.comment = parcel.readString();
    }
}
