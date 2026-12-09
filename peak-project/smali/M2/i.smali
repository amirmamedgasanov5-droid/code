.class public final synthetic LM2/i;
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

.field public final synthetic Q:LD0/g;

.field public final synthetic R:I

.field public final synthetic S:I


# direct methods
.method public synthetic constructor <init>(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;LD0/g;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/i;->I:LN2/a;

    iput-object p2, p0, LM2/i;->J:LD0/g;

    iput-object p3, p0, LM2/i;->K:LK4/a;

    iput-wide p4, p0, LM2/i;->L:J

    iput p6, p0, LM2/i;->M:F

    iput-object p7, p0, LM2/i;->N:LK4/a;

    iput-object p8, p0, LM2/i;->O:LK4/a;

    iput-object p9, p0, LM2/i;->P:LK4/a;

    iput-object p10, p0, LM2/i;->Q:LD0/g;

    iput p11, p0, LM2/i;->R:I

    iput p12, p0, LM2/i;->S:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    move-object v10, p1

    check-cast v10, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LM2/i;->R:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v11

    iget p1, p0, LM2/i;->S:I

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v12

    iget-object v1, p0, LM2/i;->J:LD0/g;

    iget-object v9, p0, LM2/i;->Q:LD0/g;

    iget-object v0, p0, LM2/i;->I:LN2/a;

    iget-object v2, p0, LM2/i;->K:LK4/a;

    iget-wide v3, p0, LM2/i;->L:J

    iget v5, p0, LM2/i;->M:F

    iget-object v6, p0, LM2/i;->N:LK4/a;

    iget-object v7, p0, LM2/i;->O:LK4/a;

    iget-object v8, p0, LM2/i;->P:LK4/a;

    invoke-static/range {v0 .. v12}, LM2/r;->a(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;LD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
