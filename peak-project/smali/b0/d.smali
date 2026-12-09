.class public final Lb0/d;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lkotlin/jvm/internal/u;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lb0/e;

.field public O:I


# direct methods
.method public constructor <init>(Lb0/e;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lb0/d;->N:Lb0/e;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lb0/d;->M:Ljava/lang/Object;

    iget p1, p0, Lb0/d;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lb0/d;->O:I

    iget-object p1, p0, Lb0/d;->N:Lb0/e;

    invoke-virtual {p1, p0}, Lb0/e;->e(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
