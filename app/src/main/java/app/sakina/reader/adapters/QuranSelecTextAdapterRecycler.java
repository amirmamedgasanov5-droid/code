package app.sakina.reader.adapters;

import android.content.Context;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.search.QuranSearchAll;
import app.sakina.reader.contracts.DownloadTextInterface;
import app.sakina.reader.models.SelectableText;
import java.util.ArrayList;
import java.util.Set;

public class QuranSelecTextAdapterRecycler extends RecyclerView.Adapter<QuranSelecTextAdapterRecycler.ViewHolder> {
    private Context ctx;
    private final Set<String> findInTextSet;
    DownloadTextInterface iFrag;
    private int mBackground;
    private final TypedValue mTypedValue = new TypedValue();
    public ArrayList<SelectableText> textsList;

    public QuranSelecTextAdapterRecycler(Context context, DownloadTextInterface downloadTextInterface, ArrayList<SelectableText> arrayList) {
        this.ctx = context;
        this.iFrag = downloadTextInterface;
        this.textsList = arrayList;
        this.findInTextSet = QuranSearchAll.prefLoadFindInText(this.ctx);
    }

    public void setNewData(ArrayList<SelectableText> arrayList) {
        this.textsList = arrayList;
        notifyDataSetChanged();
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quran_download_textdb_item, viewGroup, false);
        inflate.setBackgroundResource(this.mBackground);
        return new ViewHolder(inflate);
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        SelectableText selectableQTEXT_Obj = this.textsList.get(i);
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

    @Override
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
            this.clickListener = new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    int adapterPosition = ViewHolder.this.getAdapterPosition();
                    switch (view2.getId()) {
                        case R.id.checkBox /* 2131296423 */:
                            CheckBox checkBox = (CheckBox) view2;
                            DialogMushaf.Mushaf mushaf = (DialogMushaf.Mushaf) view2.getTag();
                            if (checkBox.isChecked()) {
                                QuranSelecTextAdapterRecycler.this.findInTextSet.add(mushaf.key);
                                QuranSearchAll.prefSaveFindInText(QuranSelecTextAdapterRecycler.this.ctx, QuranSelecTextAdapterRecycler.this.findInTextSet);
                                break;
                            } else {
                                QuranSelecTextAdapterRecycler.this.findInTextSet.remove(mushaf.key);
                                QuranSearchAll.prefSaveFindInText(QuranSelecTextAdapterRecycler.this.ctx, QuranSelecTextAdapterRecycler.this.findInTextSet);
                                break;
                            }
                        case R.id.ivDelete /* 2131296628 */:
                            QuranSelecTextAdapterRecycler.this.iFrag.deleteDB(QuranSelecTextAdapterRecycler.this.textsList.get(adapterPosition).getName());
                            break;
                        case R.id.ivDownload /* 2131296629 */:
                            QuranSelecTextAdapterRecycler.this.iFrag.dowloadTextBegin(DialogMushaf.MULTI_TEXTS_KEY, ((DialogMushaf.Mushaf) view2.getTag()).key);
                            break;
                    }
                }
            };
            this.longClickListener = new View.OnLongClickListener() {
                @Override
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
