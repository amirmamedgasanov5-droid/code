package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.First_Main_Activity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Chapter_item;
import ing.galgaev.quran.tab_frags.QuranFragment;
import java.util.List;

/* loaded from: classes.dex */
public class QuranChapterRecyclerAdapter extends RecyclerView.Adapter<QuranChapterRecyclerAdapter.ViewHolder> {
    public static final int[] SNAME_BLACK_ADR = {R.drawable.sname_1, R.drawable.sname_2, R.drawable.sname_3, R.drawable.sname_4, R.drawable.sname_5, R.drawable.sname_6, R.drawable.sname_7, R.drawable.sname_8, R.drawable.sname_9, R.drawable.sname_10, R.drawable.sname_11, R.drawable.sname_12, R.drawable.sname_13, R.drawable.sname_14, R.drawable.sname_15, R.drawable.sname_16, R.drawable.sname_17, R.drawable.sname_18, R.drawable.sname_19, R.drawable.sname_20, R.drawable.sname_21, R.drawable.sname_22, R.drawable.sname_23, R.drawable.sname_24, R.drawable.sname_25, R.drawable.sname_26, R.drawable.sname_27, R.drawable.sname_28, R.drawable.sname_29, R.drawable.sname_30, R.drawable.sname_31, R.drawable.sname_32, R.drawable.sname_33, R.drawable.sname_34, R.drawable.sname_35, R.drawable.sname_36, R.drawable.sname_37, R.drawable.sname_38, R.drawable.sname_39, R.drawable.sname_40, R.drawable.sname_41, R.drawable.sname_42, R.drawable.sname_43, R.drawable.sname_44, R.drawable.sname_45, R.drawable.sname_46, R.drawable.sname_47, R.drawable.sname_48, R.drawable.sname_49, R.drawable.sname_50, R.drawable.sname_51, R.drawable.sname_52, R.drawable.sname_53, R.drawable.sname_54, R.drawable.sname_55, R.drawable.sname_56, R.drawable.sname_57, R.drawable.sname_58, R.drawable.sname_59, R.drawable.sname_60, R.drawable.sname_61, R.drawable.sname_62, R.drawable.sname_63, R.drawable.sname_64, R.drawable.sname_65, R.drawable.sname_66, R.drawable.sname_67, R.drawable.sname_68, R.drawable.sname_69, R.drawable.sname_70, R.drawable.sname_71, R.drawable.sname_72, R.drawable.sname_73, R.drawable.sname_74, R.drawable.sname_75, R.drawable.sname_76, R.drawable.sname_77, R.drawable.sname_78, R.drawable.sname_79, R.drawable.sname_80, R.drawable.sname_81, R.drawable.sname_82, R.drawable.sname_83, R.drawable.sname_84, R.drawable.sname_85, R.drawable.sname_86, R.drawable.sname_87, R.drawable.sname_88, R.drawable.sname_89, R.drawable.sname_90, R.drawable.sname_91, R.drawable.sname_92, R.drawable.sname_93, R.drawable.sname_94, R.drawable.sname_95, R.drawable.sname_96, R.drawable.sname_97, R.drawable.sname_98, R.drawable.sname_99, R.drawable.sname_100, R.drawable.sname_101, R.drawable.sname_102, R.drawable.sname_103, R.drawable.sname_104, R.drawable.sname_105, R.drawable.sname_106, R.drawable.sname_107, R.drawable.sname_108, R.drawable.sname_109, R.drawable.sname_110, R.drawable.sname_111, R.drawable.sname_112, R.drawable.sname_113, R.drawable.sname_114};
    public static final int[] SNAME_WHITE_ADR = {R.drawable.sname_1_t, R.drawable.sname_2_t, R.drawable.sname_3_t, R.drawable.sname_4_t, R.drawable.sname_5_t, R.drawable.sname_6_t, R.drawable.sname_7_t, R.drawable.sname_8_t, R.drawable.sname_9_t, R.drawable.sname_10_t, R.drawable.sname_11_t, R.drawable.sname_12_t, R.drawable.sname_13_t, R.drawable.sname_14_t, R.drawable.sname_15_t, R.drawable.sname_16_t, R.drawable.sname_17_t, R.drawable.sname_18_t, R.drawable.sname_19_t, R.drawable.sname_20_t, R.drawable.sname_21_t, R.drawable.sname_22_t, R.drawable.sname_23_t, R.drawable.sname_24_t, R.drawable.sname_25_t, R.drawable.sname_26_t, R.drawable.sname_27_t, R.drawable.sname_28_t, R.drawable.sname_29_t, R.drawable.sname_30_t, R.drawable.sname_31_t, R.drawable.sname_32_t, R.drawable.sname_33_t, R.drawable.sname_34_t, R.drawable.sname_35_t, R.drawable.sname_36_t, R.drawable.sname_37_t, R.drawable.sname_38_t, R.drawable.sname_39_t, R.drawable.sname_40_t, R.drawable.sname_41_t, R.drawable.sname_42_t, R.drawable.sname_43_t, R.drawable.sname_44_t, R.drawable.sname_45_t, R.drawable.sname_46_t, R.drawable.sname_47_t, R.drawable.sname_48_t, R.drawable.sname_49_t, R.drawable.sname_50_t, R.drawable.sname_51_t, R.drawable.sname_52_t, R.drawable.sname_53_t, R.drawable.sname_54_t, R.drawable.sname_55_t, R.drawable.sname_56_t, R.drawable.sname_57_t, R.drawable.sname_58_t, R.drawable.sname_59_t, R.drawable.sname_60_t, R.drawable.sname_61_t, R.drawable.sname_62_t, R.drawable.sname_63_t, R.drawable.sname_64_t, R.drawable.sname_65_t, R.drawable.sname_66_t, R.drawable.sname_67_t, R.drawable.sname_68_t, R.drawable.sname_69_t, R.drawable.sname_70_t, R.drawable.sname_71_t, R.drawable.sname_72_t, R.drawable.sname_73_t, R.drawable.sname_74_t, R.drawable.sname_75_t, R.drawable.sname_76_t, R.drawable.sname_77_t, R.drawable.sname_78_t, R.drawable.sname_79_t, R.drawable.sname_80_t, R.drawable.sname_81_t, R.drawable.sname_82_t, R.drawable.sname_83_t, R.drawable.sname_84_t, R.drawable.sname_85_t, R.drawable.sname_86_t, R.drawable.sname_87_t, R.drawable.sname_88_t, R.drawable.sname_89_t, R.drawable.sname_90_t, R.drawable.sname_91_t, R.drawable.sname_92_t, R.drawable.sname_93_t, R.drawable.sname_94_t, R.drawable.sname_95_t, R.drawable.sname_96_t, R.drawable.sname_97_t, R.drawable.sname_98_t, R.drawable.sname_99_t, R.drawable.sname_100_t, R.drawable.sname_101_t, R.drawable.sname_102_t, R.drawable.sname_103_t, R.drawable.sname_104_t, R.drawable.sname_105_t, R.drawable.sname_106_t, R.drawable.sname_107_t, R.drawable.sname_108_t, R.drawable.sname_109_t, R.drawable.sname_110_t, R.drawable.sname_111_t, R.drawable.sname_112_t, R.drawable.sname_113_t, R.drawable.sname_114_t};
    List<Chapter_item> allItems;
    MyAdapterClickListner clickPeredast;
    Context ctx;
    int lasSura;
    final BitmapFactory.Options options = new BitmapFactory.Options();
    SharedPreferences sPref;
    int[] snameThemeBuf;
    Typeface tfRU;

