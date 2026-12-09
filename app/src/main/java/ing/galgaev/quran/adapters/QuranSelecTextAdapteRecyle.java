package ing.galgaev.quran.adapters;

import android.content.Context;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.find.QSearchAll;
import ing.galgaev.quran.intrface.DownloadTextInterface;
import ing.galgaev.quran.objects.SelectableQTEXT_Obj;
import java.util.ArrayList;
import java.util.Set;

/* loaded from: classes.dex */
public class QuranSelecTextAdapteRecyle extends RecyclerView.Adapter<QuranSelecTextAdapteRecyle.ViewHolder> {
    private Context ctx;
    private final Set<String> findInTextSet;
    DownloadTextInterface iFrag;
    private int mBackground;
    private final TypedValue mTypedValue = new TypedValue();
    public ArrayList<SelectableQTEXT_Obj> textsList;

    public QuranSelecTextAdapteRecyle(Context context, DownloadTextInterface downloadTextInterface, ArrayList<SelectableQTEXT_Obj> arrayList) {
        this.ctx = context;
        this.iFrag = downloadTextInterface;
        this.textsList = arrayList;
        this.findInTextSet = QSearchAll.prefLoadFindInText(this.ctx);
    }

    public void setNewData(ArrayList<SelectableQTEXT_Obj> arrayList) {
        this.textsList = arrayList;
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quran_download_textdb_item, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        SelectableQTEXT_Obj selectableQTEXT_Obj = this.textsList.get(i);
        DialogMushaf.Mushaf byKey = DialogMushaf.Mushaf.getByKey(selectableQTEXT_Obj.getName());
        boolean isDBready = selectableQTEXT_Obj.isDBready();
        viewHolder.name.setText(this.ctx.getResources().getString(byKey.tit_id));
        viewHolder.cb.setVisibility(isDBready ? 0 : 4);
        viewHolder.cb.setChecked(selectableQTEXT_Obj.isSelected());
        viewHolder.cb.setTag(byKey);
        viewHolder.ivDelete.setVisibility((DialogMushaf.isLocalTextData(selectableQTEXT_Obj.getName()) ^ true) & isDBready ? 0 : 8);
        viewHolder.ivLoad.setVisibility(isDBready ? 8 : 0);
        viewHolder.ivLoad.setTag(byKey);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.textsList.size();
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        CheckBox cb;
        View.OnClickListener clickListener;
        ImageView ivDelete;
        ImageView ivLoad;
        View.OnLongClickListener longClickListener;
        TextView name;

        public ViewHolder(View view) {
            super(view);
            this.clickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.QuranSelecTextAdapteRecyle.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    int adapterPosition = ViewHolder.this.getAdapterPosition();
                    switch (view2.getId()) {
                        case R.id.checkBox /* 2131296423 */:
                            CheckBox checkBox = (CheckBox) view2;
                            DialogMushaf.Mushaf mushaf = (DialogMushaf.Mushaf) view2.getTag();
                            if (checkBox.isChecked()) {
                                QuranSelecTextAdapteRecyle.this.findInTextSet.add(mushaf.key);
                                QSearchAll.prefSaveFindInText(QuranSelecTextAdapteRecyle.this.ctx, QuranSelecTextAdapteRecyle.this.findInTextSet);
                                break;
                            } else {
                                QuranSelecTextAdapteRecyle.this.findInTextSet.remove(mushaf.key);
                                QSearchAll.prefSaveFindInText(QuranSelecTextAdapteRecyle.this.ctx, QuranSelecTextAdapteRecyle.this.findInTextSet);
                                break;
                            }
                        case R.id.ivDelete /* 2131296628 */:
                            QuranSelecTextAdapteRecyle.this.iFrag.deleteDB(QuranSelecTextAdapteRecyle.this.textsList.get(adapterPosition).getName());
                            break;
                        case R.id.ivDownload /* 2131296629 */:
                            QuranSelecTextAdapteRecyle.this.iFrag.dowloadTextBegin(DialogMushaf.MULTI_TEXTS_KEY, ((DialogMushaf.Mushaf) view2.getTag()).key);
                            break;
                    }
                }
            };
            this.longClickListener = new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.QuranSelecTextAdapteRecyle.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    return true;
                }
            };
            this.name = (TextView) view.findViewById(R.id.text);
            this.cb = (CheckBox) view.findViewById(R.id.checkBox);
            this.cb.setOnClickListener(this.clickListener);
            this.ivLoad = (ImageView) view.findViewById(R.id.ivDownload);
            this.ivLoad.setOnClickListener(this.clickListener);
            this.ivDelete = (ImageView) view.findViewById(R.id.ivDelete);
            this.ivDelete.setOnClickListener(this.clickListener);
        }
    }
}
