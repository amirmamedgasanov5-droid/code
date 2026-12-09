.class public final LX4/a;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LY4/s;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LX4/l;

.field public O:I


# direct methods
.method public constructor <init>(LX4/l;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/a;->N:LX4/l;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LX4/a;->M:Ljava/lang/Object;

    iget p1, p0, LX4/a;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LX4/a;->O:I

    iget-object p1, p0, LX4/a;->N:LX4/l;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, LX4/l;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
