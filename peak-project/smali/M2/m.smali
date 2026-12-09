.class public final synthetic LM2/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LN2/a;

.field public final synthetic J:LD0/g;

.field public final synthetic K:LK4/a;

.field public final synthetic L:J

.field public final synthetic M:F

.field public final synthetic N:LK4/a;

.field public final synthetic O:LK4/a;

.field public final synthetic P:LK4/a;

.field public final synthetic Q:Z

.field public final synthetic R:LD0/g;

.field public final synthetic S:I

.field public final synthetic T:I


# direct methods
.method public synthetic constructor <init>(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;ZLD0/g;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/m;->I:LN2/a;

    iput-object p2, p0, LM2/m;->J:LD0/g;

    iput-object p3, p0, LM2/m;->K:LK4/a;

    iput-wide p4, p0, LM2/m;->L:J

    iput p6, p0, LM2/m;->M:F

    iput-object p7, p0, LM2/m;->N:LK4/a;

    iput-object p8, p0, LM2/m;->O:LK4/a;

    iput-object p9, p0, LM2/m;->P:LK4/a;

    iput-boolean p10, p0, LM2/m;->Q:Z

    iput-object p11, p0, LM2/m;->R:LD0/g;

    iput p12, p0, LM2/m;->S:I

    iput p13, p0, LM2/m;->T:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    move-object/from16 v12, p1

    check-cast v12, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, LM2/m;->S:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v13

    iget v1, v0, LM2/m;->T:I

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v14

    iget-object v2, v0, LM2/m;->J:LD0/g;

    iget-object v11, v0, LM2/m;->R:LD0/g;

    iget-object v1, v0, LM2/m;->I:LN2/a;

    iget-object v3, v0, LM2/m;->K:LK4/a;

    iget-wide v4, v0, LM2/m;->L:J

    iget v6, v0, LM2/m;->M:F

    iget-object v7, v0, LM2/m;->N:LK4/a;

    iget-object v8, v0, LM2/m;->O:LK4/a;

    iget-object v9, v0, LM2/m;->P:LK4/a;

    iget-boolean v10, v0, LM2/m;->Q:Z

    invoke-static/range {v1 .. v14}, LM2/r;->b(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;ZLD0/g;Lv0/r;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
