.class public final Lb0/G;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:La0/i;

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ILa0/i;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lb0/G;->I:La0/i;

    iput p1, p0, Lb0/G;->J:I

    iput-object p3, p0, Lb0/G;->K:Ljava/lang/Object;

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

    iget-object p2, p0, Lb0/G;->I:La0/i;

    iget-object v0, p0, Lb0/G;->K:Ljava/lang/Object;

    iget v1, p0, Lb0/G;->J:I

    invoke-virtual {p2, v1, v0, p1, v2}, La0/i;->a(ILjava/lang/Object;Lv0/r;I)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
