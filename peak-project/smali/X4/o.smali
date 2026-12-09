.class public final LX4/o;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LM2/f0;

.field public M:Ljava/lang/Object;

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LM2/f0;

.field public P:I


# direct methods
.method public constructor <init>(LM2/f0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/o;->O:LM2/f0;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/o;->N:Ljava/lang/Object;

    iget p1, p0, LX4/o;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/o;->P:I

    iget-object p1, p0, LX4/o;->O:LM2/f0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, LM2/f0;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
