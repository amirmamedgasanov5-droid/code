.class public final LV2/o1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Lc/i;

.field public final synthetic N:Lv0/Y;


# direct methods
.method public constructor <init>(Lc/i;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/o1;->M:Lc/i;

    iput-object p2, p0, LV2/o1;->N:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LV2/o1;

    iget-object v0, p0, LV2/o1;->M:Lc/i;

    iget-object v1, p0, LV2/o1;->N:Lv0/Y;

    invoke-direct {p2, v0, v1, p1}, LV2/o1;-><init>(Lc/i;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget p1, LV2/s1;->d:I

    iget-object p1, p0, LV2/o1;->N:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LV2/o1;->M:Lc/i;

    const-string v0, "android.permission.CAMERA"

    invoke-virtual {p1, v0}, Lc/i;->a(Ljava/lang/Object;)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/o1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/o1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/o1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
