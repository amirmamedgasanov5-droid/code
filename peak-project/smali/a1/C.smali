.class public final La1/C;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LU4/o0;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:La1/F;

.field public O:I


# direct methods
.method public constructor <init>(La1/F;LD4/c;)V
    .locals 0

    iput-object p1, p0, La1/C;->N:La1/F;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iput-object p1, p0, La1/C;->M:Ljava/lang/Object;

    iget p1, p0, La1/C;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/C;->O:I

    const/4 p1, 0x0

    iget-object v0, p0, La1/C;->N:La1/F;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2, p1, p0}, La1/F;->N(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
