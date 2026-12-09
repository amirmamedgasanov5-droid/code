.class public final Lh1/u;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:Lh1/v;

.field public N:I


# direct methods
.method public constructor <init>(Lh1/v;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lh1/u;->M:Lh1/v;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lh1/u;->L:Ljava/lang/Object;

    iget p1, p0, Lh1/u;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lh1/u;->N:I

    iget-object p1, p0, Lh1/u;->M:Lh1/v;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lh1/v;->H(Lo0/d;LD4/c;)V

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
