package app.sakina.reader.adapters;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.text.Html;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;

public class AzkarImageRecyclerAdapter2 extends RecyclerView.Adapter<AzkarImageRecyclerAdapter2.ViewHolder> {
    private String[] glaviShort;
    private int mBackground;
    private Context mContext;
    private LayoutInflater mInflater;
    private int[] obraziCorector;
    private final TypedValue mTypedValue = new TypedValue();
    final BitmapFactory.Options options = new BitmapFactory.Options();
    private Integer[] mThumbIds = new Integer[0];

    public AzkarImageRecyclerAdapter2(Context context, int[] iArr) {
        this.mContext = context;
        this.obraziCorector = iArr;
        this.mInflater = LayoutInflater.from(context);
        this.glaviShort = context.getResources().getStringArray(R.array.krepost_chapters_short);
        this.options.inPreferredConfig = Bitmap.Config.ALPHA_8;
        context.getTheme().resolveAttribute(R.attr.selectableItemBackground, this.mTypedValue, true);
        this.mBackground = this.mTypedValue.resourceId;
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.krepost_grid_item, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.imageView.setImageBitmap(BitmapFactory.decodeResource(this.mContext.getResources(), this.mThumbIds[i].intValue()));
        viewHolder.textView.setText(Html.fromHtml(this.glaviShort[this.obraziCorector[i] - 1]));
    }

    @Override
    public int getItemCount() {
        return this.mThumbIds.length;
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        ImageView imageView;
        TextView textView;

        public ViewHolder(View view) {
            super(view);
            this.imageView = (ImageView) view.findViewById(R.id.iv_krepost_item);
            this.textView = (TextView) view.findViewById(R.id.tv_krepost_item);
        }
    }
}