    public QuranChapterRecyclerAdapter(Context context, List<Chapter_item> list, MyAdapterClickListner myAdapterClickListner, SharedPreferences sharedPreferences) {
        this.ctx = context;
        this.allItems = list;
        this.clickPeredast = myAdapterClickListner;
        this.sPref = sharedPreferences;
        this.lasSura = sharedPreferences.getInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, 1);
        this.options.inPreferredConfig = Bitmap.Config.ALPHA_8;
        this.tfRU = Typeface.createFromAsset(context.getAssets(), MenuF_Fonts.RU_FONT_13);
        if (sharedPreferences.getInt(First_Main_Activity.KEY_MAIN_THEME, 2) == 2) {
            this.snameThemeBuf = SNAME_WHITE_ADR;
        } else {
            this.snameThemeBuf = SNAME_BLACK_ADR;
        }
    }

    public void setChapList(List<Chapter_item> list) {
        this.allItems = list;
        notifyDataSetChanged();
    }

    public void setLastSura() {
        this.lasSura = this.sPref.getInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, 1);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quran_chapter_item, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.textTranscript.setText(this.allItems.get(i).getName_Trans());
        viewHolder.textPerevod.setText(this.allItems.get(i).getName_RU());
        viewHolder.textNumber.setText((this.allItems.get(i).getPos_num() + 1) + "");
        viewHolder.imageSname.setImageBitmap(BitmapFactory.decodeResource(this.ctx.getResources(), this.snameThemeBuf[this.allItems.get(i).getPos_num()], this.options));
        if (this.lasSura == this.allItems.get(i).getPos_num() + 1) {
            viewHolder.itemView.setBackgroundResource(R.drawable.visual_help_display_bootoms2);
        } else {
            viewHolder.itemView.setBackgroundResource(0);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.allItems.size();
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
            this.clickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.QuranChapterRecyclerAdapter.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    QuranChapterRecyclerAdapter.this.clickPeredast.simpleClick(QuranChapterRecyclerAdapter.this.allItems.get(ViewHolder.this.getLayoutPosition()).getPos_num(), view2);
                }
            };
            this.longClickListener = new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.QuranChapterRecyclerAdapter.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    QuranChapterRecyclerAdapter.this.clickPeredast.longClick(QuranChapterRecyclerAdapter.this.allItems.get(ViewHolder.this.getLayoutPosition()).getPos_num(), view2);
                    return false;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textPerevod = (TextView) view.findViewById(R.id.tvChapPerevod);
            this.textTranscript = (TextView) view.findViewById(R.id.tvChapTranscrip);
            this.imageSname = (ImageView) view.findViewById(R.id.ivSurName);
            this.textPerevod.setTypeface(QuranChapterRecyclerAdapter.this.tfRU, 1);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }
    }
}
