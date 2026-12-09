.class public final LX4/m;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LW/n;

.field public N:I


# direct methods
.method public constructor <init>(LW/n;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/m;->M:LW/n;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/m;->L:Ljava/lang/Object;

    iget p1, p0, LX4/m;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/m;->N:I

    iget-object p1, p0, LX4/m;->M:LW/n;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, LW/n;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
