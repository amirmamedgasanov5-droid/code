package ing.galgaev.quran.adapters;

import android.content.Context;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class PapperMushafChooseRecyclerAdapter extends RecyclerView.Adapter<PapperMushafChooseRecyclerAdapter.ViewHolder> {
    private ItemClickListener mClickListener;
    private int[] mData;
    private LayoutInflater mInflater;
    private String[] titles;

    public interface ItemClickListener {
        void onItemClick(View view, int i);
    }

    public PapperMushafChooseRecyclerAdapter(Context context, int[] iArr, String[] strArr) {
        this.mInflater = LayoutInflater.from(context);
        this.mData = iArr;
        this.titles = strArr;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(this.mInflater.inflate(R.layout.quran_mushaf_choose_item, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.imageView.setImageResource(this.mData[i]);
        viewHolder.textView.setText(Html.fromHtml(this.titles[i]));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.mData.length;
    }

    public class ViewHolder extends RecyclerView.ViewHolder implements View.OnClickListener {
        ImageView imageView;
        TextView textView;

        ViewHolder(View view) {
            super(view);
            this.imageView = (ImageView) view.findViewById(R.id.iv_mushaf_item);
            this.textView = (TextView) view.findViewById(R.id.tv_mushaf_title);
            view.setOnClickListener(this);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (PapperMushafChooseRecyclerAdapter.this.mClickListener != null) {
                PapperMushafChooseRecyclerAdapter.this.mClickListener.onItemClick(view, getAdapterPosition());
            }
        }
    }

    public int getItem(int i) {
        return this.mData[i];
    }

    public void setClickListener(ItemClickListener itemClickListener) {
        this.mClickListener = itemClickListener;
    }
}
