.class public final LR/e0;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Ljava/lang/Object;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LR/f0;

.field public O:I


# direct methods
.method public constructor <init>(LR/f0;LD4/c;)V
    .locals 0

    iput-object p1, p0, LR/e0;->N:LR/f0;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LR/e0;->M:Ljava/lang/Object;

    iget p1, p0, LR/e0;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LR/e0;->O:I

    iget-object p1, p0, LR/e0;->N:LR/f0;

    invoke-static {p1, p0}, LR/f0;->w(LR/f0;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
