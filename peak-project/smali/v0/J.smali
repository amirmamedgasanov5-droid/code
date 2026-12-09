.class public final Lv0/J;
.super LD0/l;
.source "SourceFile"


# direct methods
.method public constructor <init>(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    const-string p1, "rememberCoroutineScope left the composition"

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, LD0/l;-><init>(ILjava/lang/String;)V

    return-void

    :pswitch_0
    const-string p1, "The coroutine scope left the composition"

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, LD0/l;-><init>(ILjava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
