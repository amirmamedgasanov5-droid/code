.class public final LJ0/c;
.super LD4/c;
.source "SourceFile"


# instance fields
.field public L:LW4/b;

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LJ0/d;

.field public O:I


# direct methods
.method public constructor <init>(LJ0/d;LD4/c;)V
    .locals 0

    iput-object p1, p0, LJ0/c;->N:LJ0/d;

    invoke-direct {p0, p2}, LD4/c;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, LJ0/c;->M:Ljava/lang/Object;

    iget p1, p0, LJ0/c;->O:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, LJ0/c;->O:I

    iget-object p1, p0, LJ0/c;->N:LJ0/d;

    invoke-virtual {p1, p0}, LJ0/d;->a(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
