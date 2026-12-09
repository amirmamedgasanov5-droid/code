.class public final Lr0/i;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:Lr0/p;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lr0/p;

.field public O:I


# direct methods
.method public constructor <init>(Lr0/p;LD4/c;)V
    .locals 0

    iput-object p1, p0, Lr0/i;->N:Lr0/p;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lr0/i;->M:Ljava/lang/Object;

    iget p1, p0, Lr0/i;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lr0/i;->O:I

    iget-object p1, p0, Lr0/i;->N:Lr0/p;

    invoke-virtual {p1, p0}, Lr0/p;->a(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
