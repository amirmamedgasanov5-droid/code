.class public final synthetic Lb0/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lb0/V;


# direct methods
.method public synthetic constructor <init>(Lb0/V;I)V
    .locals 0

    iput p2, p0, Lb0/T;->I:I

    iput-object p1, p0, Lb0/T;->J:Lb0/V;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lb0/T;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lb0/T;->J:Lb0/V;

    iget-object v1, v0, Lb0/V;->X:La0/d;

    iget-object v1, v1, La0/d;->a:La0/s;

    invoke-virtual {v1}, La0/s;->g()La0/n;

    move-result-object v2

    iget-object v2, v2, La0/n;->p:LV/v0;

    sget-object v3, LV/v0;->I:LV/v0;

    if-ne v2, v3, :cond_0

    invoke-virtual {v1}, La0/s;->g()La0/n;

    move-result-object v1

    invoke-virtual {v1}, La0/n;->g()J

    move-result-wide v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    :goto_0
    long-to-int v1, v1

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, La0/s;->g()La0/n;

    move-result-object v1

    invoke-virtual {v1}, La0/n;->g()J

    move-result-wide v1

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    goto :goto_0

    :goto_1
    iget-object v0, v0, Lb0/V;->X:La0/d;

    iget-object v0, v0, La0/d;->a:La0/s;

    invoke-virtual {v0}, La0/s;->g()La0/n;

    move-result-object v2

    iget v2, v2, La0/n;->l:I

    neg-int v2, v2

    invoke-virtual {v0}, La0/s;->g()La0/n;

    move-result-object v0

    iget v0, v0, La0/n;->q:I

    add-int/2addr v2, v0

    sub-int/2addr v1, v2

    int-to-float v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lb0/T;->J:Lb0/V;

    iget-object v0, v0, Lb0/V;->X:La0/d;

    iget-object v0, v0, La0/d;->a:La0/s;

    iget-object v1, v0, La0/s;->e:LR0/a;

    iget-object v1, v1, LR0/a;->b:Ljava/lang/Object;

    check-cast v1, Lv0/d0;

    invoke-virtual {v1}, Lv0/d0;->h()I

    move-result v1

    iget-object v2, v0, La0/s;->e:LR0/a;

    iget-object v2, v2, LR0/a;->c:Ljava/lang/Object;

    check-cast v2, Lv0/d0;

    invoke-virtual {v2}, Lv0/d0;->h()I

    move-result v2

    invoke-virtual {v0}, La0/s;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    mul-int/lit16 v1, v1, 0x1f4

    add-int/2addr v1, v2

    int-to-float v0, v1

    const/16 v1, 0x64

    int-to-float v1, v1

    add-float/2addr v0, v1

    goto :goto_2

    :cond_1
    mul-int/lit16 v1, v1, 0x1f4

    add-int/2addr v1, v2

    int-to-float v0, v1

    :goto_2
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_1
    iget-object v0, p0, Lb0/T;->J:Lb0/V;

    iget-object v0, v0, Lb0/V;->X:La0/d;

    iget-object v0, v0, La0/d;->a:La0/s;

    iget-object v1, v0, La0/s;->e:LR0/a;

    iget-object v1, v1, LR0/a;->b:Ljava/lang/Object;

    check-cast v1, Lv0/d0;

    invoke-virtual {v1}, Lv0/d0;->h()I

    move-result v1

    iget-object v0, v0, La0/s;->e:LR0/a;

    iget-object v0, v0, LR0/a;->c:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    mul-int/lit16 v1, v1, 0x1f4

    add-int/2addr v1, v0

    int-to-float v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
