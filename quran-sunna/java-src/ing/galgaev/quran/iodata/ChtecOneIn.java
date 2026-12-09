package ing.galgaev.quran.iodata;

import android.content.Context;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStreamWriter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class ChtecOneIn {
    private static final String KEY_AYA = "ayah";
    private static final String KEY_CHTEC = "Abdurrahmaan_As-Sudais_192kbps";
    private static final String KEY_SURA = "surah";
    Context ctx;

    public ChtecOneIn(Context context) {
        this.ctx = context;
        start();
    }

    private void start() {
        StringBuilder sb = new StringBuilder();
        try {
            JSONArray sortingJson = sortingJson(loadJSONFromAsset());
            for (int i = 0; i < sortingJson.length(); i++) {
                JSONObject jSONObject = sortingJson.getJSONObject(i);
                sb.append("<integer-array name=\"Abdurrahmaan_As-Sudais_192kbps" + jSONObject.getInt("surah") + "_" + jSONObject.getInt("ayah") + "\">");
                sb.append(System.getProperty("line.separator"));
                JSONArray jSONArray = jSONObject.getJSONArray("segments");
                for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                    sb.append("<item>" + jSONArray.getJSONArray(i2).getInt(2) + "</item>");
                    sb.append(System.getProperty("line.separator"));
                }
                sb.append("</integer-array>");
                sb.append(System.getProperty("line.separator"));
                sb.append(System.getProperty("line.separator"));
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
        writeToFile(sb.toString());
    }

    public String loadJSONFromAsset() {
        try {
            InputStream open = this.ctx.getAssets().open("Abdurrahmaan_As-Sudais_192kbps.json");
            byte[] bArr = new byte[open.available()];
            open.read(bArr);
            open.close();
            return new String(bArr, "UTF-8");
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    private JSONArray sortingJson(String str) {
        JSONArray jSONArray = new JSONArray();
        ArrayList arrayList = new ArrayList();
        try {
            JSONArray jSONArray2 = new JSONArray(str);
            for (int i = 0; i < jSONArray2.length(); i++) {
                arrayList.add(jSONArray2.getJSONObject(i));
            }
            Collections.sort(arrayList, new Comparator<JSONObject>() { // from class: ing.galgaev.quran.iodata.ChtecOneIn.1
                @Override // java.util.Comparator
                public int compare(JSONObject jSONObject, JSONObject jSONObject2) {
                    int i2;
                    try {
                        int compareTo = Integer.valueOf(((Integer) jSONObject.get("surah")).intValue()).compareTo(Integer.valueOf(((Integer) jSONObject2.get("surah")).intValue()));
                        if (compareTo != 0) {
                            return compareTo;
                        }
                        try {
                            return Integer.valueOf(((Integer) jSONObject.get("ayah")).intValue()).compareTo(Integer.valueOf(((Integer) jSONObject2.get("ayah")).intValue()));
                        } catch (JSONException unused) {
                            i2 = compareTo;
                            Log.d(DB_GBookmarks.LOG_TAG, "ошибка fff");
                            return i2;
                        }
                    } catch (JSONException unused2) {
                        i2 = 0;
                    }
                }
            });
            for (int i2 = 0; i2 < jSONArray2.length(); i2++) {
                jSONArray.put(arrayList.get(i2));
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
        return jSONArray;
    }

    public void writeToFile(String str) {
        File file = new File(VaiFolder.getPath_vaiQuran(this.ctx));
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "Abdurrahmaan_As-Sudais_192kbps.txt");
        try {
            file2.createNewFile();
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(fileOutputStream);
            outputStreamWriter.append((CharSequence) str);
            outputStreamWriter.close();
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (IOException e) {
            Log.e("Exception", "File write failed: " + e.toString());
        }
    }
}
