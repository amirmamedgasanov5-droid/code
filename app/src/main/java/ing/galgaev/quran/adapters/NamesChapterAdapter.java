package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.Intent;
import android.graphics.Typeface;
import android.media.MediaPlayer;
import android.text.Html;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Names_Activity;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Chapter_item;
import java.util.List;

/* loaded from: classes.dex */
public class NamesChapterAdapter extends RecyclerView.Adapter<NamesChapterAdapter.ViewHolder> {
    List<Chapter_item> allItems;
    Context ctx;
    Typeface fontAR;
    Typeface fontNUM;
    Typeface fontRU;
    Typeface fontTRANS;
    private int mBackground;
    private final TypedValue mTypedValue = new TypedValue();
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.adapters.NamesChapterAdapter.1
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            mediaPlayer.reset();
            mediaPlayer.release();
        }
    };
    int[] pageCorector;

    public NamesChapterAdapter(Context context, List<Chapter_item> list) {
        this.ctx = context;
        this.allItems = list;
        getResourceForChapter();
        context.getTheme().resolveAttribute(R.attr.selectableItemBackground, this.mTypedValue, true);
        this.mBackground = this.mTypedValue.resourceId;
    }

    public void setChapList(List<Chapter_item> list) {
        this.allItems = list;
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.names_chapter_item, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.tvNum.setText((this.allItems.get(i).getPos_num() + 1) + "");
        viewHolder.tvRu.setText(this.allItems.get(i).getName_RU());
        viewHolder.tvArabic.setText(this.allItems.get(i).getName_AR());
        viewHolder.tvTrans.setText(Html.fromHtml(this.allItems.get(i).getName_Trans()));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.allItems.size();
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        View.OnClickListener clickListener;
        View.OnLongClickListener longClickListener;
        TextView tvArabic;
        TextView tvNum;
        TextView tvRu;
        TextView tvTrans;

        public ViewHolder(View view) {
            super(view);
            this.clickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.NamesChapterAdapter.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    Intent intent = new Intent();
                    intent.setClass(NamesChapterAdapter.this.ctx, Names_Activity.class);
                    intent.putExtra("page", NamesChapterAdapter.this.pageCorector[NamesChapterAdapter.this.allItems.get(ViewHolder.this.getLayoutPosition()).getPos_num()] - 1);
                    NamesChapterAdapter.this.ctx.startActivity(intent);
                }
            };
            this.longClickListener = new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.NamesChapterAdapter.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    MediaPlayer create = MediaPlayer.create(NamesChapterAdapter.this.ctx, NamesChapterAdapter.this.ctx.getResources().getIdentifier("n_" + (ViewHolder.this.getLayoutPosition() + 1), "raw", "ing.galgaev.quran"));
                    if (!create.isPlaying()) {
                        create.start();
                    }
                    create.setOnCompletionListener(NamesChapterAdapter.this.onCompletionListener);
                    return true;
                }
            };
            this.tvNum = (TextView) view.findViewById(R.id.tvChapNumberName);
            this.tvRu = (TextView) view.findViewById(R.id.tvChapPerevodName);
            this.tvArabic = (TextView) view.findViewById(R.id.tvChapArabicName);
            this.tvTrans = (TextView) view.findViewById(R.id.tvChapTranscripName);
            this.tvArabic.setTypeface(NamesChapterAdapter.this.fontAR);
            this.tvNum.setTypeface(NamesChapterAdapter.this.fontNUM);
            this.tvTrans.setTypeface(NamesChapterAdapter.this.fontTRANS);
            this.tvRu.setTypeface(NamesChapterAdapter.this.fontRU);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }
    }

    void getResourceForChapter() {
        this.pageCorector = this.ctx.getResources().getIntArray(R.array.name_pages_corrector);
        this.fontAR = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.Q_FONT_1);
        this.fontNUM = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_3);
        this.fontTRANS = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_6);
        this.fontRU = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_15);
    }
}
