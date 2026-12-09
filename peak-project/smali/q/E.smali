.class public final Lq/E;
.super Lz/i;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:LI1/i;


# direct methods
.method public synthetic constructor <init>(ILI1/i;)V
    .locals 0

    iput p1, p0, Lq/E;->a:I

    iput-object p2, p0, Lq/E;->b:LI1/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget v0, p0, Lq/E;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq/E;->b:LI1/i;

    if-eqz v0, :cond_0

    new-instance v1, LF0/i;

    const-string v2, "Camera is closed"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :cond_0
    return-void

    :pswitch_0
    new-instance v0, Lx/z;

    const-string v1, "Capture request is cancelled because camera is closed"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lq/E;->b:LI1/i;

    invoke-virtual {v1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Lz/m;)V
    .locals 1

    iget p1, p0, Lq/E;->a:I

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, Lq/E;->b:LI1/i;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LI1/i;->a(Ljava/lang/Object;)Z

    :cond_0
    return-void

    :pswitch_0
    iget-object p1, p0, Lq/E;->b:LI1/i;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LI1/i;->a(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c(LN3/v;)V
    .locals 2

    iget p1, p0, Lq/E;->a:I

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, Lq/E;->b:LI1/i;

    if-eqz p1, :cond_0

    new-instance v0, LF0/i;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {p1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :cond_0
    return-void

    :pswitch_0
    const-string p1, "Capture request failed with reason "

    const-string v0, "ERROR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lx/z;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p1, p0, Lq/E;->b:LI1/i;

    invoke-virtual {p1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
