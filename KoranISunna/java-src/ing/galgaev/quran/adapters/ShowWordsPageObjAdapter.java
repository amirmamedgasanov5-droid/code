package ing.galgaev.quran.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Editable;
import android.text.Html;
import android.text.TextWatcher;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.GrammaInfaHelper;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.database.DB_Corpus;
import ing.galgaev.quran.database.DB_Doshlorg;
import ing.galgaev.quran.objects.GramFromdb;
import ing.galgaev.quran.objects.GramWordFinalResult;
import ing.galgaev.quran.saview.SaViewPager;
import java.util.List;

/* loaded from: classes.dex */
public class ShowWordsPageObjAdapter extends PagerAdapter {
    static final String TAG_TV_ON_PAGE = "tv_new_find";
    List<GramFromdb> ayaGrammar;
    String[] ayaWords;
    List<String> ayaWordsRU;
    private Context ctx;
    DB_Corpus db_grammatic;
    DB_Doshlorg db_slovar;
    private EditText et_find_txt;
    GrammaInfaHelper grammaInfa;
    private ViewGroup mCurrentView;
    private LayoutInflater mInflater;
    KoranResInst res;
    Typeface tfAr;
    TextView tv_SO_arab;
    TextView tv_SO_arab_all;
    TextView tv_SO_trans_Word;
    TextView tv_SO_trans_all;
    TextView tv_end;
    TextView tv_infa;
    TextView tv_slovar;
    final String baranovFullW = "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"Арабско-русский словарь\"</i></font> - <font color=\"#FF6666\">Совпадение</font></small>";
    final String baranovRootW = "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"Арабско-русский словарь\"</i></font> - <font color=\"#FFBB00\">Корень</font></small>";
    final String baranovLemmaW = "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"Арабско-русский словарь\"</i></font> - <font color=\"#EC5FDF\">Лемма</font></small>";

