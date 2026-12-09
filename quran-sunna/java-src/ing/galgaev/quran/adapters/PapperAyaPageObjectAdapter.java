package ing.galgaev.quran.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RectF;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.AsyncTask;
import android.os.Build;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import ing.galgaev.quran.Q_PaperPage;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.PrefFastBack;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.database.DB_RectForHafsMushaf;
import ing.galgaev.quran.database.DB_RectForWarshMushaf;
import ing.galgaev.quran.download.MyFileChecker;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.lang.ref.WeakReference;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;

/* loaded from: classes.dex */
public class PapperAyaPageObjectAdapter extends PagerAdapter {
    static final String IN_DIR = "/";
    private static boolean isNightMode = true;
    static String vaiPNGdir;
    private int bitmapHeightAfterScaling;
    private final OkHttpClient client = new OkHttpClient();
    private Context ctx;
    private int disHeight;
    private int disWidth;
    private ProgressBar downloadWork;
    private MyFileChecker fileChecker;
    FrameLayout frameLayBack;
    private ImageView ivStranica;
    private View leftPage;
    private LayoutInflater mInflater;
    Q_PaperPage.Content mViewPager;
    private int mushaf_ver;
    private RectF[] myRects;
    DB_RectForHafsMushaf rectHafsDB;
    DB_RectForWarshMushaf rectWarshDB;
    KoranResInst res;
    private View rightPage;
    SharedPreferences sPref;
    private TextView tvNum;

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return 604;
    }

    public void kill_PrepareForGarbageCollector() {
        this.ctx = null;
        this.mInflater = null;
        this.sPref = null;
        this.res = null;
        this.mViewPager = null;
        this.frameLayBack = null;
        this.downloadWork = null;
    }

    public int getImageHeight() {
        return this.bitmapHeightAfterScaling;
    }

    public int getDisplayHeight() {
        return this.disHeight;
    }

    public RectF[] playingNow(int i, int i2, int i3) {
        RectF[] rectFArr = {new RectF(0.0f, 0.0f, 0.0f, 0.0f)};
        int i4 = -1;
        if (i3 == -1) {
            return rectFArr;
        }
        this.myRects = rectFArr;
        Cursor cursor = null;
        int i5 = this.mushaf_ver;
        if (i5 == 1) {
            cursor = this.rectHafsDB.getRectForAyah(i, i2, i3);
        } else if (i5 == 6) {
            cursor = this.rectWarshDB.getRectForAyah(i, i2, i3);
        }
        if (cursor != null && cursor.getCount() > 0) {
            this.myRects = new RectF[cursor.getCount()];
            cursor.moveToFirst();
            do {
                Log.d(DB_GBookmarks.LOG_TAG, "Данные, rowid: " + cursor.getInt(0));
                i4++;
                this.myRects[i4] = new RectF((float) cursor.getInt(1), (float) cursor.getInt(2), (float) cursor.getInt(3), (float) cursor.getInt(4));
            } while (cursor.moveToNext());
            cursor.close();
        } else if (cursor != null) {
            cursor.close();
        }
        return this.myRects;
    }

    public PapperAyaPageObjectAdapter(Context context) {
        this.ctx = context;
        Log.d(DB_GBookmarks.LOG_TAG, "Papper Aya Page Object Adapter Создан");
        this.sPref = context.getSharedPreferences("pref_QuranPapper", 0);
        this.res = KoranResInst.getInstance(this.ctx);
        this.mViewPager = (Q_PaperPage.Content) ((Activity) this.ctx).findViewById(R.id.content);
        fileModel();
        isNightMode = this.sPref.getBoolean("night_mode", false);
        Display defaultDisplay = ((Activity) this.ctx).getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        this.disWidth = point.x;
        this.disHeight = point.y;
    }

    private void fileModel() {
        this.fileChecker = new MyFileChecker(this.ctx);
        vaiPNGdir = VaiFolder.getPath_vaiQuran(this.ctx) + "png";
        this.mushaf_ver = this.sPref.getInt(Q_PaperPage.PAPPER_QURAN_MUSHAF_KEY, 1);
        int i = this.mushaf_ver;
        if (i == 1) {
            this.rectHafsDB = new DB_RectForHafsMushaf(this.ctx);
        } else if (i == 6) {
            this.rectWarshDB = new DB_RectForWarshMushaf(this.ctx);
        }
        vaiPNGdir += PNG_Paper_Service.setMushafDirectory(this.mushaf_ver);
        File file = new File(vaiPNGdir);
        if (file.exists()) {
            return;
        }
        file.mkdirs();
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
        this.frameLayBack = (FrameLayout) inflate.findViewById(R.id.FrameLayBackground);
        this.leftPage = inflate.findViewById(R.id.leftPage);
        this.rightPage = inflate.findViewById(R.id.rightPage);
        this.tvNum = (TextView) inflate.findViewById(R.id.tvPageNum);
        setPageSide(i);
        this.frameLayBack.setTag("framePage" + i);
        this.ivStranica = (ImageView) inflate.findViewById(R.id.ivPapperStr);
        this.ivStranica.setTag("ivPage" + i);
        Log.d(DB_GBookmarks.LOG_TAG, "ivPage Tag = " + i);
        this.ivStranica.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.PapperAyaPageObjectAdapter.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Log.d(DB_GBookmarks.LOG_TAG, "ivStranica ivStranica ivStranica  : ");
                PapperAyaPageObjectAdapter.this.mViewPager.myClick();
            }
        });
        this.downloadWork = (ProgressBar) inflate.findViewById(R.id.pbDownloading);
        this.downloadWork.setTag("progressPage" + i);
        if (isNightMode) {
            this.frameLayBack.setBackgroundResource(R.drawable.back_41);
        } else {
            if ((this.mushaf_ver != 4) & (this.mushaf_ver != 2) & (this.mushaf_ver != 6)) {
                this.frameLayBack.setBackgroundResource(this.ctx.getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, HadisNavaviPageObjectAdapter.DEF_BACKGROUND), "drawable", "ing.galgaev.quran"));
            }
        }
        dobavit(i);
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    private void setPageSide(int i) {
        if (i % 2 == 0) {
            this.rightPage.setVisibility(8);
        } else {
            this.leftPage.setVisibility(8);
        }
    }

    private void dobavit(int i) {
        Log.d(DB_GBookmarks.LOG_TAG, "position " + i);
        int i2 = ((i + (-605)) * (-1)) - 1;
        this.tvNum.setText(i2 + "");
        if (!fileExist(i2)) {
            inetCheck_download(i, i2);
        } else {
            new BitmapWorkerTask(this.ivStranica, i).execute(Integer.valueOf(i2));
        }
    }

    private void inetCheck_download(int i, final int i2) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            this.downloadWork.setVisibility(0);
            try {
                okHttp(PNG_Paper_Service.makeUrlDownload(this.mushaf_ver, i2), PNG_Paper_Service.makeFileName(i2), i, i2);
                return;
            } catch (Exception e) {
                e.printStackTrace();
                return;
            }
        }
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.adapters.PapperAyaPageObjectAdapter.2
            @Override // java.lang.Runnable
            public void run() {
                Toast.makeText(PapperAyaPageObjectAdapter.this.ctx, "Страницы " + i2 + " нет на SD\nи нет Интернета (скачать)", 0).show();
            }
        });
    }

    public static Bitmap decodeSampledBitmapFromResource(String str, int i, int i2) {
        Bitmap bitmap;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        options.inPreferredConfig = Bitmap.Config.ARGB_8888;
        options.inMutable = true;
        try {
            bitmap = BitmapFactory.decodeStream(new FileInputStream(str), null, options);
        } catch (FileNotFoundException e) {
            e = e;
            bitmap = null;
        }
        try {
            options.inSampleSize = calculateInSampleSize(options, i, i2);
            options.inJustDecodeBounds = false;
            return BitmapFactory.decodeStream(new FileInputStream(str), null, options);
        } catch (FileNotFoundException e2) {
            e = e2;
            e.printStackTrace();
            return bitmap;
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

    public Bitmap invert(Bitmap bitmap) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_4444);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint();
        ColorMatrix colorMatrix = new ColorMatrix();
        colorMatrix.setSaturation(0.0f);
        ColorMatrix colorMatrix2 = new ColorMatrix();
        colorMatrix2.set(new float[]{-1.0f, 0.0f, 0.0f, 0.0f, 255.0f, 0.0f, -1.0f, 0.0f, 0.0f, 255.0f, 0.0f, 0.0f, -1.0f, 0.0f, 255.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f});
        colorMatrix2.preConcat(colorMatrix);
        paint.setColorFilter(new ColorMatrixColorFilter(colorMatrix2));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        return createBitmap;
    }

    public static Bitmap invertColor(Bitmap bitmap) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_4444);
        int height = bitmap.getHeight();
        int width = bitmap.getWidth();
        for (int i = 0; i < height; i++) {
            for (int i2 = 0; i2 < width; i2++) {
                int pixel = bitmap.getPixel(i2, i);
                createBitmap.setPixel(i2, i, Color.argb(Color.alpha(pixel), 255 - Color.red(pixel), 255 - Color.green(pixel), 255 - Color.blue(pixel)));
            }
        }
        return createBitmap;
    }

    private boolean fileExist(int i) {
        Log.d(DB_GBookmarks.LOG_TAG, vaiPNGdir + PNG_Paper_Service.makeFileName(i));
        if (!new File(vaiPNGdir + PNG_Paper_Service.makeFileName(i)).exists()) {
            return false;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Качать не будем, файл есть на SD");
        return true;
    }

    private void okHttp(String str, String str2, final int i, final int i2) throws Exception {
        final String str3 = vaiPNGdir + "/" + str2;
        this.client.newCall(new Request.Builder().url(str).build()).enqueue(new Callback() { // from class: ing.galgaev.quran.adapters.PapperAyaPageObjectAdapter.3
            @Override // okhttp3.Callback
            public void onFailure(Call call, IOException iOException) {
                iOException.printStackTrace();
            }

            @Override // okhttp3.Callback
            public void onResponse(Call call, Response response) throws IOException {
                if (!response.isSuccessful()) {
                    throw new IOException("Failed to download file: " + response);
                }
                FileOutputStream fileOutputStream = new FileOutputStream(str3);
                fileOutputStream.write(response.body().bytes());
                fileOutputStream.close();
                PapperAyaPageObjectAdapter.this.refreshPage(i, i2);
            }
        });
    }

    void refreshPage(final int i, final int i2) {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.adapters.-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c
            @Override // java.lang.Runnable
            public final void run() {
                PapperAyaPageObjectAdapter.this.lambda$refreshPage$0$PapperAyaPageObjectAdapter(i, i2);
            }
        });
    }

    public /* synthetic */ void lambda$refreshPage$0$PapperAyaPageObjectAdapter(int i, int i2) {
        try {
            new BitmapWorkerTask((ImageView) this.mViewPager.findViewWithTag("ivPage" + i), i).execute(Integer.valueOf(i2));
        } catch (NullPointerException unused) {
            notifyDataSetChanged();
        }
    }

    class BitmapWorkerTask extends AsyncTask<Integer, Void, Bitmap> {
        private final WeakReference<ImageView> imageViewReference;
        private int position;
        private int revPos = 0;

        public BitmapWorkerTask(ImageView imageView, int i) {
            this.imageViewReference = new WeakReference<>(imageView);
            this.position = i;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public Bitmap doInBackground(Integer... numArr) {
            this.revPos = numArr[0].intValue();
            String str = PapperAyaPageObjectAdapter.vaiPNGdir + PNG_Paper_Service.makeFileName(this.revPos);
            if (PapperAyaPageObjectAdapter.isNightMode) {
                if ((PapperAyaPageObjectAdapter.this.mushaf_ver == 6) | (PapperAyaPageObjectAdapter.this.mushaf_ver == 2)) {
                    return PapperAyaPageObjectAdapter.invertColor(PapperAyaPageObjectAdapter.decodeSampledBitmapFromResource(str, PapperAyaPageObjectAdapter.this.disWidth, PapperAyaPageObjectAdapter.this.disHeight));
                }
                PapperAyaPageObjectAdapter papperAyaPageObjectAdapter = PapperAyaPageObjectAdapter.this;
                return papperAyaPageObjectAdapter.invert(PapperAyaPageObjectAdapter.decodeSampledBitmapFromResource(str, papperAyaPageObjectAdapter.disWidth, PapperAyaPageObjectAdapter.this.disHeight));
            }
            return PapperAyaPageObjectAdapter.decodeSampledBitmapFromResource(str, PapperAyaPageObjectAdapter.this.disWidth, PapperAyaPageObjectAdapter.this.disHeight);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(Bitmap bitmap) {
            WeakReference<ImageView> weakReference = this.imageViewReference;
            if (weakReference == null || bitmap == null) {
                return;
            }
            ImageView imageView = weakReference.get();
            Log.d(DB_GBookmarks.LOG_TAG, "  Bitmap hight " + bitmap.getHeight());
            PapperAyaPageObjectAdapter.this.bitmapHeightAfterScaling = bitmap.getHeight();
            if (imageView != null) {
                if (PapperAyaPageObjectAdapter.this.mushaf_ver == 1 || PapperAyaPageObjectAdapter.this.mushaf_ver == 6) {
                    if (Build.VERSION.SDK_INT >= 19) {
                        PapperAyaPageObjectAdapter.this.selectPlayingAya(bitmap);
                    } else {
                        PapperAyaPageObjectAdapter.this.selectPlayingAyaOldHighlight(bitmap);
                    }
                }
                imageView.setImageBitmap(bitmap);
                try {
                    ProgressBar progressBar = (ProgressBar) PapperAyaPageObjectAdapter.this.mViewPager.findViewWithTag("progressPage" + this.position);
                    if (progressBar != null) {
                        progressBar.setVisibility(8);
                    }
                } catch (NullPointerException unused) {
                    PapperAyaPageObjectAdapter.this.notifyDataSetChanged();
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void selectPlayingAyaOldHighlight(Bitmap bitmap) {
        Canvas canvas = new Canvas(bitmap);
        Paint paint = new Paint(1);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(-12303292);
        paint.setAlpha(31);
        if (this.myRects == null) {
            return;
        }
        Path path = new Path();
        path.reset();
        int i = 0;
        while (true) {
            RectF[] rectFArr = this.myRects;
            if (i >= rectFArr.length) {
                canvas.drawPath(path, paint);
                return;
            }
            if (rectFArr[i].top != 0.0f || this.myRects[i].left != 0.0f || this.myRects[i].right != 0.0f || this.myRects[i].bottom != 0.0f) {
                path.addRect(this.myRects[i], Path.Direction.CCW);
            }
            i++;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void selectPlayingAya(Bitmap bitmap) {
        Canvas canvas = new Canvas(bitmap);
        Paint paint = new Paint();
        int i = 0;
        paint.setColor(0);
        paint.setStrokeWidth(10.0f);
        Paint paint2 = new Paint();
        paint2.setColor(0);
        paint2.setStrokeWidth(10.0f);
        Path path = new Path();
        if (this.myRects == null) {
            return;
        }
        Path path2 = new Path();
        path2.reset();
        while (true) {
            RectF[] rectFArr = this.myRects;
            if (i >= rectFArr.length) {
                path.reset();
                path.addPath(path2);
                path.setFillType(Path.FillType.INVERSE_EVEN_ODD);
                canvas.drawPath(path2, paint);
                canvas.drawPath(path, paint2);
                canvas.clipPath(path);
                canvas.drawColor(-1509949440);
                return;
            }
            if (rectFArr[i].top != 0.0f || this.myRects[i].left != 0.0f || this.myRects[i].right != 0.0f || this.myRects[i].bottom != 0.0f) {
                Path path3 = new Path();
                path3.reset();
                path3.addRect(this.myRects[i], Path.Direction.CCW);
                path2.op(path3, Path.Op.UNION);
            }
            i++;
        }
    }

    public void selectAudioAya(int i) {
        int i2 = ((i - 605) * (-1)) - 1;
        Log.d(DB_GBookmarks.LOG_TAG, "selectAyaOnThePage = " + i2);
        refreshPage(i2, i);
    }

    public void ChangeBackViewPagerLogic(int i) {
        if (isNightMode) {
            return;
        }
        int identifier = this.ctx.getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, HadisNavaviPageObjectAdapter.DEF_BACKGROUND), "drawable", "ing.galgaev.quran");
        int currentItem = this.mViewPager.getCurrentItem();
        FrameLayout frameLayout = (FrameLayout) this.mViewPager.findViewWithTag("framePage" + currentItem);
        if (frameLayout != null) {
            frameLayout.setBackgroundResource(identifier);
        }
        Q_PaperPage.Content content = this.mViewPager;
        StringBuilder sb = new StringBuilder();
        sb.append("framePage");
        sb.append(currentItem - 1);
        FrameLayout frameLayout2 = (FrameLayout) content.findViewWithTag(sb.toString());
        if (frameLayout2 != null) {
            frameLayout2.setBackgroundResource(identifier);
        }
        FrameLayout frameLayout3 = (FrameLayout) this.mViewPager.findViewWithTag("framePage" + (currentItem + 1));
        if (frameLayout3 != null) {
            frameLayout3.setBackgroundResource(identifier);
        }
    }
}
