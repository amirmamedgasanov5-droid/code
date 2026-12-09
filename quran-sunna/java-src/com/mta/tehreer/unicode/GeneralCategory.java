package com.mta.tehreer.unicode;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* loaded from: classes.dex */
public final class GeneralCategory {
    public static final int CLOSE_PUNCTUATION = 15;
    public static final int CONNECTOR_PUNCTUATION = 12;
    public static final int CONTROL = 26;
    public static final int CURRENCY_SYMBOL = 20;
    public static final int DASH_PUNCTUATION = 13;
    public static final int DECIMAL_NUMBER = 9;
    public static final int ENCLOSING_MARK = 8;
    public static final int FINAL_PUNCTUATION = 17;
    public static final int FORMAT = 27;
    public static final int INITIAL_PUNCTUATION = 16;
    public static final int LETTER_NUMBER = 10;
    public static final int LINE_SEPARATOR = 24;
    public static final int LOWERCASE_LETTER = 2;
    public static final int MATH_SYMBOL = 19;
    public static final int MODIFIER_LETTER = 4;
    public static final int MODIFIER_SYMBOL = 21;
    public static final int NONSPACING_MARK = 6;
    public static final int OPEN_PUNCTUATION = 14;
    public static final int OTHER_LETTER = 5;
    public static final int OTHER_NUMBER = 11;
    public static final int OTHER_PUNCTUATION = 18;
    public static final int OTHER_SYMBOL = 22;
    public static final int PARAGRAPH_SEPARATOR = 25;
    public static final int PRIVATE_USE = 29;
    public static final int SPACE_SEPARATOR = 23;
    public static final int SPACING_MARK = 7;
    public static final int SURROGATE = 28;
    public static final int TITLECASE_LETTER = 3;
    public static final int UNASSIGNED = 30;
    public static final int UPPERCASE_LETTER = 1;

    @Retention(RetentionPolicy.SOURCE)
    public @interface Value {
    }

    private GeneralCategory() {
    }
}
