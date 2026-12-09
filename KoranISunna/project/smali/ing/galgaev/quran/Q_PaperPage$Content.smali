.class public Ling/galgaev/quran/Q_PaperPage$Content;
.super Landroidx/viewpager/widget/ViewPager;
.source "Q_PaperPage.java"

# interfaces
.implements Landroid/view/View$OnSystemUiVisibilityChangeListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_PaperPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Content"
.end annotation


# instance fields
.field mFrameLayout:Landroid/widget/FrameLayout;

.field mLastSystemUiVis:I

.field mNavHider:Ljava/lang/Runnable;

.field mText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 99
    invoke-direct {p0, p1, p2}, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 91
    new-instance p2, Ling/galgaev/quran/Q_PaperPage$Content$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/Q_PaperPage$Content$1;-><init>(Ling/galgaev/quran/Q_PaperPage$Content;)V

    iput-object p2, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mNavHider:Ljava/lang/Runnable;

    .line 102
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mText:Landroid/widget/TextView;

    .line 103
    iget-object p2, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mText:Landroid/widget/TextView;

    const/4 v0, 0x1

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p2, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 104
    iget-object p2, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mText:Landroid/widget/TextView;

    const v1, 0x7f10005c

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mText:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 106
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mText:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 108
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mText:Landroid/widget/TextView;

    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, v0, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/Q_PaperPage$Content;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    invoke-virtual {p0, p0}, Ling/galgaev/quran/Q_PaperPage$Content;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    return-void
.end method

.method private setUiVisibilityKitKat(Z)I
    .locals 0

    if-nez p1, :cond_0

    const/16 p1, 0xf07

    goto :goto_0

    :cond_0
    const/16 p1, 0x700

    :goto_0
    return p1
.end method

.method private setUiVisibilityOld(Z)I
    .locals 0

    if-nez p1, :cond_0

    const/16 p1, 0x505

    goto :goto_0

    :cond_0
    const/16 p1, 0x500

    :goto_0
    return p1
.end method


# virtual methods
.method public init(Landroid/widget/FrameLayout;)V
    .locals 0

    .line 116
    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mFrameLayout:Landroid/widget/FrameLayout;

    const/4 p1, 0x1

    .line 117
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_PaperPage$Content;->setNavVisibility(Z)V

    return-void
.end method

.method public myClick()V
    .locals 6

    .line 160
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage$Content;->getSystemUiVisibility()I

    move-result v0

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 161
    :goto_0
    invoke-virtual {p0, v4}, Ling/galgaev/quran/Q_PaperPage$Content;->setNavVisibility(Z)V

    .line 163
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onClick getSystemUiVisibility() = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "myLogs"

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "(onClick curVis & SYSTEM_UI_FLAG_LOW_PROFILE) != 0 "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 154
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage$Content;->myClick()V

    return-void
.end method

.method public onSystemUiVisibilityChange(I)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "onSystemUiVisibilityChange "

    .line 123
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    iget v0, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mLastSystemUiVis:I

    xor-int/2addr v0, p1

    .line 128
    iput p1, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mLastSystemUiVis:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    and-int/2addr p1, v1

    if-nez p1, :cond_0

    .line 130
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_PaperPage$Content;->setNavVisibility(Z)V

    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 3

    .line 136
    invoke-super {p0, p1}, Landroidx/viewpager/widget/ViewPager;->onWindowVisibilityChanged(I)V

    const/4 p1, 0x1

    .line 139
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_PaperPage$Content;->setNavVisibility(Z)V

    .line 140
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage$Content;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mNavHider:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-string p1, "myLogs"

    const-string v0, "onWindowVisibilityChanged "

    .line 141
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method setNavVisibility(Z)V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "setNavVisibility "

    .line 169
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 174
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_PaperPage$Content;->setUiVisibilityKitKat(Z)I

    move-result v0

    goto :goto_0

    .line 176
    :cond_0
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_PaperPage$Content;->setUiVisibilityOld(Z)I

    move-result v0

    .line 180
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage$Content;->getSystemUiVisibility()I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-nez v1, :cond_2

    if-eqz p1, :cond_3

    .line 184
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage$Content;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 186
    iget-object v3, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mNavHider:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 191
    :cond_3
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage$Content;->setSystemUiVisibility(I)V

    .line 192
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage$Content;->mFrameLayout:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x4

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method
