package ing.galgaev.quran.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Point;
import android.os.AsyncTask;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Hadis_Navavi_Activity;
import ing.galgaev.quran.activity.PrefFastBack;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.net.URL;
import java.net.URLConnection;

/* loaded from: classes.dex */
public class PapperAyaPageObjectAdapterOLD extends PagerAdapter {
    static final String D0 = "0";
    static final String D00 = "00";
    static final String IN_DIR = "/";
    static final String PAGE = "page";
    static final String PNG = ".png";
    static String vaiPNGdir;
    private Context ctx;
    private int disHeight;
    private int disWidth;
    private ProgressBar downloadWork;
    private String[] inetPngAdr;
    private ImageView ivStranica;
    private LayoutInflater mInflater;
    ViewPager mViewPager;
    KoranResInst res;
    SharedPreferences sPref;

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return 604;
    }

    public PapperAyaPageObjectAdapterOLD(Context context) {
        this.ctx = context;
        Log.d(DB_GBookmarks.LOG_TAG, "Papper Aya Page Object Adapter Создан");
        this.sPref = context.getSharedPreferences(Hadis_Navavi_Activity.HADISI, 0);
        this.res = KoranResInst.getInstance(this.ctx);
        this.mViewPager = (ViewPager) ((Activity) this.ctx).findViewById(R.id.common_pager);
        vaiPNGdir = VaiFolder.getPath_vaiQuran(this.ctx) + "png";
        File file = new File(vaiPNGdir);
        if (!file.exists()) {
            file.mkdirs();
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Длинна Массива " + this.inetPngAdr.length);
        Display defaultDisplay = ((Activity) this.ctx).getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        this.disWidth = point.x;
        this.disHeight = point.y;
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void notifyDataSetChanged() {
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost notifyDataSetChanged");
        super.notifyDataSetChanged();
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getItemPosition(Object obj) {
        return super.getItemPosition(obj);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
        ((ViewPager) viewGroup).removeView((ScrollView) obj);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public boolean isViewFromObject(View view, Object obj) {
        return view == ((ScrollView) obj);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public Object instantiateItem(ViewGroup viewGroup, int i) {
        this.mInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        View inflate = this.mInflater.inflate(R.layout.quran_papper_main, viewGroup, false);
        inflate.setTag("myQuranPage" + i);
        this.ivStranica = (ImageView) inflate.findViewById(R.id.ivPapperStr);
        this.downloadWork = (ProgressBar) inflate.findViewById(R.id.pbDownloading);
        ((FrameLayout) inflate.findViewById(R.id.FrameLayBackground)).setBackgroundResource(this.ctx.getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, HadisNavaviPageObjectAdapter.DEF_BACKGROUND), "drawable", "ing.galgaev.quran"));
        dobavit(i);
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    private void dobavit(int i) {
        Log.d(DB_GBookmarks.LOG_TAG, "position " + i);
        int i2 = ((i + (-605)) * (-1)) - 1;
        if (!fileExist(i2)) {
            new GetImageTask(i, i2).execute(makeUrlDownload(i2));
        } else {
            setIvImage(i2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setIvImage(int i) {
        this.ivStranica.setImageBitmap(decodeSampledBitmapFromResource(vaiPNGdir + makeFileName(i), this.disWidth, this.disHeight));
    }

    public static Bitmap decodeSampledBitmapFromResource(String str, int i, int i2) {
        Bitmap bitmap;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        options.inPreferredConfig = Bitmap.Config.ALPHA_8;
        try {
            bitmap = BitmapFactory.decodeStream(new FileInputStream(str), null, options);
            try {
                options.inSampleSize = calculateInSampleSize(options, i, i2);
                options.inJustDecodeBounds = false;
                return BitmapFactory.decodeStream(new FileInputStream(str), null, options);
            } catch (FileNotFoundException e) {
                e = e;
                e.printStackTrace();
                return bitmap;
            }
        } catch (FileNotFoundException e2) {
            e = e2;
            bitmap = null;
        }
    }

    public static int calculateInSampleSize(BitmapFactory.Options options, int i, int i2) {
        int i3 = options.outHeight;
        int i4 = options.outWidth;
        Log.d(DB_GBookmarks.LOG_TAG, "imageType " + options.outMimeType);
        int i5 = 1;
        if (i3 > i2 || i4 > i) {
            int i6 = i3 / 2;
            int i7 = i4 / 2;
            while (i6 / i5 > i2 && i7 / i5 > i) {
                i5 *= 2;
            }
        }
        Log.d(DB_GBookmarks.LOG_TAG, "calculateInSampleSize NOW = " + i5);
        return i5;
    }

    private Bitmap makeBitmap(int i) {
        Bitmap bitmap;
        String str = vaiPNGdir + makeFileName(i);
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        Log.d(DB_GBookmarks.LOG_TAG, "  samSize " + calculateInSampleSize(options, this.disWidth, this.disHeight));
        options.inSampleSize = 4;
        try {
            bitmap = BitmapFactory.decodeStream(new FileInputStream(str), null, options);
        } catch (FileNotFoundException e) {
            e.printStackTrace();
            bitmap = null;
        }
        options.inJustDecodeBounds = false;
        try {
            return BitmapFactory.decodeStream(new FileInputStream(str), null, options);
        } catch (FileNotFoundException e2) {
            e2.printStackTrace();
            return bitmap;
        }
    }

    private String makeUrlDownload(int i) {
        Log.d(DB_GBookmarks.LOG_TAG, "POS генерации УРЛ " + i);
        Log.d(DB_GBookmarks.LOG_TAG, "Качать http://android.quran.com/data/width_1260" + makeFileName(i));
        return "http://android.quran.com/data/width_1260" + makeFileName(i);
    }

    private boolean fileExist(int i) {
        Log.d(DB_GBookmarks.LOG_TAG, vaiPNGdir + makeFileName(i));
        if (!new File(vaiPNGdir + makeFileName(i)).exists()) {
            return false;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Качать не будем, файл есть на SD");
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String makeFileName(int i) {
        String valueOf;
        if ((i <= 99) && (i > 9)) {
            valueOf = "0" + i;
        } else if (i <= 9) {
            valueOf = "00" + i;
        } else {
            valueOf = i > 99 ? String.valueOf(i) : null;
        }
        return "/page" + valueOf + ".png";
    }

    private class GetImageTask extends AsyncTask<String, Integer, String> {
        int pagePos;
        int position;

        @Override // android.os.AsyncTask
        protected void onCancelled() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onProgressUpdate(Integer... numArr) {
        }

        GetImageTask(int i, int i2) {
            this.pagePos = i2;
            this.position = i;
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            PapperAyaPageObjectAdapterOLD.this.downloadWork.setVisibility(0);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public String doInBackground(String... strArr) {
            String makeFileName = PapperAyaPageObjectAdapterOLD.this.makeFileName(this.pagePos);
            File file = new File(PapperAyaPageObjectAdapterOLD.vaiPNGdir, makeFileName);
            try {
                URL url = new URL(strArr[0]);
                URLConnection openConnection = url.openConnection();
                openConnection.connect();
                int contentLength = openConnection.getContentLength();
                BufferedInputStream bufferedInputStream = new BufferedInputStream(url.openStream());
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                Log.d(DB_GBookmarks.LOG_TAG, "Загрузка пошла " + makeFileName + " position " + this.position);
                byte[] bArr = new byte[1024];
                long j = 0;
                while (true) {
                    int read = bufferedInputStream.read(bArr);
                    if (read == -1) {
                        break;
                    }
                    j += read;
                    publishProgress(Integer.valueOf((int) ((100 * j) / contentLength)));
                    fileOutputStream.write(bArr, 0, read);
                }
                fileOutputStream.flush();
                fileOutputStream.close();
                bufferedInputStream.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
            return makeFileName;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(String str) {
            PapperAyaPageObjectAdapterOLD.this.setIvImage(this.pagePos);
            Log.d(DB_GBookmarks.LOG_TAG, "Загрузка окончена " + this.position);
        }
    }
}
