.class public final LV/z1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final f:LR/n;


# instance fields
.field public final a:LR/G0;

.field public b:J

.field public c:LR/n;

.field public d:Z

.field public e:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LR/n;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LR/n;-><init>(F)V

    sput-object v0, LV/z1;->f:LR/n;

    return-void
.end method

.method public constructor <init>(LR/i0;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, LR/d;->j:LR/E0;

    invoke-virtual {p1, v0}, LR/i0;->a(LR/E0;)LR/G0;

    move-result-object p1

    iput-object p1, p0, LV/z1;->a:LR/G0;

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, LV/z1;->b:J

    sget-object p1, LV/z1;->f:LR/n;

    iput-object p1, p0, LV/z1;->c:LR/n;

    return-void
.end method


# virtual methods
.method public final a(LE0/f;LL2/o;LD4/c;)Ljava/lang/Object;
    .locals 12

    instance-of v0, p3, LV/y1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LV/y1;

    iget v1, v0, LV/y1;->Q:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/y1;->Q:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/y1;

    invoke-direct {v0, p0, p3}, LV/y1;-><init>(LV/z1;LD4/c;)V

    :goto_0
    iget-object p3, v0, LV/y1;->O:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/y1;->Q:I

    sget-object v3, LV/z1;->f:LR/n;

    const-wide/high16 v4, -0x8000000000000000L

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v9, :cond_2

    if-ne v2, v7, :cond_1

    iget-object p1, v0, LV/y1;->L:Lx4/c;

    check-cast p1, LK4/a;

    :try_start_0
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_5

    :catchall_0
    move-exception p1

    goto/16 :goto_7

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget p1, v0, LV/y1;->N:F

    iget-object p2, v0, LV/y1;->M:LK4/a;

    iget-object v2, v0, LV/y1;->L:Lx4/c;

    check-cast v2, LK4/c;

    :try_start_1
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object p3, p2

    move-object p2, v2

    goto :goto_3

    :cond_3
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-boolean p3, p0, LV/z1;->d:Z

    if-eqz p3, :cond_4

    const-string p3, "animateToZero called while previous animation is running"

    invoke-static {p3}, LX/a;->c(Ljava/lang/String;)V

    :cond_4
    iget-object p3, v0, LD4/c;->J:LB4/i;

    invoke-static {p3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    sget-object v2, LH0/c;->X:LH0/c;

    invoke-interface {p3, v2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p3

    check-cast p3, LH0/s;

    if-eqz p3, :cond_5

    invoke-interface {p3}, LH0/s;->n()F

    move-result p3

    goto :goto_1

    :cond_5
    const/high16 p3, 0x3f800000    # 1.0f

    :goto_1
    iput-boolean v9, p0, LV/z1;->d:Z

    move-object v11, p2

    move-object p2, p1

    move p1, p3

    move-object p3, v11

    :cond_6
    :try_start_2
    iget v2, p0, LV/z1;->e:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v10, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v10

    if-gez v2, :cond_7

    :goto_2
    move-object p1, p3

    goto :goto_4

    :cond_7
    new-instance v2, LP2/P;

    invoke-direct {v2, p0, p1, p2}, LP2/P;-><init>(LV/z1;FLK4/c;)V

    iput-object p2, v0, LV/y1;->L:Lx4/c;

    iput-object p3, v0, LV/y1;->M:LK4/a;

    iput p1, v0, LV/y1;->N:F

    iput v9, v0, LV/y1;->Q:I

    iget-object v10, v0, LD4/c;->J:LB4/i;

    invoke-static {v10}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v10}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v10

    invoke-interface {v10, v2, v0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_8

    return-object v1

    :cond_8
    :goto_3
    invoke-interface {p3}, LK4/a;->invoke()Ljava/lang/Object;

    cmpg-float v2, p1, v6

    if-nez v2, :cond_6

    goto :goto_2

    :goto_4
    iget p3, p0, LV/z1;->e:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p3, p3, v6

    if-nez p3, :cond_9

    goto :goto_6

    :cond_9
    new-instance p3, LL2/n;

    const/16 v2, 0x12

    invoke-direct {p3, p0, v2, p2}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object p1, v0, LV/y1;->L:Lx4/c;

    const/4 p2, 0x0

    iput-object p2, v0, LV/y1;->M:LK4/a;

    iput v7, v0, LV/y1;->Q:I

    iget-object p2, v0, LD4/c;->J:LB4/i;

    invoke-static {p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {p2}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object p2

    invoke-interface {p2, p3, v0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_a

    return-object v1

    :cond_a
    :goto_5
    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_6
    iput-wide v4, p0, LV/z1;->b:J

    iput-object v3, p0, LV/z1;->c:LR/n;

    iput-boolean v8, p0, LV/z1;->d:Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_7
    iput-wide v4, p0, LV/z1;->b:J

    iput-object v3, p0, LV/z1;->c:LR/n;

    iput-boolean v8, p0, LV/z1;->d:Z

    throw p1
.end method
