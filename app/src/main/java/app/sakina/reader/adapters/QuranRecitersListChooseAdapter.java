package app.sakina.reader.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.screens.MessageScreen;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.ImmersivePlayer;
import app.sakina.reader.network.DownloadBoxFragment;
import app.sakina.reader.models.ReciterItem;
import app.sakina.reader.widgets.ToastBar;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

public class QuranRecitersListChooseAdapter extends BaseAdapter {
    private int chteci_BezInterval;
    private Context ctx;
    private int indx_Cthec;
    private boolean isBez_interval;
    private boolean isZubriMode;
    private List<ReciterItem> listState;
    private String prefModeKey;
    String prishiol_ot;
    SharedPreferences sPref;
    Set<String> stars;
    ArrayList<Integer> wordsChteciInx;
    private boolean isFromView = false;
    String lastChtec = null;
    private int posFullChtecEnd = 900;
    View.OnClickListener clickTextlistner = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            ReciterItem chtecObj = (ReciterItem) view.getTag();
            if (chtecObj != null) {
                SharedPreferences.Editor edit = QuranRecitersListChooseAdapter.this.sPref.edit();
                edit.putString(QuranRecitersListChooseAdapter.this.isBez_interval ? AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL : AudioDialogActivity.SELECTED_CHTEC_INTERVAL, chtecObj.getValue());
                edit.putInt(QuranRecitersListChooseAdapter.this.isBez_interval ? AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL_INDX : AudioDialogActivity.SELECTED_CHTEC_INTRVL_INDX, chtecObj.getIndxPos());
                edit.commit();
                String title = chtecObj.getTitle();
                if (QuranRecitersListChooseAdapter.this.isBez_interval && chtecObj.getIndxPos() >= 26) {
                    title = title + MessageScreen.getMsgChtecNotReady(QuranRecitersListChooseAdapter.this.ctx, chtecObj.getValue(), "");
                }
                new ToastBar(QuranRecitersListChooseAdapter.this.ctx, title, 80, 100);
                ((Activity) QuranRecitersListChooseAdapter.this.ctx).finish();
            }
        }
    };
    CompoundButton.OnCheckedChangeListener clickStarListner = new CompoundButton.OnCheckedChangeListener() {
        @Override
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            ReciterItem chtecObj = (ReciterItem) compoundButton.getTag();
            if (!QuranRecitersListChooseAdapter.this.isFromView) {
                StringBuilder sb = new StringBuilder();
                sb.append(!QuranRecitersListChooseAdapter.this.isFromView);
                sb.append("");
                AppLog.e("QuranG isFromView", sb.toString());
                chtecObj.setSelected(z);
                String valueOf = String.valueOf(chtecObj.getIndxPos());
                SharedPreferences.Editor edit = QuranRecitersListChooseAdapter.this.sPref.edit();
                if (!QuranRecitersListChooseAdapter.this.stars.contains(valueOf)) {
                    QuranRecitersListChooseAdapter.this.stars.add(valueOf);
                } else {
                    QuranRecitersListChooseAdapter.this.stars.remove(valueOf);
                }
                edit.putStringSet(QuranRecitersListChooseAdapter.this.prefModeKey, QuranRecitersListChooseAdapter.this.stars);
                edit.commit();
            }
            QuranRecitersListChooseAdapter.this.notifyDataSetChanged();
        }
    };
    View.OnClickListener clickImagelistner = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            ReciterItem chtecObj = (ReciterItem) view.getTag();
            Intent intent = new Intent();
            intent.setClass(QuranRecitersListChooseAdapter.this.ctx, DownloadBoxFragment.class);
            intent.putExtra("openFrag", 1);
            intent.putExtra(AudioDialogActivity.IS_BEZiNTERVAL_MODE, QuranRecitersListChooseAdapter.this.isBez_interval);
            intent.putExtra("indxChtec", chtecObj.getIndxPos());
            QuranRecitersListChooseAdapter.this.ctx.startActivity(intent);
        }
    };

    @Override
    public Object getItem(int i) {
        return null;
    }

    @Override
    public long getItemId(int i) {
        return 0L;
    }

    public QuranRecitersListChooseAdapter(Context context, SharedPreferences sharedPreferences, boolean z, List<ReciterItem> list, String str) {
        this.prishiol_ot = str;
        this.ctx = context;
        this.isBez_interval = z;
        this.listState = list;
        this.sPref = sharedPreferences;
        modeFields_sPrefLoad();
    }

    private void modeFields_sPrefLoad() {
        if (this.isBez_interval) {
            this.prefModeKey = AudioDialogActivity.STARTS_BEZiNTRVL;
            this.posFullChtecEnd = this.ctx.getResources().getStringArray(R.array.chteci_value_bezinterval).length - 1;
            this.lastChtec = this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL, AudioDialogActivity.DEFAULT_CHTEC_BEZiNTRVL);
            this.indx_Cthec = this.sPref.getInt(AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL_INDX, 17);
        } else {
            if (this.prishiol_ot.equals("pref_Quran_Zubri")) {
                this.wordsChteciInx = AudioDialogActivity.createWordsChteciList();
                this.isZubriMode = true;
            }
            this.prefModeKey = AudioDialogActivity.IZBRANNIE_CHTECI;
            this.lastChtec = this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_INTERVAL, AudioDialogActivity.DEFAULT_CHTEC_INTERVAL);
            this.indx_Cthec = this.sPref.getInt(AudioDialogActivity.SELECTED_CHTEC_INTRVL_INDX, 17);
        }
        this.stars = this.sPref.getStringSet(this.prefModeKey, new LinkedHashSet());
    }

    public void refreshAdapter(boolean z, List<ReciterItem> list) {
        this.isBez_interval = z;
        this.listState = list;
        modeFields_sPrefLoad();
        notifyDataSetChanged();
    }

    private class ViewHolder {
        private CheckBox mCheckBox;
        private ImageView mImage;
        private TextView mTextView;

        private ViewHolder() {
        }
    }

    @Override
    public int getCount() {
        return this.listState.size();
    }

    @Override
    public View getView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        if (view == null) {
            view = ((LayoutInflater) this.ctx.getSystemService("layout_inflater")).inflate(R.layout.chtec_star_item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.mTextView = (TextView) view.findViewById(R.id.text);
            viewHolder.mCheckBox = (CheckBox) view.findViewById(R.id.checkbox);
            viewHolder.mImage = (ImageView) view.findViewById(R.id.ivDownload);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.mTextView.setText(Html.fromHtml(this.listState.get(i).getTitle()));
        this.isFromView = true;
        view.setBackgroundColor(0);
        if (this.listState.get(i).isSelected()) {
            viewHolder.mCheckBox.setChecked(true);
            viewHolder.mTextView.setTextColor(-1020653);
            viewHolder.mTextView.setTypeface(Typeface.DEFAULT_BOLD);
            viewHolder.mTextView.setShadowLayer(1.0f, 0.0f, 2.0f, -2144256174);
        } else {
            viewHolder.mCheckBox.setChecked(false);
            viewHolder.mTextView.setTypeface(Typeface.DEFAULT);
            viewHolder.mTextView.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
            if (this.prishiol_ot.equals(ImmersivePlayer.QURAN_VISUAL_PLAYER_PREF)) {
                viewHolder.mTextView.setTextColor(-1);
            } else {
                viewHolder.mTextView.setTextColor(ViewCompat.MEASURED_STATE_MASK);
            }
        }
        if (this.listState.get(i).getIndxPos() == this.indx_Cthec) {
            viewHolder.mTextView.setTextColor(-1);
            viewHolder.mTextView.setTypeface(Typeface.DEFAULT_BOLD);
            view.setBackgroundResource(R.drawable.krepost_groups_text_bottom_state_pressed);
        }
        if (this.isZubriMode && this.wordsChteciInx.contains(Integer.valueOf(i))) {
            viewHolder.mTextView.setTextColor(-16776961);
        }
        this.isFromView = false;
        viewHolder.mCheckBox.setVisibility(0);
        viewHolder.mCheckBox.setTag(this.listState.get(i));
        viewHolder.mCheckBox.setOnCheckedChangeListener(this.clickStarListner);
        viewHolder.mTextView.setTag(this.listState.get(i));
        viewHolder.mTextView.setOnClickListener(this.clickTextlistner);
        viewHolder.mImage.setVisibility(0);
        viewHolder.mImage.setTag(this.listState.get(i));
        viewHolder.mImage.setOnClickListener(this.clickImagelistner);
        if (this.isBez_interval && this.posFullChtecEnd < i) {
            viewHolder.mCheckBox.setVisibility(4);
            viewHolder.mImage.setVisibility(8);
        }
        return view;
    }
}
