package ing.galgaev.quran.adapters;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.First_Main_Activity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.QuranSort_Objs;

/* loaded from: classes.dex */
public class QuranChapterAdapter extends RecyclerView.Adapter<QuranChapterAdapter.ViewHolder> {
    MyAdapterClickListner clickPeredast;
    Context ctx;
    final BitmapFactory.Options options = new BitmapFactory.Options();
    private final int[] snameThemeBuf;
    QuranSort_Objs sortingSuraPos;
    Typeface tfRU;

    public QuranChapterAdapter(Context context, QuranSort_Objs quranSort_Objs, MyAdapterClickListner myAdapterClickListner) {
        this.ctx = context;
        this.clickPeredast = myAdapterClickListner;
        this.sortingSuraPos = quranSort_Objs;
        this.options.inPreferredConfig = Bitmap.Config.ALPHA_8;
        this.tfRU = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_13);
        if (PreferenceManager.getDefaultSharedPreferences(this.ctx).getInt(First_Main_Activity.KEY_MAIN_THEME, 2) == 2) {
            this.snameThemeBuf = QuranChapterRecyclerAdapter.SNAME_WHITE_ADR;
        } else {
            this.snameThemeBuf = QuranChapterRecyclerAdapter.SNAME_BLACK_ADR;
        }
    }

    public void setNewSorting(QuranSort_Objs quranSort_Objs) {
        this.sortingSuraPos = quranSort_Objs;
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quran_chapter_item, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        QuranSort_Objs quranSort_Objs = this.sortingSuraPos;
        if (quranSort_Objs != null) {
            if (!quranSort_Objs.isPlaceALL()) {
                i = this.sortingSuraPos.getPlacePos(i);
            }
            if (this.sortingSuraPos.isSortChrono()) {
                i = this.sortingSuraPos.getPoryadokPos(i);
            }
        }
        viewHolder.textTranscript.setText(KoranResInst.getInstance(this.ctx).getSursTitles_Transliteration()[i]);
        viewHolder.textPerevod.setText(KoranResInst.getInstance(this.ctx).getSursTitles_Perevod()[i]);
        viewHolder.textNumber.setText((i + 1) + "");
        viewHolder.imageSname.setImageBitmap(BitmapFactory.decodeResource(this.ctx.getResources(), this.snameThemeBuf[i], this.options));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        QuranSort_Objs quranSort_Objs = this.sortingSuraPos;
        if (quranSort_Objs != null) {
            return quranSort_Objs.getCount();
        }
        return 114;
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        View.OnClickListener clickListener;
        private ImageView imageSname;
        View.OnLongClickListener longClickListener;
        private TextView textNumber;
        private TextView textPerevod;
        private TextView textTranscript;

        public ViewHolder(View view) {
            super(view);
            this.clickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.QuranChapterAdapter.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    QuranChapterAdapter.this.clickPeredast.simpleClick(ViewHolder.this.getLayoutPosition(), view2);
                }
            };
            this.longClickListener = new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.QuranChapterAdapter.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    QuranChapterAdapter.this.clickPeredast.longClick(ViewHolder.this.getLayoutPosition(), view2);
                    return false;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textPerevod = (TextView) view.findViewById(R.id.tvChapPerevod);
            this.textTranscript = (TextView) view.findViewById(R.id.tvChapTranscrip);
            this.imageSname = (ImageView) view.findViewById(R.id.ivSurName);
            this.textPerevod.setTypeface(QuranChapterAdapter.this.tfRU, 1);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }
    }
}
