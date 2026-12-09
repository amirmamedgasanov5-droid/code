.class public final synthetic LP2/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LP2/F;

.field public final synthetic J:LP2/G;

.field public final synthetic K:F

.field public final synthetic L:LH0/q;

.field public final synthetic M:I


# direct methods
.method public synthetic constructor <init>(LP2/F;LP2/G;FLH0/q;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/t;->I:LP2/F;

    iput-object p2, p0, LP2/t;->J:LP2/G;

    iput p3, p0, LP2/t;->K:F

    iput-object p4, p0, LP2/t;->L:LH0/q;

    iput p5, p0, LP2/t;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LP2/t;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object v0, p0, LP2/t;->I:LP2/F;

    iget-object v1, p0, LP2/t;->J:LP2/G;

    iget v2, p0, LP2/t;->K:F

    iget-object v3, p0, LP2/t;->L:LH0/q;

    invoke-static/range {v0 .. v5}, LP2/E;->d(LP2/F;LP2/G;FLH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
