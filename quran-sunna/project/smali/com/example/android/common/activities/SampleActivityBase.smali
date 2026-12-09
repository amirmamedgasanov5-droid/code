.class public Lcom/example/android/common/activities/SampleActivityBase;
.super Landroidx/fragment/app/FragmentActivity;
.source "SampleActivityBase.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "SampleActivityBase"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public initializeLogging()V
    .locals 2

    .line 48
    new-instance v0, Lcom/example/android/common/logger/LogWrapper;

    invoke-direct {v0}, Lcom/example/android/common/logger/LogWrapper;-><init>()V

    .line 49
    invoke-static {v0}, Lcom/example/android/common/logger/Log;->setLogNode(Lcom/example/android/common/logger/LogNode;)V

    const-string v0, "SampleActivityBase"

    const-string v1, "Ready"

    .line 51
    invoke-static {v0, v1}, Lcom/example/android/common/logger/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 35
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 40
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onStart()V

    .line 41
    invoke-virtual {p0}, Lcom/example/android/common/activities/SampleActivityBase;->initializeLogging()V

    return-void
.end method
