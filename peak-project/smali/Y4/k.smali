.class public final LY4/k;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LT/E;

.field public M:Ljava/lang/Object;

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LT/E;

.field public P:I


# direct methods
.method public constructor <init>(LT/E;LB4/d;)V
    .locals 0

    iput-object p1, p0, LY4/k;->O:LT/E;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LY4/k;->N:Ljava/lang/Object;

    iget p1, p0, LY4/k;->P:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LY4/k;->P:I

    iget-object p1, p0, LY4/k;->O:LT/E;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, LT/E;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
