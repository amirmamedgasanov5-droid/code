package ing.galgaev.quran.activity;

import android.content.Intent;
import android.os.Bundle;
import android.text.Html;
import android.text.Layout;
import android.text.Spannable;
import android.text.style.ClickableSpan;
import android.view.MotionEvent;
import android.view.View;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class Snoska extends FragmentActivity {
    int nomerSnoski;
    String[] snoski;
    String tipSnoski;

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        setContentView(R.layout.snoski);
        Intent intent = getIntent();
        try {
            this.tipSnoski = intent.getData().getQueryParameter("tip");
            this.nomerSnoski = Integer.parseInt(intent.getData().getQueryParameter("snoska")) - 1;
        } catch (NullPointerException e) {
            e.printStackTrace();
            Log.d("myTags", "Snoska: getQueryParameter  - NullPointerException " + e.getMessage());
        }
        this.snoski = getResources().getStringArray(getResources().getIdentifier("snoski_" + this.tipSnoski, "array", "ing.galgaev.quran"));
        TextView textView = (TextView) findViewById(R.id.tv_snoska);
        textView.setText(Html.fromHtml(this.snoski[this.nomerSnoski]));
        textView.setOnTouchListener(new View.OnTouchListener() { // from class: ing.galgaev.quran.activity.Snoska.1
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                TextView textView2 = (TextView) view;
                Spannable newSpannable = Spannable.Factory.getInstance().newSpannable(textView2.getText());
                int action = motionEvent.getAction();
                if (action != 1 && action != 0) {
                    return false;
                }
                int x = (int) motionEvent.getX();
                int y = (int) motionEvent.getY();
                int totalPaddingLeft = x - textView2.getTotalPaddingLeft();
                int totalPaddingTop = y - textView2.getTotalPaddingTop();
                int scrollX = totalPaddingLeft + textView2.getScrollX();
                int scrollY = totalPaddingTop + textView2.getScrollY();
                Layout layout = textView2.getLayout();
                int offsetForHorizontal = layout.getOffsetForHorizontal(layout.getLineForVertical(scrollY), scrollX);
                ClickableSpan[] clickableSpanArr = (ClickableSpan[]) newSpannable.getSpans(offsetForHorizontal, offsetForHorizontal, ClickableSpan.class);
                if (clickableSpanArr.length == 0) {
                    return false;
                }
                if (action == 1) {
                    clickableSpanArr[0].onClick(textView2);
                }
                return true;
            }
        });
    }
}
