package app.sakina.reader.transfer;

import android.content.ContentValues;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.widget.Toast;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.storage.TextDb;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;

public class XmlOutDb {
    private static final String BASE_TABLE_NAME = "tafsir";
    public static final String COLUMN_AYA = "aya";
    public static final String COLUMN_SURA = "sura";
    public static final String COLUMN_TEXT = "text";
    private static final String DB_PATH = "/data/data/app.sakina.reader/databases/";
    private static final int DB_VERSION = 1;
    Context ctx;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;
    private int ID_RAW = 0;
    private final String DB_NAME = TextDb.DB_NAME_KASIR_RU;

    public XmlOutDb(Context context) {
        this.ctx = context;
        start();
    }

    private void start() {
        File file = new File("/data/data/app.sakina.reader/databases/tafkasir.ha");
        if (file.exists()) {
            AppLog.d(BookmarksDb.LOG_TAG, "Удаляем пред. базу");
            file.delete();
        }
        createDB();
    }

    private void copyDataBase() throws IOException {
        AppLog.d(BookmarksDb.LOG_TAG, "База copyDataBase /data/data/app.sakina.reader/databases/tafkasir.ha");
        FileInputStream fileInputStream = new FileInputStream("/data/data/app.sakina.reader/databases/tafkasir.ha");
        FileOutputStream fileOutputStream = new FileOutputStream(AppFolders.getPath_vaiQuran(this.ctx) + TextDb.DB_NAME_KASIR_RU);
        byte[] bArr = new byte[1024];
        while (true) {
            int read = fileInputStream.read(bArr);
            if (read > 0) {
                fileOutputStream.write(bArr, 0, read);
            } else {
                fileOutputStream.flush();
                fileOutputStream.close();
                fileInputStream.close();
                return;
            }
        }
    }

    public void createDB() {
        AppLog.d(BookmarksDb.LOG_TAG, "База адрес /data/data/app.sakina.reader/databases/tafkasir.ha");
        this.mDBHelper = new DBHelper(this.ctx, "/data/data/app.sakina.reader/databases/tafkasir.ha", null, 1);
        this.mDB = this.mDBHelper.getWritableDatabase();
        try {
            copyDataBase();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void close() {
        DBHelper dBHelper = this.mDBHelper;
        if (dBHelper != null) {
            dBHelper.close();
        }
    }

    private class DBHelper extends SQLiteOpenHelper {
        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            NodeList nodeList;
            AppLog.d(BookmarksDb.LOG_TAG, "База СОЗДАНИЕ");
            sQLiteDatabase.execSQL("CREATE TABLE tafsir (_id INTEGER PRIMARY KEY AUTOINCREMENT, sura INTEGER NOT NULL, aya INTEGER NOT NULL, text TEXT);");
            try {
                nodeList = (NodeList) XPathFactory.newInstance().newXPath().evaluate("//string-array", new InputSource(XmlOutDb.this.ctx.getResources().openRawResource(XmlOutDb.this.ID_RAW)), XPathConstants.NODESET);
            } catch (XPathExpressionException e) {
                e.printStackTrace();
                nodeList = null;
            }
            int length = nodeList.getLength();
            AppLog.d(BookmarksDb.LOG_TAG, "n!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! XML !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
            Toast.makeText(XmlOutDb.this.ctx, "всего: " + String.valueOf(length), 0).show();
            if (nodeList != null && length > 0) {
                AppLog.d(BookmarksDb.LOG_TAG, "");
                for (int i = 0; i < length; i++) {
                    NodeList childNodes = nodeList.item(i).getChildNodes();
                    int length2 = childNodes.getLength();
                    int i2 = 0;
                    for (int i3 = 1; i3 < length2; i3 += 2) {
                        i2++;
                        Node item = childNodes.item(i3);
                        item.getTextContent();
                        StringBuilder sb = new StringBuilder();
                        sb.append("n!!!!!!!!! ");
                        int i4 = i + 1;
                        sb.append(i4);
                        sb.append(" : ");
                        sb.append(i2);
                        sb.append("  ");
                        sb.append(item.getTextContent());
                        AppLog.d(BookmarksDb.LOG_TAG, sb.toString());
                        ContentValues contentValues = new ContentValues();
                        contentValues.put("sura", Integer.valueOf(i4));
                        contentValues.put("aya", Integer.valueOf(i2));
                        contentValues.put("text", item.getTextContent());
                        sQLiteDatabase.insert(XmlOutDb.BASE_TABLE_NAME, null, contentValues);
                    }
                }
            }
            AppLog.d(BookmarksDb.LOG_TAG, "База Создана");
        }

        @Override
        public synchronized void close() {
            if (XmlOutDb.this.mDB != null) {
                XmlOutDb.this.mDB.close();
            }
            super.close();
        }

        @Override
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            AppLog.d(BookmarksDb.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
