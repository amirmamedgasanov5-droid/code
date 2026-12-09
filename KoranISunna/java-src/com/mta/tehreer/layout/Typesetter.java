package com.mta.tehreer.layout;

import android.graphics.RectF;
import android.text.SpannableString;
import android.text.Spanned;
import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.internal.layout.BreakResolver;
import com.mta.tehreer.internal.layout.ParagraphCollection;
import com.mta.tehreer.internal.layout.RunCollection;
import com.mta.tehreer.internal.layout.ShapeResolver;
import com.mta.tehreer.internal.layout.TokenResolver;
import com.mta.tehreer.internal.util.Preconditions;
import com.mta.tehreer.internal.util.StringUtils;
import com.mta.tehreer.layout.style.TypeSizeSpan;
import com.mta.tehreer.layout.style.TypefaceSpan;
import java.util.Collections;
import java.util.List;

/* loaded from: classes.dex */
public class Typesetter {
    private ParagraphCollection mBidiParagraphs;
    private byte[] mBreakRecord;
    private RunCollection mIntrinsicRuns;
    private Spanned mSpanned;
    private String mText;

    public Typesetter(String str, Typeface typeface, float f) {
        Preconditions.checkNotNull(str, "text");
        Preconditions.checkNotNull(typeface, "typeface");
        Preconditions.checkArgument(str.length() > 0, "Text is empty");
        SpannableString spannableString = new SpannableString(str);
        spannableString.setSpan(new TypefaceSpan(typeface), 0, str.length(), 18);
        spannableString.setSpan(new TypeSizeSpan(f), 0, str.length(), 18);
        init(str, spannableString, null);
    }

    public Typesetter(Spanned spanned) {
        this(spanned, null);
    }

    public Typesetter(Spanned spanned, List<Object> list) {
        Preconditions.checkNotNull(spanned, "spanned");
        Preconditions.checkArgument(spanned.length() > 0, "Text is empty");
        init(StringUtils.copyString(spanned), spanned, list);
    }

    private void init(String str, Spanned spanned, List<Object> list) {
        this.mText = str;
        this.mSpanned = spanned;
        this.mBreakRecord = new byte[str.length()];
        this.mBidiParagraphs = new ParagraphCollection();
        this.mIntrinsicRuns = new RunCollection();
        if (list == null) {
            list = Collections.EMPTY_LIST;
        }
        BreakResolver.fillBreaks(this.mText, this.mBreakRecord);
        ShapeResolver.fillRuns(this.mText, this.mSpanned, list, this.mBreakRecord, this.mBidiParagraphs, this.mIntrinsicRuns);
    }

    public Spanned getSpanned() {
        return this.mSpanned;
    }

    ParagraphCollection getParagraphs() {
        return this.mBidiParagraphs;
    }

    RunCollection getRuns() {
        return this.mIntrinsicRuns;
    }

    byte[] getBreaks() {
        return this.mBreakRecord;
    }

    private void checkSubRange(int i, int i2) {
        Preconditions.checkArgument(i >= 0, "Char Start: " + i);
        Preconditions.checkArgument(i2 <= this.mText.length(), "Char End: " + i2 + ", Text Length: " + this.mText.length());
        Preconditions.checkArgument(i2 > i, "Bad Range: [" + i + ", " + i2 + ')');
    }

    public int suggestForwardBreak(int i, int i2, float f, BreakMode breakMode) {
        Preconditions.checkNotNull(breakMode, "breakMode");
        checkSubRange(i, i2);
        int i3 = AnonymousClass1.$SwitchMap$com$mta$tehreer$layout$BreakMode[breakMode.ordinal()];
        if (i3 == 1) {
            return BreakResolver.suggestForwardCharBreak(this.mText, this.mIntrinsicRuns, this.mBreakRecord, i, i2, f);
        }
        if (i3 != 2) {
            return -1;
        }
        return BreakResolver.suggestForwardLineBreak(this.mText, this.mIntrinsicRuns, this.mBreakRecord, i, i2, f);
    }

