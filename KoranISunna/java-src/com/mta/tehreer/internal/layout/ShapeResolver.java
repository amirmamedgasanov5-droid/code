package com.mta.tehreer.internal.layout;

import android.graphics.Paint;
import android.text.Spanned;
import android.text.style.ReplacementSpan;
import com.mta.tehreer.collections.FloatList;
import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.internal.util.Preconditions;
import com.mta.tehreer.sfnt.ShapingEngine;
import com.mta.tehreer.sfnt.ShapingOrder;
import com.mta.tehreer.sfnt.ShapingResult;
import com.mta.tehreer.sfnt.WritingDirection;
import com.mta.tehreer.unicode.BaseDirection;
import com.mta.tehreer.unicode.BidiAlgorithm;
import com.mta.tehreer.unicode.BidiParagraph;
import com.mta.tehreer.unicode.BidiRun;
import com.mta.tehreer.unicode.Script;
import com.mta.tehreer.unicode.ScriptClassifier;
import com.mta.tehreer.unicode.ScriptRun;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class ShapeResolver {
    public static void fillRuns(String str, Spanned spanned, List<Object> list, byte[] bArr, List<BidiParagraph> list2, List<IntrinsicRun> list3) {
        BidiAlgorithm bidiAlgorithm;
        ShapingEngine shapingEngine;
        try {
            bidiAlgorithm = new BidiAlgorithm(str);
            try {
                shapingEngine = new ShapingEngine();
            } catch (Throwable th) {
                th = th;
                shapingEngine = null;
            }
        } catch (Throwable th2) {
            th = th2;
            bidiAlgorithm = null;
            shapingEngine = null;
        }
        try {
            ScriptClassifier scriptClassifier = new ScriptClassifier(str);
            ShapingRunLocator shapingRunLocator = new ShapingRunLocator(spanned, list);
            BaseDirection baseDirection = BaseDirection.DEFAULT_LEFT_TO_RIGHT;
            byte b = 1;
            byte typeMode = BreakResolver.typeMode(BreakResolver.PARAGRAPH, true);
            byte typeMode2 = BreakResolver.typeMode(BreakResolver.PARAGRAPH, false);
            int length = str.length();
            int i = 0;
            while (i != length) {
                BidiParagraph createParagraph = bidiAlgorithm.createParagraph(i, length, baseDirection);
                Iterator<BidiRun> it = createParagraph.getLogicalRuns().iterator();
                while (it.hasNext()) {
                    BidiRun next = it.next();
                    for (ScriptRun scriptRun : scriptClassifier.getScriptRuns(next.charStart, next.charEnd)) {
                        int openTypeTag = Script.getOpenTypeTag(scriptRun.script);
                        WritingDirection scriptDirection = ShapingEngine.getScriptDirection(openTypeTag);
                        boolean z = (next.embeddingLevel & b) == b;
                        ShapingOrder shapingOrder = (z && scriptDirection == WritingDirection.LEFT_TO_RIGHT) | (!z && scriptDirection == WritingDirection.RIGHT_TO_LEFT) ? ShapingOrder.BACKWARD : ShapingOrder.FORWARD;
                        shapingRunLocator.reset(scriptRun.charStart, scriptRun.charEnd);
                        shapingEngine.setScriptTag(openTypeTag);
                        shapingEngine.setWritingDirection(scriptDirection);
                        shapingEngine.setShapingOrder(shapingOrder);
                        resolveTypefaces(str, spanned, list3, shapingRunLocator, shapingEngine, next.embeddingLevel);
                        createParagraph = createParagraph;
                        next = next;
                        length = length;
                        b = 1;
                    }
                }
                BidiParagraph bidiParagraph = createParagraph;
                int i2 = length;
                list2.add(bidiParagraph);
                int charStart = bidiParagraph.getCharStart();
                bArr[charStart] = (byte) (bArr[charStart] | typeMode2);
                int charEnd = bidiParagraph.getCharEnd() - 1;
                bArr[charEnd] = (byte) (bArr[charEnd] | typeMode);
                b = 1;
                i = bidiParagraph.getCharEnd();
                length = i2;
            }
            shapingEngine.dispose();
            bidiAlgorithm.dispose();
        } catch (Throwable th3) {
            th = th3;
            if (shapingEngine != null) {
                shapingEngine.dispose();
            }
            if (bidiAlgorithm != null) {
                bidiAlgorithm.dispose();
            }
            throw th;
        }
    }

    private static void resolveTypefaces(String str, Spanned spanned, List<IntrinsicRun> list, ShapingRunLocator shapingRunLocator, ShapingEngine shapingEngine, byte b) {
        List<IntrinsicRun> list2;
        Paint.FontMetricsInt fontMetricsInt;
        IntrinsicRun intrinsicRun;
        ShapingResult shapingResult;
        boolean[] zArr = null;
        Paint.FontMetricsInt fontMetricsInt2 = null;
        while (shapingRunLocator.moveNext()) {
            int runStart = shapingRunLocator.getRunStart();
            int runEnd = shapingRunLocator.getRunEnd();
            Typeface typeface = shapingRunLocator.getTypeface();
            Preconditions.checkArgument(typeface != null, "No typeface is specified for range [" + runStart + ", " + runEnd + ')');
            float typeSize = shapingRunLocator.getTypeSize();
            float unitsPerEm = typeSize / ((float) typeface.getUnitsPerEm());
            float ascent = ((float) typeface.getAscent()) * unitsPerEm;
            float descent = ((float) typeface.getDescent()) * unitsPerEm;
            float leading = ((float) typeface.getLeading()) * unitsPerEm;
            ReplacementSpan replacement = shapingRunLocator.getReplacement();
            if (replacement == null) {
                shapingEngine.setTypeface(typeface);
                shapingEngine.setTypeSize(typeSize);
                try {
                    ShapingResult shapeText = shapingEngine.shapeText(str, runStart, runEnd);
                    try {
                        WritingDirection writingDirection = shapingEngine.getWritingDirection();
                        boolean isBackward = shapeText.isBackward();
                        int[] array = shapeText.getGlyphIds().toArray();
                        float[] array2 = shapeText.getGlyphOffsets().toArray();
                        float[] array3 = shapeText.getGlyphAdvances().toArray();
                        int[] array4 = shapeText.getClusterMap().toArray();
                        FloatList caretEdges = shapeText.getCaretEdges(zArr);
                        float scaleX = shapingRunLocator.getScaleX();
                        if (Float.compare(scaleX, 1.0f) != 0) {
                            for (int i = 0; i < array.length; i++) {
                                int i2 = i * 2;
                                array2[i2] = array2[i2] * scaleX;
                                array3[i] = array3[i] * scaleX;
                            }
                        }
                        float baselineShift = shapingRunLocator.getBaselineShift();
                        if (Float.compare(baselineShift, 0.0f) != 0) {
                            for (int i3 = 0; i3 < array.length; i3++) {
                                int i4 = (i3 * 2) + 1;
                                array2[i4] = array2[i4] + baselineShift;
                            }
                        }
                        shapingResult = shapeText;
                        try {
                            IntrinsicRun intrinsicRun2 = new IntrinsicRun(runStart, runEnd, isBackward, b, writingDirection, typeface, typeSize, ascent, descent, leading, array, array2, array3, array4, caretEdges);
                            if (shapingResult != null) {
                                shapingResult.dispose();
                            }
                            fontMetricsInt = fontMetricsInt2;
                            intrinsicRun = intrinsicRun2;
                            list2 = list;
                        } catch (Throwable th) {
                            th = th;
                            if (shapingResult != null) {
                                shapingResult.dispose();
                            }
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        shapingResult = shapeText;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    shapingResult = null;
                }
            } else {
                if (fontMetricsInt2 == null) {
                    fontMetricsInt2 = new Paint.FontMetricsInt();
                }
                fontMetricsInt2.ascent = (int) (-(ascent + 0.5f));
                fontMetricsInt2.descent = (int) (descent + 0.5f);
                fontMetricsInt2.leading = (int) (leading + 0.5f);
                int glyphId = typeface.getGlyphId(32);
                int size = replacement.getSize(null, spanned, runStart, runEnd, fontMetricsInt2);
                int i5 = runEnd - runStart;
                WritingDirection writingDirection2 = shapingEngine.getWritingDirection();
                int[] iArr = {glyphId};
                float[] fArr = {0.0f, 0.0f};
                float f = size;
                float[] fArr2 = {f};
                int[] iArr2 = new int[i5];
                float[] fArr3 = new float[i5 + 1];
                if ((b & 1) == 0) {
                    fArr3[i5] = f;
                } else {
                    fArr3[0] = f;
                }
                IntrinsicRun intrinsicRun3 = new IntrinsicRun(runStart, runEnd, false, b, writingDirection2, typeface, typeSize, -fontMetricsInt2.ascent, fontMetricsInt2.descent, fontMetricsInt2.leading, iArr, fArr, fArr2, iArr2, FloatList.of(fArr3));
                list2 = list;
                fontMetricsInt = fontMetricsInt2;
                intrinsicRun = intrinsicRun3;
            }
            list2.add(intrinsicRun);
            fontMetricsInt2 = fontMetricsInt;
            zArr = null;
        }
    }
}
