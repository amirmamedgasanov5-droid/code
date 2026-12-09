.class public final Lf0/s0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final g:Lo0/p;


# instance fields
.field public final a:Lv0/c0;

.field public final b:Lv0/c0;

.field public final c:Lv0/d0;

.field public d:LN0/c;

.field public e:J

.field public final f:Lv0/g0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LB4/b;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    new-instance v1, Lf0/i0;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lf0/i0;-><init>(I)V

    new-instance v2, LE0/a;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0}, LE0/a;-><init>(ILjava/lang/Object;)V

    const/4 v0, 0x1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    new-instance v0, Lo0/p;

    const/4 v3, 0x3

    invoke-direct {v0, v2, v3, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v0, Lf0/s0;->g:Lo0/p;

    return-void
.end method

.method public constructor <init>(LV/v0;F)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv0/c0;

    invoke-direct {v0, p2}, Lv0/c0;-><init>(F)V

    iput-object v0, p0, Lf0/s0;->a:Lv0/c0;

    new-instance p2, Lv0/c0;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lv0/c0;-><init>(F)V

    iput-object p2, p0, Lf0/s0;->b:Lv0/c0;

    new-instance p2, Lv0/d0;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lv0/d0;-><init>(I)V

    iput-object p2, p0, Lf0/s0;->c:Lv0/d0;

    sget-object p2, LN0/c;->e:LN0/c;

    iput-object p2, p0, Lf0/s0;->d:LN0/c;

    sget-wide v0, Lr1/M;->b:J

    iput-wide v0, p0, Lf0/s0;->e:J

    sget-object p2, Lv0/U;->N:Lv0/U;

    new-instance v0, Lv0/g0;

    invoke-direct {v0, p1, p2}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object v0, p0, Lf0/s0;->f:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a(LV/v0;LN0/c;II)V
    .locals 8

    sub-int/2addr p4, p3

    int-to-float p4, p4

    iget-object v0, p0, Lf0/s0;->b:Lv0/c0;

    invoke-virtual {v0, p4}, Lv0/c0;->i(F)V

    iget-object v0, p0, Lf0/s0;->d:LN0/c;

    iget v1, v0, LN0/c;->a:F

    iget v2, p2, LN0/c;->a:F

    cmpg-float v1, v2, v1

    iget-object v3, p0, Lf0/s0;->a:Lv0/c0;

    const/4 v4, 0x0

    iget v5, p2, LN0/c;->b:F

    if-nez v1, :cond_0

    iget v0, v0, LN0/c;->b:F

    cmpg-float v0, v5, v0

    if-nez v0, :cond_0

    goto :goto_4

    :cond_0
    sget-object v0, LV/v0;->I:LV/v0;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    move v2, v5

    :cond_2
    if-eqz p1, :cond_3

    iget p1, p2, LN0/c;->d:F

    goto :goto_1

    :cond_3
    iget p1, p2, LN0/c;->c:F

    :goto_1
    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v0

    int-to-float v1, p3

    add-float v5, v0, v1

    cmpl-float v6, p1, v5

    if-lez v6, :cond_4

    :goto_2
    sub-float/2addr p1, v5

    goto :goto_3

    :cond_4
    cmpg-float v6, v2, v0

    if-gez v6, :cond_5

    sub-float v7, p1, v2

    cmpl-float v7, v7, v1

    if-lez v7, :cond_5

    goto :goto_2

    :cond_5
    if-gez v6, :cond_6

    sub-float/2addr p1, v2

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_6

    sub-float p1, v2, v0

    goto :goto_3

    :cond_6
    move p1, v4

    :goto_3
    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v0

    add-float/2addr v0, p1

    invoke-virtual {v3, v0}, Lv0/c0;->i(F)V

    iput-object p2, p0, Lf0/s0;->d:LN0/c;

    :goto_4
    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result p1

    invoke-static {p1, v4, p4}, LO3/y3;->d(FFF)F

    move-result p1

    invoke-virtual {v3, p1}, Lv0/c0;->i(F)V

    iget-object p1, p0, Lf0/s0;->c:Lv0/d0;

    invoke-virtual {p1, p3}, Lv0/d0;->i(I)V

    return-void
.end method
