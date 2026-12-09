.class public final synthetic LX2/L0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LY2/i;

.field public final synthetic K:LY2/g;


# direct methods
.method public synthetic constructor <init>(LY2/i;LY2/g;I)V
    .locals 0

    iput p3, p0, LX2/L0;->I:I

    iput-object p1, p0, LX2/L0;->J:LY2/i;

    iput-object p2, p0, LX2/L0;->K:LY2/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LX2/L0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, p0, LX2/L0;->J:LY2/i;

    invoke-virtual {v0}, LY2/i;->c()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, p0, LX2/L0;->K:LY2/g;

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, LY2/g;

    iget-wide v6, v6, LY2/g;->a:J

    iget-wide v8, v2, LY2/g;->a:J

    cmp-long v6, v6, v8

    if-nez v6, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v5

    :goto_0
    check-cast v1, LY2/g;

    if-eqz v1, :cond_4

    iget-object p2, v1, LY2/g;->c:Ljava/util/List;

    if-eqz p2, :cond_4

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, LY2/h;

    iget-wide v6, v6, LY2/h;->a:J

    cmp-long v6, v6, v3

    if-nez v6, :cond_2

    move-object v5, v1

    :cond_3
    check-cast v5, LY2/h;

    if-eqz v5, :cond_4

    iget-wide v1, v2, LY2/g;->a:J

    const/4 p2, 0x1

    const/16 v6, 0x64

    invoke-static {p1, p2, v6}, LO3/y3;->e(III)I

    move-result v6

    iget v5, v5, LY2/h;->b:F

    invoke-virtual/range {v0 .. v6}, LY2/i;->j(JJFI)V

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    iget-object v0, p0, LX2/L0;->J:LY2/i;

    iget-object v1, p0, LX2/L0;->K:LY2/g;

    if-nez p2, :cond_5

    iget-wide v2, v1, LY2/g;->a:J

    invoke-virtual {v0, v2, v3}, LY2/i;->a(J)V

    :cond_5
    invoke-virtual {v0}, LY2/i;->c()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_6
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/g;

    iget-wide v3, v2, LY2/g;->a:J

    iget-wide v5, v1, LY2/g;->a:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_6

    iget-object p2, v2, LY2/g;->c:Ljava/util/List;

    invoke-static {p2}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LY2/h;

    iget-wide v3, p2, LY2/h;->a:J

    const/4 v2, 0x1

    const/16 v5, 0x64

    invoke-static {p1, v2, v5}, LO3/y3;->e(III)I

    move-result v6

    iget-wide v1, v1, LY2/g;->a:J

    iget v5, p2, LY2/h;->b:F

    invoke-virtual/range {v0 .. v6}, LY2/i;->j(JJFI)V

    iget-wide p1, p2, LY2/h;->a:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_7
    new-instance p1, Ljava/util/NoSuchElementException;

    const-string p2, "Collection contains no element matching the predicate."

    invoke-direct {p1, p2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
