.class public abstract Ls4/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lr1/y;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lr1/y;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lr1/y;-><init>(I)V

    sput-object v0, Ls4/c;->a:Lr1/y;

    return-void
.end method

.method public static final a(Lv0/r;)Ls4/b;
    .locals 5

    sget-object v0, Lv0/n;->a:Lv0/U;

    sget v1, LO0/C;->b:I

    sget-object v1, Lh1/n0;->g:Lv0/U0;

    invoke-virtual {p0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/z;

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    new-instance v2, LO0/A;

    invoke-direct {v2, v1}, LO0/A;-><init>(LO0/z;)V

    invoke-virtual {p0, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v2, LO0/A;

    iget-object v1, v2, LO0/A;->J:LR0/c;

    sget-object v2, Ls4/c;->a:Lr1/y;

    invoke-virtual {p0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_1

    if-ne v4, v0, :cond_2

    :cond_1
    new-instance v4, Ls4/b;

    invoke-direct {v4, v1, v2}, Ls4/b;-><init>(LR0/c;LK4/c;)V

    invoke-virtual {p0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v4, Ls4/b;

    return-object v4
.end method
