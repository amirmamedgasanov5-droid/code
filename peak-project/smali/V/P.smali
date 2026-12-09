.class public final LV/P;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LV/v;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LV/T;

.field public O:I


# direct methods
.method public constructor <init>(LV/T;LD4/c;)V
    .locals 0

    iput-object p1, p0, LV/P;->N:LV/T;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LV/P;->M:Ljava/lang/Object;

    iget p1, p0, LV/P;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/P;->O:I

    iget-object p1, p0, LV/P;->N:LV/T;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, LV/T;->p1(LV/T;LV/v;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
