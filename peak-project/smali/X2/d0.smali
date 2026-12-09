.class public final synthetic LX2/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:F

.field public final synthetic K:F

.field public final synthetic L:Z

.field public final synthetic M:LK4/c;

.field public final synthetic N:LK4/c;

.field public final synthetic O:LK4/a;

.field public final synthetic P:LH0/q;

.field public final synthetic Q:LK4/c;

.field public final synthetic R:Ljava/lang/Float;

.field public final synthetic S:I

.field public final synthetic T:I

.field public final synthetic U:I


# direct methods
.method public synthetic constructor <init>(FFFZLK4/c;LK4/c;LK4/a;LH0/q;LK4/c;Ljava/lang/Float;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LX2/d0;->I:F

    iput p2, p0, LX2/d0;->J:F

    iput p3, p0, LX2/d0;->K:F

    iput-boolean p4, p0, LX2/d0;->L:Z

    iput-object p5, p0, LX2/d0;->M:LK4/c;

    iput-object p6, p0, LX2/d0;->N:LK4/c;

    iput-object p7, p0, LX2/d0;->O:LK4/a;

    iput-object p8, p0, LX2/d0;->P:LH0/q;

    iput-object p9, p0, LX2/d0;->Q:LK4/c;

    iput-object p10, p0, LX2/d0;->R:Ljava/lang/Float;

    iput p11, p0, LX2/d0;->S:I

    iput p12, p0, LX2/d0;->T:I

    iput p13, p0, LX2/d0;->U:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    move-object/from16 v11, p1

    check-cast v11, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, LX2/d0;->S:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v12

    iget v1, v0, LX2/d0;->T:I

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v13

    iget-object v10, v0, LX2/d0;->R:Ljava/lang/Float;

    iget v14, v0, LX2/d0;->U:I

    iget v1, v0, LX2/d0;->I:F

    iget v2, v0, LX2/d0;->J:F

    iget v3, v0, LX2/d0;->K:F

    iget-boolean v4, v0, LX2/d0;->L:Z

    iget-object v5, v0, LX2/d0;->M:LK4/c;

    iget-object v6, v0, LX2/d0;->N:LK4/c;

    iget-object v7, v0, LX2/d0;->O:LK4/a;

    iget-object v8, v0, LX2/d0;->P:LH0/q;

    iget-object v9, v0, LX2/d0;->Q:LK4/c;

    invoke-static/range {v1 .. v14}, LX2/s0;->b(FFFZLK4/c;LK4/c;LK4/a;LH0/q;LK4/c;Ljava/lang/Float;Lv0/r;III)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
