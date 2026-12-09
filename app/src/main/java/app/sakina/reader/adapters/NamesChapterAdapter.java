package app.sakina.reader.adapters;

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
import app.sakina.reader.R;
import app.sakina.reader.screens.NamesActivity;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.models.ChapterItem;
import java.util.List;

public class NamesChapterAdapter extends RecyclerView.Adapter<NamesChapterAdapter.ViewHolder> {
    List<ChapterItem> allItems;
    Context ctx;
    Typeface fontAR;
    Typeface fontNUM;
    Typeface fontRU;
    Typeface fontTRANS;
    private int mBackground;
    private final TypedValue mTypedValue = new TypedValue();
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() {
        @Override
        public void onCompletion(MediaPlayer mediaPlayer) {
            mediaPlayer.reset();
            mediaPlayer.release();
        }
    };
    int[] pageCorector;

    public NamesChapterAdapter(Context context, List<ChapterItem> list) {
        this.ctx = context;
        this.allItems = list;
        getResourceForChapter();
        context.getTheme().resolveAttribute(R.attr.selectableItemBackground, this.mTypedValue, true);
        this.mBackground = this.mTypedValue.resourceId;
    }

    public void setChapList(List<ChapterItem> list) {
        this.allItems = list;
        notifyDataSetChanged();
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.names_chapter_item, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.tvNum.setText((this.allItems.get(i).getPos_num() + 1) + "");
        viewHolder.tvRu.setText(this.allItems.get(i).getName_RU());
        viewHolder.tvArabic.setText(this.allItems.get(i).getName_AR());
        viewHolder.tvTrans.setText(Html.fromHtml(this.allItems.get(i).getName_Trans()));
    }

    @Override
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
            this.clickListener = new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    Intent intent = new Intent();
                    intent.setClass(NamesChapterAdapter.this.ctx, NamesActivity.class);
                    intent.putExtra("page", NamesChapterAdapter.this.pageCorector[NamesChapterAdapter.this.allItems.get(ViewHolder.this.getLayoutPosition()).getPos_num()] - 1);
                    NamesChapterAdapter.this.ctx.startActivity(intent);
                }
            };
            this.longClickListener = new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View view2) {
                    MediaPlayer create = MediaPlayer.create(NamesChapterAdapter.this.ctx, NamesChapterAdapter.this.ctx.getResources().getIdentifier("n_" + (ViewHolder.this.getLayoutPosition() + 1), "raw", "app.sakina.reader"));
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
        this.fontAR = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.Q_FONT_1);
        this.fontNUM = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_3);
        this.fontTRANS = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_6);
        this.fontRU = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_15);
    }
}
