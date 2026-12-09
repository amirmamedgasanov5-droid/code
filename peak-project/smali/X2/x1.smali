.class public final synthetic LX2/x1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:F

.field public final synthetic K:LH0/q;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(FFILH0/q;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LX2/x1;->I:F

    iput p2, p0, LX2/x1;->J:F

    iput-object p4, p0, LX2/x1;->K:LH0/q;

    iput p3, p0, LX2/x1;->L:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LX2/x1;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget v0, p0, LX2/x1;->J:F

    iget-object v1, p0, LX2/x1;->K:LH0/q;

    iget v2, p0, LX2/x1;->I:F

    invoke-static {v2, v0, v1, p1, p2}, LX2/A1;->e(FFLH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
