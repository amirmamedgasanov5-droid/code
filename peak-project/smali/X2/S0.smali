.class public final synthetic LX2/S0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:J

.field public final synthetic J:J

.field public final synthetic K:Z

.field public final synthetic L:LK4/a;

.field public final synthetic M:LH0/q;

.field public final synthetic N:I


# direct methods
.method public synthetic constructor <init>(JJZLK4/a;LH0/q;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, LX2/S0;->I:J

    iput-wide p3, p0, LX2/S0;->J:J

    iput-boolean p5, p0, LX2/S0;->K:Z

    iput-object p6, p0, LX2/S0;->L:LK4/a;

    iput-object p7, p0, LX2/S0;->M:LH0/q;

    iput p8, p0, LX2/S0;->N:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LX2/S0;->N:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v5, p0, LX2/S0;->L:LK4/a;

    iget-object v6, p0, LX2/S0;->M:LH0/q;

    iget-wide v0, p0, LX2/S0;->I:J

    iget-wide v2, p0, LX2/S0;->J:J

    iget-boolean v4, p0, LX2/S0;->K:Z

    invoke-static/range {v0 .. v8}, LX2/r1;->f(JJZLK4/a;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
