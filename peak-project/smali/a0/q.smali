.class public final La0/q;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LT/l0;

.field public M:LK4/e;

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:La0/s;

.field public P:I


# direct methods
.method public constructor <init>(La0/s;LD4/c;)V
    .locals 0

    iput-object p1, p0, La0/q;->O:La0/s;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, La0/q;->N:Ljava/lang/Object;

    iget p1, p0, La0/q;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La0/q;->P:I

    iget-object p1, p0, La0/q;->O:La0/s;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, La0/s;->d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
