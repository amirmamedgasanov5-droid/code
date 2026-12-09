.class public final Lc0/a;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LN0/c;

.field public M:[Ljava/lang/Object;

.field public N:I

.field public O:I

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:Lc0/b;

.field public R:I


# direct methods
.method public constructor <init>(Lc0/b;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lc0/a;->Q:Lc0/b;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lc0/a;->P:Ljava/lang/Object;

    iget p1, p0, Lc0/a;->R:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lc0/a;->R:I

    iget-object p1, p0, Lc0/a;->Q:Lc0/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lc0/b;->a(LN0/c;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
