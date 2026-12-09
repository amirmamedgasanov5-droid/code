.class public final LV/y1;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lx4/c;

.field public M:LK4/a;

.field public N:F

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:LV/z1;

.field public Q:I


# direct methods
.method public constructor <init>(LV/z1;LD4/c;)V
    .locals 0

    iput-object p1, p0, LV/y1;->P:LV/z1;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LV/y1;->O:Ljava/lang/Object;

    iget p1, p0, LV/y1;->Q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/y1;->Q:I

    iget-object p1, p0, LV/y1;->P:LV/z1;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, LV/z1;->a(LE0/f;LL2/o;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
