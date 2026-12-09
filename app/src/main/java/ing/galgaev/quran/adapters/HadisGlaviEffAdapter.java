package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.Intent;
import android.graphics.Typeface;
import android.text.Html;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Hadis_Navavi_Activity;
import ing.galgaev.quran.activity.Hadis_Zubri_Activity;
import ing.galgaev.quran.menu.MenuF_Fonts;

/* loaded from: classes.dex */
public class HadisGlaviEffAdapter extends RecyclerView.Adapter<HadisGlaviEffAdapter.ViewHolder> {
    Context ctx;
    private String[] glavi;
    private int mBackground;
    private final TypedValue mTypedValue = new TypedValue();
    Typeface tf;

    public HadisGlaviEffAdapter(Context context, String[] strArr) {
        this.ctx = context;
        this.glavi = strArr;
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_6);
        context.getTheme().resolveAttribute(R.attr.selectableItemBackground, this.mTypedValue, true);
        this.mBackground = this.mTypedValue.resourceId;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.hadis_list_item_chapter, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.textChapShort.setText(Html.fromHtml(this.glavi[i]));
        viewHolder.textNumber.setText((i + 1) + "");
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
            this.clickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.HadisGlaviEffAdapter.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    Intent intent = new Intent();
                    intent.setClass(HadisGlaviEffAdapter.this.ctx, Hadis_Navavi_Activity.class);
                    intent.putExtra("page", ViewHolder.this.getLayoutPosition());
                    HadisGlaviEffAdapter.this.ctx.startActivity(intent);
                }
            };
            this.longClickListener = new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.HadisGlaviEffAdapter.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    Intent intent = new Intent();
                    intent.setClass(HadisGlaviEffAdapter.this.ctx, Hadis_Zubri_Activity.class);
                    intent.putExtra("page", ViewHolder.this.getLayoutPosition());
                    HadisGlaviEffAdapter.this.ctx.startActivity(intent);
                    return true;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textNumber.setTypeface(HadisGlaviEffAdapter.this.tf);
            this.textChapShort = (TextView) view.findViewById(R.id.tvChapShort);
            this.textChapShort.setTypeface(HadisGlaviEffAdapter.this.tf);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }
    }
}
