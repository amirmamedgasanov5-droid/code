.class public final synthetic LX2/G0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/Boolean;

.field public final synthetic J:LY2/i;

.field public final synthetic K:LX2/U;

.field public final synthetic L:Landroid/content/Context;

.field public final synthetic M:LK4/a;

.field public final synthetic N:LL2/j;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Boolean;LY2/i;LX2/U;Landroid/content/Context;LK4/a;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/G0;->I:Ljava/lang/Boolean;

    iput-object p2, p0, LX2/G0;->J:LY2/i;

    iput-object p3, p0, LX2/G0;->K:LX2/U;

    iput-object p4, p0, LX2/G0;->L:Landroid/content/Context;

    iput-object p5, p0, LX2/G0;->M:LK4/a;

    iput-object p6, p0, LX2/G0;->N:LL2/j;

    iput-object p7, p0, LX2/G0;->O:Lv0/Y;

    iput-object p8, p0, LX2/G0;->P:Lv0/Y;

    iput-object p9, p0, LX2/G0;->Q:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/2addr p2, v2

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, LX2/J0;

    iget-object v5, p0, LX2/G0;->J:LY2/i;

    iget-object v11, p0, LX2/G0;->P:Lv0/Y;

    iget-object v12, p0, LX2/G0;->Q:Lv0/Y;

    iget-object v4, p0, LX2/G0;->I:Ljava/lang/Boolean;

    iget-object v6, p0, LX2/G0;->K:LX2/U;

    iget-object v7, p0, LX2/G0;->L:Landroid/content/Context;

    iget-object v8, p0, LX2/G0;->M:LK4/a;

    iget-object v9, p0, LX2/G0;->N:LL2/j;

    iget-object v10, p0, LX2/G0;->O:Lv0/Y;

    move-object v3, p2

    invoke-direct/range {v3 .. v12}, LX2/J0;-><init>(Ljava/lang/Boolean;LY2/i;LX2/U;Landroid/content/Context;LK4/a;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;)V

    const v0, -0x4e87c883

    invoke-static {v0, p2, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object p2

    const/16 v0, 0x30

    const/4 v1, 0x0

    invoke-static {v1, p2, p1, v0, v2}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
