.class public abstract LT/u0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LR/F0;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, LR/F0;-><init>(I)V

    new-instance v1, Lv0/B;

    invoke-direct {v1, v0}, Lv0/B;-><init>(LK4/c;)V

    sput-object v1, LT/u0;->a:Lv0/B;

    return-void
.end method

.method public static final a(Lv0/r;)LT/r;
    .locals 10

    const v0, 0x10dd5ab0

    invoke-virtual {p0, v0}, Lv0/r;->Z(I)V

    sget-object v0, LT/u0;->a:Lv0/B;

    invoke-virtual {p0, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LT/s;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Lv0/r;->p(Z)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v3, v2, :cond_2

    :cond_1
    new-instance v3, LT/r;

    iget-object v5, v0, LT/s;->a:Landroid/content/Context;

    iget-object v9, v0, LT/s;->d:LY/b0;

    iget-object v6, v0, LT/s;->b:LD1/c;

    iget-wide v7, v0, LT/s;->c:J

    move-object v4, v3

    invoke-direct/range {v4 .. v9}, LT/r;-><init>(Landroid/content/Context;LD1/c;JLY/b0;)V

    invoke-virtual {p0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v3, LT/r;

    invoke-virtual {p0, v1}, Lv0/r;->p(Z)V

    return-object v3
.end method
