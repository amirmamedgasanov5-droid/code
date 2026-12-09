.class public final LV/R0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lkotlin/jvm/internal/t;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LV/X0;

.field public O:I


# direct methods
.method public constructor <init>(LV/X0;LD4/c;)V
    .locals 0

    iput-object p1, p0, LV/R0;->N:LV/X0;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, LV/R0;->M:Ljava/lang/Object;

    iget p1, p0, LV/R0;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LV/R0;->O:I

    iget-object p1, p0, LV/R0;->N:LV/X0;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1, p0}, LV/X0;->a(JLD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
