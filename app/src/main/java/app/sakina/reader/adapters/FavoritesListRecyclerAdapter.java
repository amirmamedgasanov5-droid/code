package app.sakina.reader.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.models.FavoriteType;
import java.util.ArrayList;

public class FavoritesListRecyclerAdapter extends RecyclerView.Adapter<FavoritesListRecyclerAdapter.ViewHolder> {
    AdapterClickListener clickPeredast;
    Context ctx;
    private ArrayList<FavoriteType> glavi;
    Typeface tf;
    Typeface tfNum;

    public FavoritesListRecyclerAdapter(Context context, ArrayList<FavoriteType> arrayList, AdapterClickListener myAdapterClickListner) {
        this.ctx = context;
        this.glavi = arrayList;
        this.clickPeredast = myAdapterClickListner;
        this.tfNum = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_7);
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_6);
    }

    public void myRefreshAdapter(ArrayList<FavoriteType> arrayList) {
        this.glavi = arrayList;
        notifyDataSetChanged();
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.common_list_item_chapter, viewGroup, false));
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.textChapShort.setText(Html.fromHtml(this.glavi.get(i).getName()));
        viewHolder.textNumber.setText((i + 1) + "");
    }

    @Override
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
            this.clickListener = new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    FavoritesListRecyclerAdapter.this.clickPeredast.simpleClick(ViewHolder.this.getLayoutPosition(), view2);
                }
            };
            this.longClickListener = new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View view2) {
                    FavoritesListRecyclerAdapter.this.clickPeredast.longClick(ViewHolder.this.getLayoutPosition(), view2);
                    return false;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textNumber.setTypeface(FavoritesListRecyclerAdapter.this.tf);
            this.textChapShort = (TextView) view.findViewById(R.id.tvChapShort);
            this.textChapShort.setTypeface(FavoritesListRecyclerAdapter.this.tf);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }
    }
}
