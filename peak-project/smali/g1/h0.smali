.class public final Lg1/h0;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Lg1/j0;

.field public final synthetic J:LH0/p;

.field public final synthetic K:Lg1/d;

.field public final synthetic L:J

.field public final synthetic M:Lg1/s;

.field public final synthetic N:I

.field public final synthetic O:Z

.field public final synthetic P:F

.field public final synthetic Q:Z


# direct methods
.method public constructor <init>(Lg1/j0;LH0/p;Lg1/d;JLg1/s;IZFZ)V
    .locals 0

    iput-object p1, p0, Lg1/h0;->I:Lg1/j0;

    iput-object p2, p0, Lg1/h0;->J:LH0/p;

    iput-object p3, p0, Lg1/h0;->K:Lg1/d;

    iput-wide p4, p0, Lg1/h0;->L:J

    iput-object p6, p0, Lg1/h0;->M:Lg1/s;

    iput p7, p0, Lg1/h0;->N:I

    iput-boolean p8, p0, Lg1/h0;->O:Z

    iput p9, p0, Lg1/h0;->P:F

    iput-boolean p10, p0, Lg1/h0;->Q:Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, Lg1/h0;->K:Lg1/d;

    invoke-virtual {v0}, Lg1/d;->b()I

    move-result v0

    iget-object v1, p0, Lg1/h0;->J:LH0/p;

    invoke-static {v1, v0}, Lg1/f;->e(Lg1/m;I)LH0/p;

    move-result-object v3

    iget v8, p0, Lg1/h0;->N:I

    iget-boolean v9, p0, Lg1/h0;->O:Z

    iget-object v2, p0, Lg1/h0;->I:Lg1/j0;

    iget-object v4, p0, Lg1/h0;->K:Lg1/d;

    iget-wide v5, p0, Lg1/h0;->L:J

    iget-object v7, p0, Lg1/h0;->M:Lg1/s;

    iget v10, p0, Lg1/h0;->P:F

    iget-boolean v11, p0, Lg1/h0;->Q:Z

    invoke-virtual/range {v2 .. v11}, Lg1/j0;->G1(LH0/p;Lg1/d;JLg1/s;IZFZ)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
