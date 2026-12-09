.class public final synthetic LW2/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LW2/e;

.field public final synthetic J:F

.field public final synthetic K:LH0/q;

.field public final synthetic L:I


# direct methods
.method public synthetic constructor <init>(LW2/e;FLH0/q;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LW2/k;->I:LW2/e;

    iput p2, p0, LW2/k;->J:F

    iput-object p3, p0, LW2/k;->K:LH0/q;

    iput p4, p0, LW2/k;->L:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LW2/k;->L:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LW2/k;->I:LW2/e;

    iget v1, p0, LW2/k;->J:F

    iget-object v2, p0, LW2/k;->K:LH0/q;

    invoke-static {v0, v1, v2, p1, p2}, LW2/l;->a(LW2/e;FLH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