    /* renamed from: com.mta.tehreer.layout.Typesetter$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$mta$tehreer$layout$BreakMode = new int[BreakMode.values().length];

        static {
            try {
                $SwitchMap$com$mta$tehreer$layout$BreakMode[BreakMode.CHARACTER.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$mta$tehreer$layout$BreakMode[BreakMode.LINE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public int suggestBackwardBreak(int i, int i2, float f, BreakMode breakMode) {
        Preconditions.checkNotNull(breakMode, "breakMode");
        checkSubRange(i, i2);
        int i3 = AnonymousClass1.$SwitchMap$com$mta$tehreer$layout$BreakMode[breakMode.ordinal()];
        if (i3 == 1) {
            return BreakResolver.suggestBackwardCharBreak(this.mText, this.mIntrinsicRuns, this.mBreakRecord, i, i2, f);
        }
        if (i3 != 2) {
            return -1;
        }
        return BreakResolver.suggestBackwardLineBreak(this.mText, this.mIntrinsicRuns, this.mBreakRecord, i, i2, f);
    }

    public ComposedLine createSimpleLine(int i, int i2) {
        checkSubRange(i, i2);
        LineResolver lineResolver = new LineResolver();
        lineResolver.reset(this.mSpanned, this.mBidiParagraphs, this.mIntrinsicRuns);
        return lineResolver.createSimpleLine(i, i2);
    }

    public ComposedLine createTruncatedLine(int i, int i2, float f, BreakMode breakMode, TruncationPlace truncationPlace) {
        Preconditions.checkNotNull(breakMode, "breakMode");
        Preconditions.checkNotNull(truncationPlace, "truncationPlace");
        checkSubRange(i, i2);
        LineResolver lineResolver = new LineResolver();
        lineResolver.reset(this.mSpanned, this.mBidiParagraphs, this.mIntrinsicRuns);
        return lineResolver.createCompactLine(i, i2, f, this.mBreakRecord, breakMode, truncationPlace, TokenResolver.createToken(this.mIntrinsicRuns, i, i2, truncationPlace, null));
    }

    public ComposedLine createTruncatedLine(int i, int i2, float f, BreakMode breakMode, TruncationPlace truncationPlace, String str) {
        Preconditions.checkNotNull(breakMode, "breakMode");
        Preconditions.checkNotNull(truncationPlace, "truncationPlace");
        Preconditions.checkNotNull(str, "truncationToken");
        checkSubRange(i, i2);
        Preconditions.checkArgument(str.length() > 0, "Truncation token is empty");
        LineResolver lineResolver = new LineResolver();
        lineResolver.reset(this.mSpanned, this.mBidiParagraphs, this.mIntrinsicRuns);
        return lineResolver.createCompactLine(i, i2, f, this.mBreakRecord, breakMode, truncationPlace, TokenResolver.createToken(this.mIntrinsicRuns, i, i2, truncationPlace, str));
    }

    public ComposedLine createTruncatedLine(int i, int i2, float f, BreakMode breakMode, TruncationPlace truncationPlace, ComposedLine composedLine) {
        Preconditions.checkNotNull(breakMode, "breakMode");
        Preconditions.checkNotNull(truncationPlace, "truncationPlace");
        Preconditions.checkNotNull(composedLine, "truncationToken");
        checkSubRange(i, i2);
        LineResolver lineResolver = new LineResolver();
        lineResolver.reset(this.mSpanned, this.mBidiParagraphs, this.mIntrinsicRuns);
        return lineResolver.createCompactLine(i, i2, f, this.mBreakRecord, breakMode, truncationPlace, composedLine);
    }

    public ComposedFrame createFrame(int i, int i2, RectF rectF, TextAlignment textAlignment) {
        Preconditions.checkNotNull(rectF, "frameRect");
        Preconditions.checkNotNull(textAlignment, "textAlignment");
        checkSubRange(i, i2);
        Preconditions.checkArgument(!rectF.isEmpty(), "Frame rect is empty");
        FrameResolver frameResolver = new FrameResolver();
        frameResolver.setTypesetter(this);
        frameResolver.setFrameBounds(rectF);
        frameResolver.setTextAlignment(textAlignment);
        return frameResolver.createFrame(i, i2);
    }
}
