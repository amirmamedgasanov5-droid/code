.class public final LX4/j;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public M:I

.field public final synthetic N:LX4/k;

.field public O:Ljava/lang/Object;

.field public P:LX4/f;


# direct methods
.method public constructor <init>(LX4/k;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/j;->N:LX4/k;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/j;->L:Ljava/lang/Object;

    iget p1, p0, LX4/j;->M:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/j;->M:I

    iget-object p1, p0, LX4/j;->N:LX4/k;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, LX4/k;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
