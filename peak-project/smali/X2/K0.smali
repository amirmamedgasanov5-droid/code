.class public final synthetic LX2/K0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LX2/Q;

.field public final synthetic J:F


# direct methods
.method public synthetic constructor <init>(LX2/Q;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/K0;->I:LX2/Q;

    iput p2, p0, LX2/K0;->J:F

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, LQ/x;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Integer;

    const-string p3, "$this$AnimatedVisibility"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LH0/n;->a:LH0/n;

    const/4 v3, 0x0

    iget v4, p0, LX2/K0;->J:F

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x7

    invoke-static/range {v0 .. v5}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object p1

    const/4 p3, 0x6

    iget-object v0, p0, LX2/K0;->I:LX2/Q;

    invoke-static {v0, p1, p2, p3}, LX2/P;->b(LX2/Q;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
