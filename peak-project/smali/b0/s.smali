.class public final synthetic Lb0/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:J

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;JI)V
    .locals 0

    iput p4, p0, Lb0/s;->I:I

    iput-object p1, p0, Lb0/s;->K:Ljava/lang/Object;

    iput-wide p2, p0, Lb0/s;->J:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, Lb0/s;->K:Ljava/lang/Object;

    iget v2, p0, Lb0/s;->I:I

    packed-switch v2, :pswitch_data_0

    move-object v3, p1

    check-cast v3, LQ0/d;

    check-cast v1, Lf0/T;

    iget-object p1, v1, Lf0/T;->s:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, v1, Lf0/T;->t:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    iget-wide v4, p0, Lb0/s;->J:J

    const-wide/16 v6, 0x0

    const/16 v11, 0x7e

    invoke-static/range {v3 .. v11}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    :cond_1
    return-object v0

    :pswitch_0
    check-cast p1, LR/c;

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/j;

    iget-wide v2, p1, LD1/j;->a:J

    iget-wide v4, p0, Lb0/s;->J:J

    invoke-static {v2, v3, v4, v5}, LD1/j;->c(JJ)J

    move-result-wide v2

    sget p1, Lb0/y;->t:I

    check-cast v1, Lb0/y;

    invoke-virtual {v1, v2, v3}, Lb0/y;->g(J)V

    iget-object p1, v1, Lb0/y;->c:LA2/e;

    invoke-virtual {p1}, LA2/e;->invoke()Ljava/lang/Object;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
