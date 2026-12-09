.class public final Lv0/h0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LK4/c;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lh1/Y;

.field public O:I


# direct methods
.method public constructor <init>(Lh1/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lv0/h0;->N:Lh1/Y;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lv0/h0;->M:Ljava/lang/Object;

    iget p1, p0, Lv0/h0;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lv0/h0;->O:I

    iget-object p1, p0, Lv0/h0;->N:Lh1/Y;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lh1/Y;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
