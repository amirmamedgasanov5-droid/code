package ing.galgaev.quran.tab_frags;

import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.fragments.StarsHadisiFragment;
import ing.galgaev.quran.fragments.StarsKrepostFragment;
import ing.galgaev.quran.fragments.StarsNamesFragment;
import ing.galgaev.quran.fragments.StarsQuranFragment;
import ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment;
import ing.galgaev.quran.menu.MenuF_Fonts;

/* loaded from: classes.dex */
public class StarsChooser extends Fragment {
    private Button btHadisi;
    private Button btImena;
    private Button btKrepost;
    private Button btQuran;
    private FragmentTransaction fTrans;
    private StarsHadisiFragment fragStarsHadisi;
    private StarsNamesFragment fragStarsNames;
    StarsQuranGroupsChapFragment fragStarsQGroups;
    private StarsKrepostFragment fragStrarsKrepost;
    private StarsQuranFragment fragStrarsQuran;
    private SharedPreferences sPref;
    private Typeface tf;
    private final int QURAN = 1;
    private final int KREPOST = 2;
    private final int IMENA = 3;
    private final int HADISI_40 = 4;
    private final int UKAZATEL = 5;
    private final String TAG = getClass().getSimpleName();
    View.OnClickListener chooseClick = new View.OnClickListener() { // from class: ing.galgaev.quran.tab_frags.StarsChooser.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            StarsChooser starsChooser = StarsChooser.this;
            starsChooser.fTrans = starsChooser.getChildFragmentManager().beginTransaction();
            SharedPreferences.Editor edit = StarsChooser.this.sPref.edit();
            switch (view.getId()) {
                case R.id.btnStarHadisi /* 2131296379 */:
                    StarsChooser.this.uiHadisi();
                    StarsChooser.this.fTrans.replace(R.id.frgmCont, StarsChooser.this.fragStarsHadisi);
                    edit.putInt("starsLastMenuInBox", 4);
                    break;
                case R.id.btnStarImena /* 2131296380 */:
                    StarsChooser.this.uiImena();
                    StarsChooser.this.fTrans.replace(R.id.frgmCont, StarsChooser.this.fragStarsNames);
                    edit.putInt("starsLastMenuInBox", 3);
                    break;
                case R.id.btnStarKrepost /* 2131296381 */:
                    StarsChooser.this.uiKrepost();
                    StarsChooser.this.fTrans.replace(R.id.frgmCont, StarsChooser.this.fragStrarsKrepost);
                    edit.putInt("starsLastMenuInBox", 2);
                    break;
                case R.id.btnStarQuran /* 2131296382 */:
                    StarsChooser.this.uiQuran();
                    StarsChooser.this.fTrans.replace(R.id.frgmCont, StarsChooser.this.fragStarsQGroups);
                    edit.putInt("starsLastMenuInBox", 1);
                    break;
            }
            StarsChooser.this.fTrans.commit();
            edit.commit();
        }
    };
    int pressedStateBackStyle = R.drawable.krepost_groups_text_bottom_state_pressed;
    int normalStateBackStyle = R.drawable.krepost_groups_bottom_states;

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.stars_box, viewGroup, false);
        FragmentActivity activity = getActivity();
        getActivity();
        this.sPref = activity.getSharedPreferences(Common_Page_Activity.COMMON, 0);
        this.fragStarsQGroups = new StarsQuranGroupsChapFragment();
        this.fragStrarsQuran = new StarsQuranFragment();
        this.fragStrarsKrepost = new StarsKrepostFragment();
        this.fragStarsNames = new StarsNamesFragment();
        this.fragStarsHadisi = new StarsHadisiFragment();
        this.tf = Typeface.createFromAsset(getActivity().getAssets(), MenuF_Fonts.RU_FONT_15);
        this.btQuran = (Button) inflate.findViewById(R.id.btnStarQuran);
        this.btKrepost = (Button) inflate.findViewById(R.id.btnStarKrepost);
        this.btImena = (Button) inflate.findViewById(R.id.btnStarImena);
        this.btHadisi = (Button) inflate.findViewById(R.id.btnStarHadisi);
        this.normalStateBackStyle = KrepostChooser.themeAttributeToColor(R.attr.themeBoxFragChooserBackDraw_normal, getActivity(), R.drawable.krepost_groups_bottom_states);
        this.pressedStateBackStyle = KrepostChooser.themeAttributeToColor(R.attr.themeBoxFragChooserBackDraw_pressed, getActivity(), R.drawable.krepost_groups_text_bottom_state_pressed);
        setButtomData(this.btQuran);
        setButtomData(this.btKrepost);
        setButtomData(this.btImena);
        setButtomData(this.btHadisi);
        firstVisualLoad();
        setHasOptionsMenu(true);
        return inflate;
    }

    private void setButtomData(Button button) {
        button.setOnClickListener(this.chooseClick);
        button.setTypeface(this.tf, 1);
    }

    private void firstVisualLoad() {
        this.fTrans = getChildFragmentManager().beginTransaction();
        int i = this.sPref.getInt("starsLastMenuInBox", 1);
        if (i == 1) {
            uiQuran();
            this.fTrans.replace(R.id.frgmCont, this.fragStarsQGroups);
        } else if (i == 2) {
            this.fTrans.replace(R.id.frgmCont, this.fragStrarsKrepost);
            uiKrepost();
        } else if (i == 3) {
            uiImena();
            this.fTrans.replace(R.id.frgmCont, this.fragStarsNames);
        } else if (i == 4) {
            uiHadisi();
            this.fTrans.replace(R.id.frgmCont, this.fragStarsHadisi);
        }
        this.fTrans.commit();
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void uiQuran() {
        uiRESET();
        this.btQuran.setBackgroundResource(this.pressedStateBackStyle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void uiKrepost() {
        uiRESET();
        this.btKrepost.setBackgroundResource(this.pressedStateBackStyle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void uiImena() {
        uiRESET();
        this.btImena.setBackgroundResource(this.pressedStateBackStyle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void uiHadisi() {
        uiRESET();
        this.btHadisi.setBackgroundResource(this.pressedStateBackStyle);
    }

    private void uiRESET() {
        this.btQuran.setBackgroundResource(this.normalStateBackStyle);
        this.btKrepost.setBackgroundResource(this.normalStateBackStyle);
        this.btImena.setBackgroundResource(this.normalStateBackStyle);
        this.btHadisi.setBackgroundResource(this.normalStateBackStyle);
    }
}
