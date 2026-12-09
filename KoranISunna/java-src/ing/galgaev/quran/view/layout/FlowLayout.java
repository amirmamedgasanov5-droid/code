package ing.galgaev.quran.view.layout;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class FlowLayout extends ViewGroup {
    public static final int HORIZONTAL = 0;
    public static final int VERTICAL = 1;
    private int horizontalSpacing;
    private int orientation;
    private boolean rtl;
    private int verticalSpacing;

    public FlowLayout(Context context) {
        super(context);
        this.horizontalSpacing = 0;
        this.verticalSpacing = 0;
        this.orientation = 0;
        this.rtl = true;
        readStyleParameters(context, null);
    }

    public FlowLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.horizontalSpacing = 0;
        this.verticalSpacing = 0;
        this.orientation = 0;
        this.rtl = true;
        readStyleParameters(context, attributeSet);
    }

    public FlowLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.horizontalSpacing = 0;
        this.verticalSpacing = 0;
        this.orientation = 0;
        this.rtl = true;
        readStyleParameters(context, attributeSet);
    }

    private void realignBottom(int i, int i2, int i3) {
        while (i < i2) {
            View childAt = getChildAt(i);
            if (childAt.getVisibility() != 8) {
                ((LayoutParams) childAt.getLayoutParams()).y += i3 - childAt.getMeasuredHeight();
            }
            i++;
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        int i9;
        int i10;
        int paddingTop;
        int i11;
        int size = (View.MeasureSpec.getSize(i) - getPaddingRight()) - getPaddingLeft();
        int size2 = (View.MeasureSpec.getSize(i2) - getPaddingRight()) - getPaddingLeft();
        int mode = View.MeasureSpec.getMode(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        if (this.orientation == 0) {
            i3 = size;
            i4 = mode;
        } else {
            i3 = size2;
            i4 = mode2;
        }
        int childCount = getChildCount();
        int i12 = 0;
        int i13 = 0;
        int i14 = 0;
        int i15 = 0;
        int i16 = 0;
        int i17 = 0;
        int i18 = 0;
        int i19 = 0;
        while (i12 < childCount) {
            View childAt = getChildAt(i12);
            int i20 = i13;
            if (childAt.getVisibility() == 8) {
                i5 = size;
                i6 = size2;
                i13 = i20;
            } else {
                childAt.measure(View.MeasureSpec.makeMeasureSpec(size, mode == 1073741824 ? Integer.MIN_VALUE : mode), View.MeasureSpec.makeMeasureSpec(size2, mode2 == 1073741824 ? Integer.MIN_VALUE : mode2));
                LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
                int horizontalSpacing = getHorizontalSpacing(layoutParams);
                int verticalSpacing = getVerticalSpacing(layoutParams);
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                i5 = size;
                if (this.orientation == 0) {
                    i6 = size2;
                    i7 = measuredHeight;
                    verticalSpacing = horizontalSpacing;
                    horizontalSpacing = verticalSpacing;
                } else {
                    i6 = size2;
                    i7 = measuredWidth;
                    measuredWidth = measuredHeight;
                }
                int i21 = i17 + measuredWidth;
                i17 = i21 + verticalSpacing;
                if (layoutParams.newLine || (i4 != 0 && i21 > i3)) {
                    if (this.orientation == 0) {
                        realignBottom(i15, i12, i16);
                        i15 = i12;
                    }
                    i19 += i18;
                    i17 = measuredWidth + verticalSpacing;
                    i16 = i7;
                    i9 = i7 + horizontalSpacing;
                    i10 = i15;
                    i8 = measuredWidth;
                } else {
                    int i22 = i15;
                    i8 = i21;
                    i9 = i18;
                    i10 = i22;
                }
                int max = Math.max(i9, horizontalSpacing + i7);
                int max2 = Math.max(i16, i7);
                if (this.orientation == 0) {
                    if (this.rtl) {
                        i11 = (i3 - getPaddingRight()) - i8;
                    } else {
                        i11 = (getPaddingLeft() + i8) - measuredWidth;
                    }
                    paddingTop = getPaddingTop() + i19;
                } else {
                    int paddingLeft = getPaddingLeft() + i19;
                    paddingTop = (getPaddingTop() + i8) - measuredHeight;
                    i11 = paddingLeft;
                }
                layoutParams.setPosition(i11, paddingTop);
                i14 = Math.max(i14, i8);
                i16 = max2;
                i13 = i19 + max2;
                i15 = i10;
                i18 = max;
            }
            i12++;
            size = i5;
            size2 = i6;
        }
        int i23 = i13;
        if (this.orientation == 0) {
            realignBottom(i15, childCount, i16);
            setMeasuredDimension(resolveSize(i14, i), resolveSize(i23, i2));
        } else {
            setMeasuredDimension(resolveSize(i23, i), resolveSize(i14, i2));
        }
    }

    private int getVerticalSpacing(LayoutParams layoutParams) {
        if (!layoutParams.verticalSpacingSpecified()) {
            return this.verticalSpacing;
        }
        return layoutParams.verticalSpacing;
    }

    private int getHorizontalSpacing(LayoutParams layoutParams) {
        if (!layoutParams.horizontalSpacingSpecified()) {
            return this.horizontalSpacing;
        }
        return layoutParams.horizontalSpacing;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int childCount = getChildCount();
        for (int i5 = 0; i5 < childCount; i5++) {
            View childAt = getChildAt(i5);
            LayoutParams layoutParams = (LayoutParams) childAt.getLayoutParams();
            childAt.layout(layoutParams.x, layoutParams.y, layoutParams.x + childAt.getMeasuredWidth(), layoutParams.y + childAt.getMeasuredHeight());
        }
    }

    @Override // android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof LayoutParams;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.view.ViewGroup
    public LayoutParams generateDefaultLayoutParams() {
        return new LayoutParams(-2, -2);
    }

    @Override // android.view.ViewGroup
    public LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new LayoutParams(getContext(), attributeSet);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.view.ViewGroup
    public LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new LayoutParams(layoutParams);
    }

    private void readStyleParameters(Context context, AttributeSet attributeSet) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.FlowLayout);
        try {
            this.horizontalSpacing = obtainStyledAttributes.getDimensionPixelSize(9, 0);
            this.verticalSpacing = obtainStyledAttributes.getDimensionPixelSize(14, 0);
            this.orientation = obtainStyledAttributes.getInteger(12, 0);
            this.rtl = obtainStyledAttributes.getBoolean(13, true);
        } finally {
            obtainStyledAttributes.recycle();
        }
    }

    public static class LayoutParams extends ViewGroup.LayoutParams {
        private static int NO_SPACING = -1;
        private int horizontalSpacing;
        private boolean newLine;
        private int verticalSpacing;
        private int x;
        private int y;

        public LayoutParams(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            int i = NO_SPACING;
            this.horizontalSpacing = i;
            this.verticalSpacing = i;
            this.newLine = false;
            readStyleParameters(context, attributeSet);
        }

        public LayoutParams(int i, int i2) {
            super(i, i2);
            int i3 = NO_SPACING;
            this.horizontalSpacing = i3;
            this.verticalSpacing = i3;
            this.newLine = false;
        }

        public LayoutParams(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            int i = NO_SPACING;
            this.horizontalSpacing = i;
            this.verticalSpacing = i;
            this.newLine = false;
        }

        public boolean horizontalSpacingSpecified() {
            return this.horizontalSpacing != NO_SPACING;
        }

        public boolean verticalSpacingSpecified() {
            return this.verticalSpacing != NO_SPACING;
        }

        public void setPosition(int i, int i2) {
            this.x = i;
            this.y = i2;
        }

        private void readStyleParameters(Context context, AttributeSet attributeSet) {
            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.FlowLayout_LayoutParams);
            try {
                this.horizontalSpacing = obtainStyledAttributes.getDimensionPixelSize(0, NO_SPACING);
                this.verticalSpacing = obtainStyledAttributes.getDimensionPixelSize(2, NO_SPACING);
                this.newLine = obtainStyledAttributes.getBoolean(1, false);
            } finally {
                obtainStyledAttributes.recycle();
            }
        }
    }
}
