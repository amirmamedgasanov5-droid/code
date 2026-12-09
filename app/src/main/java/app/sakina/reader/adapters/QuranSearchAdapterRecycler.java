package app.sakina.reader.adapters;

import android.content.Context;
import android.text.Html;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;
import app.sakina.reader.contracts.AdapterClickListener;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Set;

public class QuranSearchAdapterRecycler extends RecyclerView.Adapter<QuranSearchAdapterRecycler.ViewHolder> {
    private Context ctx;
    ArrayList<String> list;
    private int mBackground;
    private AdapterClickListener onItemClickListener;
    private Set<Integer> clickedPos = new HashSet();
    private final TypedValue mTypedValue = new TypedValue();
    private int colorClicked = R.drawable.krepost_groups_text_bottom_state_pressed;

    public QuranSearchAdapterRecycler(Context context, ArrayList<String> arrayList, AdapterClickListener myAdapterClickListner) {
        this.ctx = context;
        this.list = arrayList;
        this.onItemClickListener = myAdapterClickListner;
    }

    public void searchNewQuery() {
        this.clickedPos.clear();
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.search_list_item, viewGroup, false));
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        viewHolder.name.setText(Html.fromHtml(this.list.get(i)));
        if (this.clickedPos.contains(Integer.valueOf(i))) {
            viewHolder.name.setBackgroundResource(this.colorClicked);
        } else {
            viewHolder.name.setBackgroundResource(0);
        }
    }

    @Override
    public int getItemCount() {
        return this.list.size();
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        TextView name;

        public ViewHolder(View view) {
            super(view);
            this.name = (TextView) view.findViewById(R.id.text);
            view.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    QuranSearchAdapterRecycler.this.onItemClickListener.simpleClick(ViewHolder.this.getAdapterPosition(), null);
                    QuranSearchAdapterRecycler.this.clickedPos.add(Integer.valueOf(ViewHolder.this.getAdapterPosition()));
                    view2.setBackgroundResource(R.drawable.krepost_groups_text_bottom_state_pressed);
                }
            });
            view.setOnLongClickListener(new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View view2) {
                    QuranSearchAdapterRecycler.this.onItemClickListener.longClick(ViewHolder.this.getAdapterPosition(), null);
                    return false;
                }
            });
        }
    }
}
