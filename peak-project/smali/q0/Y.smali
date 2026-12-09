.class public final Lq0/Y;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lq0/Z;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lq0/Z;

.field public O:I


# direct methods
.method public constructor <init>(Lq0/Z;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lq0/Y;->N:Lq0/Z;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lq0/Y;->M:Ljava/lang/Object;

    iget p1, p0, Lq0/Y;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lq0/Y;->O:I

    iget-object p1, p0, Lq0/Y;->N:Lq0/Z;

    invoke-virtual {p1, p0}, Lq0/Z;->s(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
