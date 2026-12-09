.class public final La0/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:La0/i;

.field public final synthetic J:I


# direct methods
.method public constructor <init>(La0/i;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La0/h;->I:La0/i;

    iput p2, p0, La0/h;->J:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    and-int/2addr p2, v3

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, La0/h;->I:La0/i;

    iget-object v0, p2, La0/i;->b:La0/g;

    iget-object v0, v0, La0/g;->a:LF0/A;

    iget v1, p0, La0/h;->J:I

    invoke-virtual {v0, v1}, LF0/A;->c(I)Lb0/i;

    move-result-object v0

    iget v3, v0, Lb0/i;->a:I

    sub-int/2addr v1, v3

    iget-object v0, v0, Lb0/i;->c:LB/d;

    iget-object v0, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LD0/g;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object p2, p2, La0/i;->c:La0/c;

    invoke-virtual {v0, p2, v1, p1, v2}, LD0/g;->c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
