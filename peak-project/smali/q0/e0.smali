.class public final synthetic Lq0/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LD1/c;

.field public final synthetic K:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LD1/c;Lv0/Y;I)V
    .locals 0

    iput p3, p0, Lq0/e0;->I:I

    iput-object p1, p0, Lq0/e0;->J:LD1/c;

    iput-object p2, p0, Lq0/e0;->K:Lv0/Y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    iget v0, p0, Lq0/e0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LD1/h;

    iget-wide v0, p1, LD1/h;->a:J

    invoke-static {v0, v1}, LD1/h;->b(J)F

    move-result v0

    iget-object v1, p0, Lq0/e0;->J:LD1/c;

    invoke-interface {v1, v0}, LD1/c;->A(F)I

    move-result v0

    iget-wide v2, p1, LD1/h;->a:J

    invoke-static {v2, v3}, LD1/h;->a(J)F

    move-result p1

    invoke-interface {v1, p1}, LD1/c;->A(F)I

    move-result p1

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    int-to-long v2, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    new-instance p1, LD1/l;

    invoke-direct {p1, v0, v1}, LD1/l;-><init>(J)V

    iget-object v0, p0, Lq0/e0;->K:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LK4/a;

    sget-object v0, LH0/n;->a:LH0/n;

    new-instance v2, LM2/a;

    const/16 v1, 0x8

    invoke-direct {v2, p1, v1}, LM2/a;-><init>(LK4/a;I)V

    new-instance v4, Lq0/e0;

    iget-object p1, p0, Lq0/e0;->J:LD1/c;

    iget-object v1, p0, Lq0/e0;->K:Lv0/Y;

    const/4 v3, 0x1

    invoke-direct {v4, p1, v1, v3}, Lq0/e0;-><init>(LD1/c;Lv0/Y;I)V

    invoke-static {}, LT/k0;->a()Z

    move-result p1

    if-eqz p1, :cond_2

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ne p1, v1, :cond_0

    sget-object p1, LT/y0;->a:LT/y0;

    :goto_0
    move-object v12, p1

    goto :goto_1

    :cond_0
    sget-object p1, LT/A0;->a:LT/A0;

    goto :goto_0

    :goto_1
    invoke-static {}, LT/k0;->a()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance v0, Landroidx/compose/foundation/MagnifierElement;

    const/high16 v10, 0x7fc00000    # Float.NaN

    const/4 v11, 0x1

    const/4 v3, 0x0

    const/high16 v5, 0x7fc00000    # Float.NaN

    const/4 v6, 0x1

    const-wide v7, 0x7fc000007fc00000L    # 2.247117487993712E307

    const/high16 v9, 0x7fc00000    # Float.NaN

    move-object v1, v0

    invoke-direct/range {v1 .. v12}, Landroidx/compose/foundation/MagnifierElement;-><init>(LM2/a;LK4/c;LK4/c;FZJFFZLT/w0;)V

    :cond_1
    return-object v0

    :cond_2
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Magnifier is only supported on API level 28 and higher."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
