.class public final LT/U;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LT/X;

.field public N:I


# direct methods
.method public constructor <init>(LT/X;LD4/c;)V
    .locals 0

    iput-object p1, p0, LT/U;->M:LT/X;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LT/U;->L:Ljava/lang/Object;

    iget p1, p0, LT/U;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LT/U;->N:I

    iget-object p1, p0, LT/U;->M:LT/X;

    invoke-static {p1, p0}, LT/X;->l1(LT/X;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
