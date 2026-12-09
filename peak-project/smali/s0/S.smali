.class public final Ls0/S;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Le1/X;

.field public final synthetic J:I

.field public final synthetic K:I

.field public final synthetic L:Le1/X;

.field public final synthetic M:I

.field public final synthetic N:I


# direct methods
.method public constructor <init>(Le1/X;IILe1/X;II)V
    .locals 0

    iput-object p1, p0, Ls0/S;->I:Le1/X;

    iput p2, p0, Ls0/S;->J:I

    iput p3, p0, Ls0/S;->K:I

    iput-object p4, p0, Ls0/S;->L:Le1/X;

    iput p5, p0, Ls0/S;->M:I

    iput p6, p0, Ls0/S;->N:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Le1/W;

    iget-object v0, p0, Ls0/S;->I:Le1/X;

    iget v1, p0, Ls0/S;->J:I

    iget v2, p0, Ls0/S;->K:I

    invoke-static {p1, v0, v1, v2}, Le1/W;->G(Le1/W;Le1/X;II)V

    iget-object v0, p0, Ls0/S;->L:Le1/X;

    iget v1, p0, Ls0/S;->M:I

    iget v2, p0, Ls0/S;->N:I

    invoke-static {p1, v0, v1, v2}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
