package ing.galgaev.quran.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Stars_Type;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class StarsListiRecyclerAdapter extends RecyclerView.Adapter<StarsListiRecyclerAdapter.ViewHolder> {
    MyAdapterClickListner clickPeredast;
    Context ctx;
    private ArrayList<Stars_Type> glavi;
    Typeface tf;
    Typeface tfNum;

    public StarsListiRecyclerAdapter(Context context, ArrayList<Stars_Type> arrayList, MyAdapterClickListner myAdapterClickListner) {
        this.ctx = context;
        this.glavi = arrayList;
        this.clickPeredast = myAdapterClickListner;
        this.tfNum = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_7);
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_6);
    }

    public void myRefreshAdapter(ArrayList<Stars_Type> arrayList) {
        this.glavi = arrayList;
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.common_list_item_chapter, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.textChapShort.setText(Html.fromHtml(this.glavi.get(i).getName()));
        viewHolder.textNumber.setText((i + 1) + "");
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.glavi.size();
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        View.OnClickListener clickListener;
        View.OnLongClickListener longClickListener;
        TextView textChapShort;
        TextView textNumber;

        public ViewHolder(View view) {
            super(view);
            this.clickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.StarsListiRecyclerAdapter.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    StarsListiRecyclerAdapter.this.clickPeredast.simpleClick(ViewHolder.this.getLayoutPosition(), view2);
                }
            };
            this.longClickListener = new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.StarsListiRecyclerAdapter.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    StarsListiRecyclerAdapter.this.clickPeredast.longClick(ViewHolder.this.getLayoutPosition(), view2);
                    return false;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textNumber.setTypeface(StarsListiRecyclerAdapter.this.tf);
            this.textChapShort = (TextView) view.findViewById(R.id.tvChapShort);
            this.textChapShort.setTypeface(StarsListiRecyclerAdapter.this.tf);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }
    }
}
