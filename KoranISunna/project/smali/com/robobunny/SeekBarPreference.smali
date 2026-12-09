.class public Lcom/robobunny/SeekBarPreference;
.super Landroid/preference/Preference;
.source "SeekBarPreference.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# static fields
.field private static final ANDROIDNS:Ljava/lang/String; = "http://schemas.android.com/apk/res/android"

.field private static final APPLICATIONNS:Ljava/lang/String; = "http://robobunny.com"

.field private static final DEFAULT_VALUE:I = 0x32


# instance fields
.field private final TAG:Ljava/lang/String;

.field private mCurrentValue:I

.field private mInterval:I

.field private mMaxValue:I

.field private mMinValue:I

.field private mSeekBar:Landroid/widget/SeekBar;

.field private mStatusText:Landroid/widget/TextView;

.field private mUnitsLeft:Ljava/lang/String;

.field private mUnitsRight:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/robobunny/SeekBarPreference;->TAG:Ljava/lang/String;

    const/16 v0, 0x64

    .line 26
    iput v0, p0, Lcom/robobunny/SeekBarPreference;->mMaxValue:I

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/robobunny/SeekBarPreference;->mMinValue:I

    const/4 v0, 0x1

    .line 28
    iput v0, p0, Lcom/robobunny/SeekBarPreference;->mInterval:I

    const-string v0, ""

    .line 30
    iput-object v0, p0, Lcom/robobunny/SeekBarPreference;->mUnitsLeft:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/robobunny/SeekBarPreference;->mUnitsRight:Ljava/lang/String;

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/robobunny/SeekBarPreference;->initPreference(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/robobunny/SeekBarPreference;->TAG:Ljava/lang/String;

    const/16 p3, 0x64

    .line 26
    iput p3, p0, Lcom/robobunny/SeekBarPreference;->mMaxValue:I

    const/4 p3, 0x0

    .line 27
    iput p3, p0, Lcom/robobunny/SeekBarPreference;->mMinValue:I

    const/4 p3, 0x1

    .line 28
    iput p3, p0, Lcom/robobunny/SeekBarPreference;->mInterval:I

    const-string p3, ""

    .line 30
    iput-object p3, p0, Lcom/robobunny/SeekBarPreference;->mUnitsLeft:Ljava/lang/String;

    .line 31
    iput-object p3, p0, Lcom/robobunny/SeekBarPreference;->mUnitsRight:Ljava/lang/String;

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/robobunny/SeekBarPreference;->initPreference(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getAttributeStringValue(Landroid/util/AttributeSet;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 75
    invoke-interface {p1, p2, p3}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    move-object p1, p4

    :cond_0
    return-object p1
.end method

.method private initPreference(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 47
    invoke-direct {p0, p2}, Lcom/robobunny/SeekBarPreference;->setValuesFromXml(Landroid/util/AttributeSet;)V

    .line 48
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v0, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    .line 49
    iget-object p1, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    iget p2, p0, Lcom/robobunny/SeekBarPreference;->mMaxValue:I

    iget v0, p0, Lcom/robobunny/SeekBarPreference;->mMinValue:I

    sub-int/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 50
    iget-object p1, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const p1, 0x7f0c00ec

    .line 52
    invoke-virtual {p0, p1}, Lcom/robobunny/SeekBarPreference;->setWidgetLayoutResource(I)V

    return-void
.end method

.method private setValuesFromXml(Landroid/util/AttributeSet;)V
    .locals 3

    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v1, "max"

    const/16 v2, 0x64

    .line 56
    invoke-interface {p1, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/robobunny/SeekBarPreference;->mMaxValue:I

    const-string v0, "http://robobunny.com"

    const-string v1, "min"

    const/4 v2, 0x0

    .line 57
    invoke-interface {p1, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/robobunny/SeekBarPreference;->mMinValue:I

    const-string v1, ""

    const-string v2, "unitsLeft"

    .line 59
    invoke-direct {p0, p1, v0, v2, v1}, Lcom/robobunny/SeekBarPreference;->getAttributeStringValue(Landroid/util/AttributeSet;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/robobunny/SeekBarPreference;->mUnitsLeft:Ljava/lang/String;

    const-string v2, "units"

    .line 60
    invoke-direct {p0, p1, v0, v2, v1}, Lcom/robobunny/SeekBarPreference;->getAttributeStringValue(Landroid/util/AttributeSet;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "unitsRight"

    .line 61
    invoke-direct {p0, p1, v0, v2, v1}, Lcom/robobunny/SeekBarPreference;->getAttributeStringValue(Landroid/util/AttributeSet;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/robobunny/SeekBarPreference;->mUnitsRight:Ljava/lang/String;

    :try_start_0
    const-string v1, "interval"

    .line 64
    invoke-interface {p1, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 66
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/robobunny/SeekBarPreference;->mInterval:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 69
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->TAG:Ljava/lang/String;

    const-string v1, "Invalid interval value"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public onBindView(Landroid/view/View;)V
    .locals 4

    .line 96
    invoke-super {p0, p1}, Landroid/preference/Preference;->onBindView(Landroid/view/View;)V

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const v1, 0x7f0902b0

    .line 101
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    .line 106
    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 109
    :cond_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 110
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-virtual {v1, v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 115
    iget-object v1, p0, Lcom/robobunny/SeekBarPreference;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error binding view: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 119
    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 121
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 124
    :cond_2
    invoke-virtual {p0, p1}, Lcom/robobunny/SeekBarPreference;->updateView(Landroid/view/View;)V

    return-void
.end method

.method protected onCreateView(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 84
    invoke-super {p0, p1}, Landroid/preference/Preference;->onCreateView(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 88
    move-object v0, p1

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 89
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object p1
.end method

.method public onDependencyChanged(Landroid/preference/Preference;Z)V
    .locals 0

    .line 227
    invoke-super {p0, p1, p2}, Landroid/preference/Preference;->onDependencyChanged(Landroid/preference/Preference;Z)V

    .line 230
    iget-object p1, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    if-eqz p1, :cond_0

    xor-int/lit8 p2, p2, 0x1

    .line 232
    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method protected onGetDefaultValue(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .locals 1

    const/16 v0, 0x32

    .line 190
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    .line 191
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 156
    iget p3, p0, Lcom/robobunny/SeekBarPreference;->mMinValue:I

    add-int/2addr p2, p3

    .line 158
    iget v0, p0, Lcom/robobunny/SeekBarPreference;->mMaxValue:I

    if-le p2, v0, :cond_0

    move p3, v0

    goto :goto_0

    :cond_0
    if-ge p2, p3, :cond_1

    goto :goto_0

    .line 162
    :cond_1
    iget p3, p0, Lcom/robobunny/SeekBarPreference;->mInterval:I

    const/4 v0, 0x1

    if-eq p3, v0, :cond_2

    rem-int v0, p2, p3

    if-eqz v0, :cond_2

    int-to-float p2, p2

    int-to-float p3, p3

    div-float/2addr p2, p3

    .line 163
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iget p3, p0, Lcom/robobunny/SeekBarPreference;->mInterval:I

    mul-int p3, p3, p2

    goto :goto_0

    :cond_2
    move p3, p2

    .line 166
    :goto_0
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/robobunny/SeekBarPreference;->callChangeListener(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 167
    iget p2, p0, Lcom/robobunny/SeekBarPreference;->mCurrentValue:I

    iget p3, p0, Lcom/robobunny/SeekBarPreference;->mMinValue:I

    sub-int/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void

    .line 172
    :cond_3
    iput p3, p0, Lcom/robobunny/SeekBarPreference;->mCurrentValue:I

    .line 173
    iget-object p1, p0, Lcom/robobunny/SeekBarPreference;->mStatusText:Landroid/widget/TextView;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 174
    invoke-virtual {p0, p3}, Lcom/robobunny/SeekBarPreference;->persistInt(I)Z

    return-void
.end method

.method protected onSetInitialValue(ZLjava/lang/Object;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 199
    iget p1, p0, Lcom/robobunny/SeekBarPreference;->mCurrentValue:I

    invoke-virtual {p0, p1}, Lcom/robobunny/SeekBarPreference;->getPersistedInt(I)I

    move-result p1

    iput p1, p0, Lcom/robobunny/SeekBarPreference;->mCurrentValue:I

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    .line 204
    :try_start_0
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 207
    :catch_0
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid default value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    :goto_0
    invoke-virtual {p0, p1}, Lcom/robobunny/SeekBarPreference;->persistInt(I)Z

    .line 211
    iput p1, p0, Lcom/robobunny/SeekBarPreference;->mCurrentValue:I

    :goto_1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/robobunny/SeekBarPreference;->notifyChanged()V

    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    .line 221
    invoke-super {p0, p1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 222
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    return-void
.end method

.method protected updateView(Landroid/view/View;)V
    .locals 3

    const v0, 0x7f0902b4

    .line 134
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/robobunny/SeekBarPreference;->mStatusText:Landroid/widget/TextView;

    .line 136
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->mStatusText:Landroid/widget/TextView;

    iget v1, p0, Lcom/robobunny/SeekBarPreference;->mCurrentValue:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->mStatusText:Landroid/widget/TextView;

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinimumWidth(I)V

    .line 139
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->mSeekBar:Landroid/widget/SeekBar;

    iget v1, p0, Lcom/robobunny/SeekBarPreference;->mCurrentValue:I

    iget v2, p0, Lcom/robobunny/SeekBarPreference;->mMinValue:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    const v0, 0x7f0902b3

    .line 141
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 142
    iget-object v1, p0, Lcom/robobunny/SeekBarPreference;->mUnitsRight:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0902b2

    .line 144
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 145
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->mUnitsLeft:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 149
    iget-object v0, p0, Lcom/robobunny/SeekBarPreference;->TAG:Ljava/lang/String;

    const-string v1, "Error updating seek bar preference"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
