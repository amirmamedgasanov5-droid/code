.class public abstract LO3/X3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lv0/r;)LV/n;
    .locals 4

    sget v0, LQ/b0;->a:F

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {p0, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/c;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v1

    invoke-virtual {p0, v1}, Lv0/r;->c(F)Z

    move-result v1

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-nez v1, :cond_0

    if-ne v2, v3, :cond_1

    :cond_0
    new-instance v1, Lq3/i;

    invoke-direct {v1, v0}, Lq3/i;-><init>(LD1/c;)V

    new-instance v2, LR/w;

    invoke-direct {v2, v1}, LR/w;-><init>(LR/B;)V

    invoke-virtual {p0, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v2, LR/w;

    invoke-virtual {p0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_2

    if-ne v1, v3, :cond_3

    :cond_2
    new-instance v1, LV/n;

    invoke-direct {v1, v2}, LV/n;-><init>(LR/w;)V

    invoke-virtual {p0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v1, LV/n;

    return-object v1
.end method
