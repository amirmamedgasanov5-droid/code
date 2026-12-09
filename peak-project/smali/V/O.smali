.class public final LV/O;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LV/u;

.field public M:LW/b;

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LV/T;

.field public P:I


# direct methods
.method public constructor <init>(LV/T;LD4/c;)V
    .locals 0

    iput-object p1, p0, LV/O;->O:LV/T;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LV/O;->N:Ljava/lang/Object;

    iget p1, p0, LV/O;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/O;->P:I

    iget-object p1, p0, LV/O;->O:LV/T;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, LV/T;->o1(LV/T;LV/u;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
