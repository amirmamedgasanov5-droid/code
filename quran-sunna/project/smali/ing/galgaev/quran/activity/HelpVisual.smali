.class public Ling/galgaev/quran/activity/HelpVisual;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "HelpVisual.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 14
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c006d

    .line 16
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/HelpVisual;->setContentView(I)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 23
    invoke-virtual {p0}, Ling/galgaev/quran/activity/HelpVisual;->finish()V

    .line 24
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
