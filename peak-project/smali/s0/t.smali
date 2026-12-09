.class public final Ls0/t;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Le1/X;

.field public final synthetic K:I


# direct methods
.method public constructor <init>(ILe1/X;I)V
    .locals 0

    iput p1, p0, Ls0/t;->I:I

    iput-object p2, p0, Ls0/t;->J:Le1/X;

    iput p3, p0, Ls0/t;->K:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, Le1/W;

    iget-object v0, p0, Ls0/t;->J:Le1/X;

    iget v1, v0, Le1/X;->I:I

    iget v2, p0, Ls0/t;->I:I

    sub-int/2addr v2, v1

    int-to-float v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v1

    iget v3, v0, Le1/X;->J:I

    iget v4, p0, Ls0/t;->K:I

    sub-int/2addr v4, v3

    int-to-float v3, v4

    div-float/2addr v3, v2

    invoke-static {v3}, LM4/a;->f(F)I

    move-result v2

    invoke-static {p1, v0, v1, v2}, Le1/W;->B(Le1/W;Le1/X;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
