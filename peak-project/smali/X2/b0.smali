.class public final synthetic LX2/b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:F

.field public final synthetic K:F

.field public final synthetic L:LK4/c;

.field public final synthetic M:J

.field public final synthetic N:I


# direct methods
.method public synthetic constructor <init>(FFFLK4/c;JI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LX2/b0;->I:F

    iput p2, p0, LX2/b0;->J:F

    iput p3, p0, LX2/b0;->K:F

    iput-object p4, p0, LX2/b0;->L:LK4/c;

    iput-wide p5, p0, LX2/b0;->M:J

    iput p7, p0, LX2/b0;->N:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LX2/b0;->N:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object v3, p0, LX2/b0;->L:LK4/c;

    iget-wide v4, p0, LX2/b0;->M:J

    iget v0, p0, LX2/b0;->I:F

    iget v1, p0, LX2/b0;->J:F

    iget v2, p0, LX2/b0;->K:F

    invoke-static/range {v0 .. v7}, LX2/s0;->a(FFFLK4/c;JLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
