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
import ing.galgaev.quran.activity.Krepost_Activity;
import ing.galgaev.quran.activity.Krepost_UserContentActivity;
import ing.galgaev.quran.common.PrefStarsCommon;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.saview.VaiToast;
import java.util.Set;

/* loaded from: classes.dex */
public class KrepostAllListAdapter extends RecyclerView.Adapter<KrepostAllListAdapter.ViewHolder> {
    Context ctx;
    private String[] glavi;
    private String[] glaviFullName;
    private final boolean isAddDuaList;
    int[] krepArrIDs;
    private int mBackground;
    int[] pageCorector;
    private final Set<String> set;
    private final PrefStarsCommon starsPref;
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

    public KrepostAllListAdapter(Context context, String str) {
        this.krepArrIDs = new int[]{R.array.krepost_chapters, R.array.krepost_chapters_short, R.array.krepost_pages_corrector};
        this.ctx = context;
        this.isAddDuaList = str.equals(Krepost_UserContentActivity.PREF_ADD_DUA);
        if (str.equals(Krepost_UserContentActivity.PREF_ADD_DUA)) {
            this.krepArrIDs = this.krepArrIDs_More;
            this.pageCorector = strArrayToIntArray(this.ctx.getResources().getStringArray(this.krepArrIDs[2]));
        } else {
            this.pageCorector = this.ctx.getResources().getIntArray(this.krepArrIDs[2]);
        }
        this.starsPref = new PrefStarsCommon(this.ctx, str);
        this.set = this.starsPref.getStarsPagesSet();
        this.glaviFullName = this.ctx.getResources().getStringArray(this.krepArrIDs[0]);
        this.glavi = context.getResources().getStringArray(this.krepArrIDs[1]);
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_6);
        context.getTheme().resolveAttribute(R.attr.selectableItemBackground, this.mTypedValue, true);
        this.mBackground = this.mTypedValue.resourceId;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.krepost_all_list_item_chapters, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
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
            this.clickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.KrepostAllListAdapter.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    int layoutPosition = ViewHolder.this.getLayoutPosition();
                    if (KrepostAllListAdapter.this.krepArrIDs[0] == R.array.krepost_chapters) {
                        if (layoutPosition == KrepostAllListAdapter.this.glavi.length - 1) {
                            KrepostAddDuaAdapter.openAzkarMoreMiniList(KrepostAllListAdapter.this.ctx);
                            return;
                        }
                        Intent intent = new Intent();
                        intent.setClass(KrepostAllListAdapter.this.ctx, Krepost_Activity.class);
                        intent.putExtra("page", KrepostAllListAdapter.this.pageCorector[layoutPosition]);
                        KrepostAllListAdapter.this.ctx.startActivity(intent);
                        return;
                    }
                    KrepostAddDuaAdapter.openAzkarMoreAct(KrepostAllListAdapter.this.ctx, layoutPosition);
                }
            };
            this.longClickListener = new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.KrepostAllListAdapter.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    ViewHolder viewHolder = ViewHolder.this;
                    viewHolder.showToast(viewHolder.getLayoutPosition());
                    return true;
                }
            };
            this.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            this.textNumber.setTypeface(KrepostAllListAdapter.this.tf);
            this.textChapShort = (TextView) view.findViewById(R.id.tvKrepostChapShort);
            this.textChapShort.setTypeface(KrepostAllListAdapter.this.tf);
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
        }

        public void showToast(int i) {
            new VaiToast(KrepostAllListAdapter.this.ctx, KrepostAllListAdapter.this.glaviFullName[i], 17, 0);
        }
    }
}
