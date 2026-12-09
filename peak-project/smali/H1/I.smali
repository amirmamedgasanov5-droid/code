.class public final LH1/I;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Lkotlin/jvm/internal/t;

.field public final synthetic J:LH1/J;

.field public final synthetic K:LD1/k;

.field public final synthetic L:J

.field public final synthetic M:J


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/t;LH1/J;LD1/k;JJ)V
    .locals 0

    iput-object p1, p0, LH1/I;->I:Lkotlin/jvm/internal/t;

    iput-object p2, p0, LH1/I;->J:LH1/J;

    iput-object p3, p0, LH1/I;->K:LD1/k;

    iput-wide p4, p0, LH1/I;->L:J

    iput-wide p6, p0, LH1/I;->M:J

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 8

    iget-object v0, p0, LH1/I;->J:LH1/J;

    invoke-virtual {v0}, LH1/J;->getPositionProvider()LH1/M;

    move-result-object v1

    invoke-virtual {v0}, LH1/J;->getParentLayoutDirection()LD1/m;

    move-result-object v5

    iget-object v2, p0, LH1/I;->K:LD1/k;

    iget-wide v3, p0, LH1/I;->L:J

    iget-wide v6, p0, LH1/I;->M:J

    invoke-interface/range {v1 .. v7}, LH1/M;->f(LD1/k;JLD1/m;J)J

    move-result-wide v0

    iget-object v2, p0, LH1/I;->I:Lkotlin/jvm/internal/t;

    iput-wide v0, v2, Lkotlin/jvm/internal/t;->I:J

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
