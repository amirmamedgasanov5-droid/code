package ing.galgaev.quran.adapters;

import android.content.Context;
import android.text.Html;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class QuranSearchAdapteRecyle extends RecyclerView.Adapter<QuranSearchAdapteRecyle.ViewHolder> {
    private Context ctx;
    ArrayList<String> list;
    private int mBackground;
    private MyAdapterClickListner onItemClickListener;
    private Set<Integer> clickedPos = new HashSet();
    private final TypedValue mTypedValue = new TypedValue();
    private int colorClicked = R.drawable.krepost_groups_text_bottom_state_pressed;

    public QuranSearchAdapteRecyle(Context context, ArrayList<String> arrayList, MyAdapterClickListner myAdapterClickListner) {
        this.ctx = context;
        this.list = arrayList;
        this.onItemClickListener = myAdapterClickListner;
    }

    public void searchNewQuery() {
        this.clickedPos.clear();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.search_list_item, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.name.setText(Html.fromHtml(this.list.get(i)));
        if (this.clickedPos.contains(Integer.valueOf(i))) {
            viewHolder.name.setBackgroundResource(this.colorClicked);
        } else {
            viewHolder.name.setBackgroundResource(0);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.list.size();
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        TextView name;

        public ViewHolder(View view) {
            super(view);
            this.name = (TextView) view.findViewById(R.id.text);
            view.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.QuranSearchAdapteRecyle.ViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    QuranSearchAdapteRecyle.this.onItemClickListener.simpleClick(ViewHolder.this.getAdapterPosition(), null);
                    QuranSearchAdapteRecyle.this.clickedPos.add(Integer.valueOf(ViewHolder.this.getAdapterPosition()));
                    view2.setBackgroundResource(R.drawable.krepost_groups_text_bottom_state_pressed);
                }
            });
            view.setOnLongClickListener(new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.QuranSearchAdapteRecyle.ViewHolder.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    QuranSearchAdapteRecyle.this.onItemClickListener.longClick(ViewHolder.this.getAdapterPosition(), null);
                    return false;
                }
            });
        }
    }
}
