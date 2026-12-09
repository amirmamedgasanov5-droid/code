package app.sakina.reader.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Html;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.widgets.ToastBar;

public class FocusReadingListAdapter extends RecyclerView.Adapter<FocusReadingListAdapter.ViewHolder> {
    AdapterClickListener clickPeredast;
    Context ctx;
    private String[] glavi;
    private final TypedValue mTypedValue = new TypedValue();
    Typeface tf;

    public FocusReadingListAdapter(Context context, String[] strArr, AdapterClickListener myAdapterClickListner) {
        this.ctx = context;
        this.glavi = strArr;
        this.clickPeredast = myAdapterClickListner;
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_6);
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quran_nice_read_item_chapters, viewGroup, false));
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.textChapShort.setText(Html.fromHtml(getTitleName(this.glavi[i])));
        viewHolder.textNumber.setText((i + 1) + "");
    }

    private String getTitleName(String str) {
        return str.substring(str.indexOf("%") + 1, str.length());
    }

    @Override
    public int getItemCount() {
        return this.glavi.length;
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        View.OnClickListener clickListener;
        View.OnLongClickListener longClickListener;
        TextView textChapShort;
        TextView textNumber;

        public ViewHolder(View view) {
            super(view);
            this.clickListener = new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    FocusReadingListAdapter.this.clickPeredast.simpleClick(ViewHolder.this.getLayoutPosition(), view2);
                }
            };
            this.longClickListener = new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View view2) {
                    FocusReadingListAdapter.this.clickPeredast.longClick(ViewHolder.this.getLayoutPosition(), view2);
                    return false;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textNumber.setTypeface(FocusReadingListAdapter.this.tf);
            this.textChapShort = (TextView) view.findViewById(R.id.tvKrepostChapShort);
            this.textChapShort.setTypeface(FocusReadingListAdapter.this.tf);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }

        public void showToast(int i) {
            new ToastBar(FocusReadingListAdapter.this.ctx, "Красивое чтение", 17, 0);
        }
    }
}
