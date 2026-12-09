package app.sakina.reader.adapters;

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
import app.sakina.reader.HomeActivity;
import app.sakina.reader.R;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.models.SortedSurahs;

public class QuranChapterAdapter extends RecyclerView.Adapter<QuranChapterAdapter.ViewHolder> {
    AdapterClickListener clickPeredast;
    Context ctx;
    final BitmapFactory.Options options = new BitmapFactory.Options();
    private final int[] snameThemeBuf;
    SortedSurahs sortingSuraPos;
    Typeface tfRU;

    public QuranChapterAdapter(Context context, SortedSurahs quranSort_Objs, AdapterClickListener myAdapterClickListner) {
        this.ctx = context;
        this.clickPeredast = myAdapterClickListner;
        this.sortingSuraPos = quranSort_Objs;
        this.options.inPreferredConfig = Bitmap.Config.ALPHA_8;
        this.tfRU = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_13);
        if (PreferenceManager.getDefaultSharedPreferences(this.ctx).getInt(HomeActivity.KEY_MAIN_THEME, 2) == 2) {
            this.snameThemeBuf = QuranChapterRecyclerAdapter.SNAME_WHITE_ADR;
        } else {
            this.snameThemeBuf = QuranChapterRecyclerAdapter.SNAME_BLACK_ADR;
        }
    }

    public void setNewSorting(SortedSurahs quranSort_Objs) {
        this.sortingSuraPos = quranSort_Objs;
        notifyDataSetChanged();
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quran_chapter_item, viewGroup, false));
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        SortedSurahs quranSort_Objs = this.sortingSuraPos;
        if (quranSort_Objs != null) {
            if (!quranSort_Objs.isPlaceALL()) {
                i = this.sortingSuraPos.getPlacePos(i);
            }
            if (this.sortingSuraPos.isSortChrono()) {
                i = this.sortingSuraPos.getPoryadokPos(i);
            }
        }
        viewHolder.textTranscript.setText(QuranTextProvider.getInstance(this.ctx).getSursTitles_Transliteration()[i]);
        viewHolder.textPerevod.setText(QuranTextProvider.getInstance(this.ctx).getSursTitles_Perevod()[i]);
        viewHolder.textNumber.setText((i + 1) + "");
        viewHolder.imageSname.setImageBitmap(BitmapFactory.decodeResource(this.ctx.getResources(), this.snameThemeBuf[i], this.options));
    }

    @Override
    public int getItemCount() {
        SortedSurahs quranSort_Objs = this.sortingSuraPos;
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
            this.clickListener = new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    QuranChapterAdapter.this.clickPeredast.simpleClick(ViewHolder.this.getLayoutPosition(), view2);
                }
            };
            this.longClickListener = new View.OnLongClickListener() {
                @Override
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
