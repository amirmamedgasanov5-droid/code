package app.sakina.reader.pages;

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
import app.sakina.reader.R;
import app.sakina.reader.screens.ArticlePageActivity;
import app.sakina.reader.fragments.FavoritesHadithFragment;
import app.sakina.reader.fragments.FavoritesAzkarFragment;
import app.sakina.reader.fragments.FavoritesNamesFragment;
import app.sakina.reader.fragments.FavoritesQuranFragment;
import app.sakina.reader.fragments.FavoritesQuranGroupsChapFragment;
import app.sakina.reader.settings.SettingsFonts;

public class FavoritesChooser extends Fragment {
    private Button btHadisi;
    private Button btImena;
    private Button btKrepost;
    private Button btQuran;
    private FragmentTransaction fTrans;
    private FavoritesHadithFragment fragStarsHadisi;
    private FavoritesNamesFragment fragStarsNames;
    FavoritesQuranGroupsChapFragment fragStarsQGroups;
    private FavoritesAzkarFragment fragStrarsKrepost;
    private FavoritesQuranFragment fragStrarsQuran;
    private SharedPreferences sPref;
    private Typeface tf;
    private final int QURAN = 1;
    private final int KREPOST = 2;
    private final int IMENA = 3;
    private final int HADISI_40 = 4;
    private final int UKAZATEL = 5;
    private final String TAG = getClass().getSimpleName();
    View.OnClickListener chooseClick = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            FavoritesChooser starsChooser = FavoritesChooser.this;
            starsChooser.fTrans = starsChooser.getChildFragmentManager().beginTransaction();
            SharedPreferences.Editor edit = FavoritesChooser.this.sPref.edit();
            switch (view.getId()) {
                case R.id.btnStarHadisi /* 2131296379 */:
                    FavoritesChooser.this.uiHadisi();
                    FavoritesChooser.this.fTrans.replace(R.id.frgmCont, FavoritesChooser.this.fragStarsHadisi);
                    edit.putInt("starsLastMenuInBox", 4);
                    break;
                case R.id.btnStarImena /* 2131296380 */:
                    FavoritesChooser.this.uiImena();
                    FavoritesChooser.this.fTrans.replace(R.id.frgmCont, FavoritesChooser.this.fragStarsNames);
                    edit.putInt("starsLastMenuInBox", 3);
                    break;
                case R.id.btnStarKrepost /* 2131296381 */:
                    FavoritesChooser.this.uiKrepost();
                    FavoritesChooser.this.fTrans.replace(R.id.frgmCont, FavoritesChooser.this.fragStrarsKrepost);
                    edit.putInt("starsLastMenuInBox", 2);
                    break;
                case R.id.btnStarQuran /* 2131296382 */:
                    FavoritesChooser.this.uiQuran();
                    FavoritesChooser.this.fTrans.replace(R.id.frgmCont, FavoritesChooser.this.fragStarsQGroups);
                    edit.putInt("starsLastMenuInBox", 1);
                    break;
            }
            FavoritesChooser.this.fTrans.commit();
            edit.commit();
        }
    };
    int pressedStateBackStyle = R.drawable.krepost_groups_text_bottom_state_pressed;
    int normalStateBackStyle = R.drawable.krepost_groups_bottom_states;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override
    public void onResume() {
        super.onResume();
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.stars_box, viewGroup, false);
        FragmentActivity activity = getActivity();
        getActivity();
        this.sPref = activity.getSharedPreferences(ArticlePageActivity.COMMON, 0);
        this.fragStarsQGroups = new FavoritesQuranGroupsChapFragment();
        this.fragStrarsQuran = new FavoritesQuranFragment();
        this.fragStrarsKrepost = new FavoritesAzkarFragment();
        this.fragStarsNames = new FavoritesNamesFragment();
        this.fragStarsHadisi = new FavoritesHadithFragment();
        this.tf = Typeface.createFromAsset(getActivity().getAssets(), SettingsFonts.RU_FONT_15);
        this.btQuran = (Button) inflate.findViewById(R.id.btnStarQuran);
        this.btKrepost = (Button) inflate.findViewById(R.id.btnStarKrepost);
        this.btImena = (Button) inflate.findViewById(R.id.btnStarImena);
        this.btHadisi = (Button) inflate.findViewById(R.id.btnStarHadisi);
        this.normalStateBackStyle = AzkarChooser.themeAttributeToColor(R.attr.themeBoxFragChooserBackDraw_normal, getActivity(), R.drawable.krepost_groups_bottom_states);
        this.pressedStateBackStyle = AzkarChooser.themeAttributeToColor(R.attr.themeBoxFragChooserBackDraw_pressed, getActivity(), R.drawable.krepost_groups_text_bottom_state_pressed);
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

    @Override
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    public void uiQuran() {
        uiRESET();
        this.btQuran.setBackgroundResource(this.pressedStateBackStyle);
    }

    public void uiKrepost() {
        uiRESET();
        this.btKrepost.setBackgroundResource(this.pressedStateBackStyle);
    }

    public void uiImena() {
        uiRESET();
        this.btImena.setBackgroundResource(this.pressedStateBackStyle);
    }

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
