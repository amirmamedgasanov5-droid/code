.class public final Lv1/j;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lv1/i;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LB/d;

.field public O:I


# direct methods
.method public constructor <init>(LB/d;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lv1/j;->N:LB/d;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lv1/j;->M:Ljava/lang/Object;

    iget p1, p0, Lv1/j;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lv1/j;->O:I

    const/4 p1, 0x0

    iget-object v0, p0, Lv1/j;->N:LB/d;

    invoke-virtual {v0, p1, p1, p1, p0}, LB/d;->A(Lv1/F;LC3/b;Lk0/f;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
