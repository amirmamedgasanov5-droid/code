.class public final Lh1/P;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:Lh1/S;

.field public N:I


# direct methods
.method public constructor <init>(Lh1/S;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lh1/P;->M:Lh1/S;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lh1/P;->L:Ljava/lang/Object;

    iget p1, p0, Lh1/P;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lh1/P;->N:I

    iget-object p1, p0, Lh1/P;->M:Lh1/S;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lh1/S;->a(Lo0/v;LD4/c;)V

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
