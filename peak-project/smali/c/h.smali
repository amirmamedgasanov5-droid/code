.class public abstract Lc/h;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Lc/b;->L:Lc/b;

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Lc/h;->a:Lv0/B;

    return-void
.end method

.method public static a(Lv0/r;)Lb/F;
    .locals 6

    const v0, -0x7b43639d

    invoke-virtual {p0, v0}, Lv0/r;->a0(I)V

    sget-object v0, Lc/h;->a:Lv0/B;

    invoke-virtual {p0, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lb/F;

    const v1, 0x64249efd

    invoke-virtual {p0, v1}, Lv0/r;->a0(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {p0, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const-string v3, "<this>"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lb/H;->J:Lb/H;

    invoke-static {v3, v0}, LR4/i;->c(LK4/c;Ljava/lang/Object;)LR4/g;

    move-result-object v0

    sget-object v3, Lb/H;->K:Lb/H;

    new-instance v4, LR4/f;

    const/4 v5, 0x3

    invoke-direct {v4, v0, v5, v3}, LR4/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v0, LR/F0;

    const/16 v3, 0xb

    invoke-direct {v0, v3}, LR/F0;-><init>(I)V

    new-instance v3, LR4/e;

    invoke-direct {v3, v4, v1, v0}, LR4/e;-><init>(LR4/g;ZLK4/c;)V

    new-instance v0, LR4/d;

    invoke-direct {v0, v3}, LR4/d;-><init>(LR4/e;)V

    invoke-virtual {v0}, LR4/d;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    move-object v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, LR4/d;->next()Ljava/lang/Object;

    move-result-object v0

    :goto_0
    check-cast v0, Lb/F;

    :cond_1
    invoke-virtual {p0, v1}, Lv0/r;->p(Z)V

    if-nez v0, :cond_4

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p0, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    :goto_1
    instance-of v3, v0, Landroid/content/ContextWrapper;

    if-eqz v3, :cond_3

    instance-of v3, v0, Lb/F;

    if-eqz v3, :cond_2

    move-object v2, v0

    goto :goto_2

    :cond_2
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_1

    :cond_3
    :goto_2
    move-object v0, v2

    check-cast v0, Lb/F;

    :cond_4
    invoke-virtual {p0, v1}, Lv0/r;->p(Z)V

    return-object v0
.end method
