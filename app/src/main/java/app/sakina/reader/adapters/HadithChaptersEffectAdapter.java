package app.sakina.reader.adapters;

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
import app.sakina.reader.R;
import app.sakina.reader.screens.NawawiHadithActivity;
import app.sakina.reader.screens.HadithPlayerActivity;
import app.sakina.reader.settings.SettingsFonts;

public class HadithChaptersEffectAdapter extends RecyclerView.Adapter<HadithChaptersEffectAdapter.ViewHolder> {
    Context ctx;
    private String[] glavi;
    private int mBackground;
    private final TypedValue mTypedValue = new TypedValue();
    Typeface tf;

    public HadithChaptersEffectAdapter(Context context, String[] strArr) {
        this.ctx = context;
        this.glavi = strArr;
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_6);
        context.getTheme().resolveAttribute(R.attr.selectableItemBackground, this.mTypedValue, true);
        this.mBackground = this.mTypedValue.resourceId;
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.hadis_list_item_chapter, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.textChapShort.setText(Html.fromHtml(this.glavi[i]));
        viewHolder.textNumber.setText((i + 1) + "");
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
                    Intent intent = new Intent();
                    intent.setClass(HadithChaptersEffectAdapter.this.ctx, NawawiHadithActivity.class);
                    intent.putExtra("page", ViewHolder.this.getLayoutPosition());
                    HadithChaptersEffectAdapter.this.ctx.startActivity(intent);
                }
            };
            this.longClickListener = new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View view2) {
                    Intent intent = new Intent();
                    intent.setClass(HadithChaptersEffectAdapter.this.ctx, HadithPlayerActivity.class);
                    intent.putExtra("page", ViewHolder.this.getLayoutPosition());
                    HadithChaptersEffectAdapter.this.ctx.startActivity(intent);
                    return true;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textNumber.setTypeface(HadithChaptersEffectAdapter.this.tf);
            this.textChapShort = (TextView) view.findViewById(R.id.tvChapShort);
            this.textChapShort.setTypeface(HadithChaptersEffectAdapter.this.tf);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }
    }
}
