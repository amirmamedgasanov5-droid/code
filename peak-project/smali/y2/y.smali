.class public final Ly2/y;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:LE0/i;

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Lv0/T0;


# direct methods
.method public constructor <init>(LE0/i;Lv0/Y;Lv0/T0;)V
    .locals 0

    iput-object p1, p0, Ly2/y;->I:LE0/i;

    iput-object p2, p0, Ly2/y;->J:Lv0/Y;

    iput-object p3, p0, Ly2/y;->K:Lv0/T0;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, LQ/l;

    check-cast p2, Lx2/k;

    check-cast p3, Lv0/r;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    iget-object p4, p0, Ly2/y;->J:Lv0/Y;

    invoke-interface {p4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Boolean;

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-eqz p4, :cond_0

    goto :goto_1

    :cond_0
    iget-object p4, p0, Ly2/y;->K:Lv0/T0;

    invoke-interface {p4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p4, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p4

    :cond_1
    invoke-interface {p4}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p4}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lx2/k;

    invoke-static {p2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    move-object p2, v0

    check-cast p2, Lx2/k;

    :goto_1
    if-nez p2, :cond_3

    goto :goto_2

    :cond_3
    new-instance p4, LH1/r;

    const/4 v0, 0x7

    invoke-direct {p4, p2, v0, p1}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const p1, -0x4b4ff5b3

    invoke-static {p1, p4, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object p1

    const/16 p4, 0x180

    iget-object v0, p0, Ly2/y;->I:LE0/i;

    invoke-static {p2, v0, p1, p3, p4}, LP3/m5;->a(Lx2/k;LE0/i;LD0/g;Lv0/r;I)V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
