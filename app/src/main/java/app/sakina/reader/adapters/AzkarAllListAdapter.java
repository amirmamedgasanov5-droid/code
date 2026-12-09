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
import app.sakina.reader.screens.AzkarActivity;
import app.sakina.reader.screens.AzkarUserContentActivity;
import app.sakina.reader.core.PreferenceFavoritesCommon;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.widgets.ToastBar;
import java.util.Set;

public class AzkarAllListAdapter extends RecyclerView.Adapter<AzkarAllListAdapter.ViewHolder> {
    Context ctx;
    private String[] glavi;
    private String[] glaviFullName;
    private final boolean isAddDuaList;
    int[] krepArrIDs;
    private int mBackground;
    int[] pageCorector;
    private final Set<String> set;
    private final PreferenceFavoritesCommon starsPref;
    Typeface tf;
    private final TypedValue mTypedValue = new TypedValue();
    int[] krepArrIDs_More = {R.array.krepost_more_chapts, R.array.krepost_more_chapts, R.array.krepost_more_chapts};

    public static int[] strArrayToIntArray(String[] strArr) {
        int[] iArr = new int[strArr.length];
        for (int i = 0; i < strArr.length; i++) {
            iArr[i] = Integer.parseInt(strArr[i]);
        }
        return iArr;
    }

    public AzkarAllListAdapter(Context context, String str) {
        this.krepArrIDs = new int[]{R.array.krepost_chapters, R.array.krepost_chapters_short, R.array.krepost_pages_corrector};
        this.ctx = context;
        this.isAddDuaList = str.equals(AzkarUserContentActivity.PREF_ADD_DUA);
        if (str.equals(AzkarUserContentActivity.PREF_ADD_DUA)) {
            this.krepArrIDs = this.krepArrIDs_More;
            this.pageCorector = strArrayToIntArray(this.ctx.getResources().getStringArray(this.krepArrIDs[2]));
        } else {
            this.pageCorector = this.ctx.getResources().getIntArray(this.krepArrIDs[2]);
        }
        this.starsPref = new PreferenceFavoritesCommon(this.ctx, str);
        this.set = this.starsPref.getStarsPagesSet();
        this.glaviFullName = this.ctx.getResources().getStringArray(this.krepArrIDs[0]);
        this.glavi = context.getResources().getStringArray(this.krepArrIDs[1]);
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_6);
        context.getTheme().resolveAttribute(R.attr.selectableItemBackground, this.mTypedValue, true);
        this.mBackground = this.mTypedValue.resourceId;
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.krepost_all_list_item_chapters, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.textChapShort.setText(Html.fromHtml(this.glavi[i]));
        if (this.isAddDuaList) {
            if (this.set.contains(String.valueOf(i))) {
                viewHolder.textNumber.setBackgroundResource(R.drawable.krepost_all_counter_star_back);
            } else {
                viewHolder.textNumber.setBackgroundResource(R.drawable.krepost_all_counter_back);
            }
        }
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
                    int layoutPosition = ViewHolder.this.getLayoutPosition();
                    if (AzkarAllListAdapter.this.krepArrIDs[0] == R.array.krepost_chapters) {
                        if (layoutPosition == AzkarAllListAdapter.this.glavi.length - 1) {
                            AzkarAddDuaAdapter.openAzkarMoreMiniList(AzkarAllListAdapter.this.ctx);
                            return;
                        }
                        Intent intent = new Intent();
                        intent.setClass(AzkarAllListAdapter.this.ctx, AzkarActivity.class);
                        intent.putExtra("page", AzkarAllListAdapter.this.pageCorector[layoutPosition]);
                        AzkarAllListAdapter.this.ctx.startActivity(intent);
                        return;
                    }
                    AzkarAddDuaAdapter.openAzkarMoreAct(AzkarAllListAdapter.this.ctx, layoutPosition);
                }
            };
            this.longClickListener = new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View view2) {
                    ViewHolder viewHolder = ViewHolder.this;
                    viewHolder.showToast(viewHolder.getLayoutPosition());
                    return true;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textNumber.setTypeface(AzkarAllListAdapter.this.tf);
            this.textChapShort = (TextView) view.findViewById(R.id.tvKrepostChapShort);
            this.textChapShort.setTypeface(AzkarAllListAdapter.this.tf);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }

        public void showToast(int i) {
            new ToastBar(AzkarAllListAdapter.this.ctx, AzkarAllListAdapter.this.glaviFullName[i], 17, 0);
        }
    }
}
