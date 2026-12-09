.class public final synthetic LV2/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LV2/h0;

.field public final synthetic J:LK4/a;

.field public final synthetic K:LK4/a;

.field public final synthetic L:LK4/a;

.field public final synthetic M:LK4/a;

.field public final synthetic N:LK4/a;


# direct methods
.method public synthetic constructor <init>(LV2/h0;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/a0;->I:LV2/h0;

    iput-object p2, p0, LV2/a0;->J:LK4/a;

    iput-object p3, p0, LV2/a0;->K:LK4/a;

    iput-object p4, p0, LV2/a0;->L:LK4/a;

    iput-object p5, p0, LV2/a0;->M:LK4/a;

    iput-object p6, p0, LV2/a0;->N:LK4/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    and-int/lit8 p2, p1, 0x3

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p2, v0, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    and-int/2addr p1, v1

    invoke-virtual {v5, p1, p2}, Lv0/r;->R(IZ)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, LV2/a0;->I:LV2/h0;

    iget-object p2, p1, LV2/h0;->b:Lv0/g0;

    invoke-virtual {p2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    new-instance v2, LV2/S;

    const/4 p2, 0x4

    invoke-direct {v2, p1, p2}, LV2/S;-><init>(LV2/h0;I)V

    sget-object v3, LV2/L;->J:LV2/L;

    new-instance p1, LV2/b0;

    iget-object v10, p0, LV2/a0;->M:LK4/a;

    iget-object v11, p0, LV2/a0;->N:LK4/a;

    iget-object v7, p0, LV2/a0;->J:LK4/a;

    iget-object v8, p0, LV2/a0;->K:LK4/a;

    iget-object v9, p0, LV2/a0;->L:LK4/a;

    move-object v6, p1

    invoke-direct/range {v6 .. v11}, LV2/b0;-><init>(LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;)V

    const p2, 0x6fa8ae7d

    invoke-static {p2, p1, v5}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v4

    const/16 v6, 0x6c06

    const/4 v7, 0x0

    const-string v0, "More"

    invoke-static/range {v0 .. v7}, LV2/g0;->e(Ljava/lang/String;ZLK4/a;LV2/L;LD0/g;Lv0/r;II)V

    goto :goto_1

    :cond_1
    invoke-virtual {v5}, Lv0/r;->U()V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
