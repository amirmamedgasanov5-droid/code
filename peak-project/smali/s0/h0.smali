.class public final Ls0/h0;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Le1/X;

.field public final synthetic J:Ls0/j0;

.field public final synthetic K:F


# direct methods
.method public constructor <init>(Le1/X;Ls0/j0;F)V
    .locals 0

    iput-object p1, p0, Ls0/h0;->I:Le1/X;

    iput-object p2, p0, Ls0/h0;->J:Ls0/j0;

    iput p3, p0, Ls0/h0;->K:F

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Le1/W;

    iget-object v0, p0, Ls0/h0;->J:Ls0/j0;

    iget-object v0, v0, Ls0/j0;->Z:LR/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    :goto_0
    float-to-int v0, v0

    goto :goto_1

    :cond_0
    iget v0, p0, Ls0/h0;->K:F

    goto :goto_0

    :goto_1
    const/4 v1, 0x0

    iget-object v2, p0, Ls0/h0;->I:Le1/X;

    invoke-static {p1, v2, v0, v1}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
