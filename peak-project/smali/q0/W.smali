.class public final Lq0/W;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:Lq0/Z;

.field public N:I


# direct methods
.method public constructor <init>(Lq0/Z;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lq0/W;->M:Lq0/Z;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lq0/W;->L:Ljava/lang/Object;

    iget p1, p0, Lq0/W;->N:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lq0/W;->N:I

    iget-object p1, p0, Lq0/W;->M:Lq0/Z;

    invoke-static {p1, p0}, Lq0/Z;->b(Lq0/Z;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
