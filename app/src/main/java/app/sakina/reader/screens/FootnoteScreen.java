package app.sakina.reader.screens;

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
import app.sakina.reader.R;
import app.sakina.reader.core.AppLog;

public class FootnoteScreen extends FragmentActivity {
    int nomerSnoski;
    String[] snoski;
    String tipSnoski;

    @Override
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
            AppLog.d("myTags", "Snoska: getQueryParameter  - NullPointerException " + e.getMessage());
        }
        this.snoski = getResources().getStringArray(getResources().getIdentifier("snoski_" + this.tipSnoski, "array", "app.sakina.reader"));
        TextView textView = (TextView) findViewById(R.id.tv_snoska);
        textView.setText(Html.fromHtml(this.snoski[this.nomerSnoski]));
        textView.setOnTouchListener(new View.OnTouchListener() {
            @Override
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