    public ShowWordsPageObjAdapter(Context context, String[] strArr, List<String> list, DB_Doshlorg dB_Doshlorg, DB_Corpus dB_Corpus, List<GramFromdb> list2) {
        this.ctx = context;
        this.db_slovar = dB_Doshlorg;
        this.db_grammatic = dB_Corpus;
        this.ayaWords = strArr;
        this.ayaWordsRU = list;
        this.ayaGrammar = list2;
        Log.d(DB_GBookmarks.LOG_TAG, "Создан ShowWordsPageObjAdapter");
        this.res = KoranResInst.getInstance(this.ctx);
        this.tfAr = Typeface.createFromAsset(this.ctx.getAssets(), "fonts/Quran_8.ttf");
        this.grammaInfa = new GrammaInfaHelper(list2);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return this.ayaWords.length;
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void notifyDataSetChanged() {
        Log.d(DB_GBookmarks.LOG_TAG, "ShowWordsPageObjAdapter notifyDataSetChanged");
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
        View inflate = this.mInflater.inflate(R.layout.show_in_zubri_other, viewGroup, false);
        inflate.setTag(SaViewPager.TAG_FIND_PAGE + i);
        this.tv_SO_arab_all = (TextView) inflate.findViewById(R.id.tv_SO_arab_all);
        this.tv_SO_arab_all.setTypeface(this.tfAr);
        this.tv_SO_arab_all.setVisibility(8);
        this.tv_SO_trans_all = (TextView) inflate.findViewById(R.id.tv_SO_trans_all);
        this.tv_SO_trans_all.setVisibility(8);
        this.tv_SO_arab = (TextView) inflate.findViewById(R.id.tv_SO_arab);
        this.tv_SO_arab.setTypeface(this.tfAr);
        this.tv_SO_trans_Word = (TextView) inflate.findViewById(R.id.tv_SO_trans_word);
        this.et_find_txt = (EditText) inflate.findViewById(R.id.ed_find_arab_word);
        this.tv_infa = (TextView) inflate.findViewById(R.id.tv_SO_infa);
        this.tv_slovar = (TextView) inflate.findViewById(R.id.tv_SO_slovar);
        this.tv_slovar.setTag(TAG_TV_ON_PAGE);
        this.tv_end = (TextView) inflate.findViewById(R.id.tv_SO_end);
        this.tv_end.setVisibility(8);
        try {
            dobavit(i);
        } catch (IndexOutOfBoundsException e) {
            e.printStackTrace();
        }
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    private void dobavit(int i) {
        String str;
        final String str2;
        String[] strArr = this.ayaWords;
        int length = ((i - strArr.length) * (-1)) - 1;
        String str3 = strArr[length];
        if (this.ayaWordsRU.get(length).equals("*")) {
            this.tv_SO_trans_Word.setText(this.ayaWordsRU.get(length - 1));
        } else {
            this.tv_SO_trans_Word.setText(this.ayaWordsRU.get(length));
        }
        GramWordFinalResult wordInfo = this.grammaInfa.getWordInfo(length);
        this.tv_SO_arab.setText(wordInfo.wAr);
        wordInfo.partsRu.append((CharSequence) System.getProperty("line.separator")).append((CharSequence) wordInfo.moreInfa);
        this.tv_infa.setText(wordInfo.partsRu);
        String root_ar = this.ayaGrammar.get(length).getRoot_ar();
        String lemma = this.ayaGrammar.get(length).getLemma();
        String wordDicTrans = this.db_slovar.getWordDicTrans(root_ar, "root");
        Log.d(DB_GBookmarks.LOG_TAG, "КОРЕНЬ  =" + wordDicTrans);
        String wordDicTrans2 = this.db_slovar.getWordDicTrans(lemma, DB_Doshlorg.COLUMN_LETTERS);
        Log.d(DB_GBookmarks.LOG_TAG, "ЛЕММА  =" + wordDicTrans2);
        if (root_ar.length() > 0 && wordDicTrans.length() > 70) {
            Log.d(DB_GBookmarks.LOG_TAG, "-СЛОВАРЬ КОРЕНЬ " + root_ar);
            str = wordDicTrans + "</font>";
            this.et_find_txt.setText(Html.fromHtml("<font color=\"#FFBB00\">" + root_ar + "</font>"));
            str2 = "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"Арабско-русский словарь\"</i></font> - <font color=\"#FFBB00\">Корень</font></small>";
        } else if (lemma != null && lemma.length() > 0 && wordDicTrans2.length() > 70) {
            Log.d(DB_GBookmarks.LOG_TAG, "-СЛОВАРЬ Лемма " + lemma);
            this.et_find_txt.setText(Html.fromHtml("<font color=\"#EC5FDF\">" + lemma + "</font>"));
            str2 = "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"Арабско-русский словарь\"</i></font> - <font color=\"#EC5FDF\">Лемма</font></small>";
            str = wordDicTrans2 + "</font>";
        } else {
            Log.d(DB_GBookmarks.LOG_TAG, "-СЛОВАРЬ Все возможное " + root_ar);
            String wordDicTrans3 = this.db_slovar.getWordDicTrans(root_ar, "word");
            Log.d(DB_GBookmarks.LOG_TAG, "slovarRU = " + wordDicTrans3);
            if (wordDicTrans3 != null && wordDicTrans3.length() == 0) {
                Log.d(DB_GBookmarks.LOG_TAG, "-СЛОВАРЬ Все возможное Лемма " + lemma);
                wordDicTrans3 = this.db_slovar.getWordDicTrans(lemma, "word");
            }
            if (wordDicTrans3 == null || wordDicTrans3.length() != 0) {
                str = wordDicTrans3;
            } else {
                Log.d(DB_GBookmarks.LOG_TAG, "-СЛОВАРЬ Все возможное Слово " + str3);
                str = this.db_slovar.getWordDicTrans(str3, "word");
            }
            this.et_find_txt.setText(str3);
            str2 = "<br/>&nbsp;&nbsp;&nbsp;&nbsp;<small><font color=\"#ade6ac\"><i>\"Арабско-русский словарь\"</i></font> - <font color=\"#FF6666\">Совпадение</font></small>";
        }
        String replace = str.replace(";", "<br>&#8206;");
        if (replace.length() > 2) {
            this.tv_slovar.setText(Html.fromHtml(str2 + UtilsTime.PROBEL + replace));
        } else {
            this.tv_slovar.setVisibility(8);
        }
        this.et_find_txt.addTextChangedListener(new TextWatcher() { // from class: ing.galgaev.quran.adapters.ShowWordsPageObjAdapter.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                String replace2 = ShowWordsPageObjAdapter.this.db_slovar.getWordDicTrans(editable.toString(), "word").replace(";", "<br>");
                if (ShowWordsPageObjAdapter.this.mCurrentView != null) {
                    TextView textView = (TextView) ShowWordsPageObjAdapter.this.mCurrentView.findViewById(R.id.tv_SO_slovar);
                    textView.setVisibility(0);
                    if (replace2.length() > 1) {
                        textView.setText(Html.fromHtml(str2 + replace2));
                    } else {
                        textView.setText("");
                    }
                }
                Log.d(DB_GBookmarks.LOG_TAG, editable.toString());
            }
        });
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
        this.mCurrentView = (ViewGroup) obj;
    }
}
