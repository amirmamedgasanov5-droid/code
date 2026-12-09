package ing.galgaev.quran.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Html;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.saview.VaiToast;

/* loaded from: classes.dex */
public class NiceReadListAdapter extends RecyclerView.Adapter<NiceReadListAdapter.ViewHolder> {
    MyAdapterClickListner clickPeredast;
    Context ctx;
    private String[] glavi;
    private final TypedValue mTypedValue = new TypedValue();
    Typeface tf;

    public NiceReadListAdapter(Context context, String[] strArr, MyAdapterClickListner myAdapterClickListner) {
        this.ctx = context;
        this.glavi = strArr;
        this.clickPeredast = myAdapterClickListner;
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_6);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quran_nice_read_item_chapters, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.textChapShort.setText(Html.fromHtml(getTitleName(this.glavi[i])));
        viewHolder.textNumber.setText((i + 1) + "");
    }

    private String getTitleName(String str) {
        return str.substring(str.indexOf("%") + 1, str.length());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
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
            this.clickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.NiceReadListAdapter.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    NiceReadListAdapter.this.clickPeredast.simpleClick(ViewHolder.this.getLayoutPosition(), view2);
                }
            };
            this.longClickListener = new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.NiceReadListAdapter.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    NiceReadListAdapter.this.clickPeredast.longClick(ViewHolder.this.getLayoutPosition(), view2);
                    return false;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textNumber.setTypeface(NiceReadListAdapter.this.tf);
            this.textChapShort = (TextView) view.findViewById(R.id.tvKrepostChapShort);
            this.textChapShort.setTypeface(NiceReadListAdapter.this.tf);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }

        public void showToast(int i) {
            new VaiToast(NiceReadListAdapter.this.ctx, "Красивое чтение", 17, 0);
        }
    }
}
