.class public final synthetic LR2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LL2/f;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:F

.field public final synthetic L:LL2/g;

.field public final synthetic M:LK4/a;

.field public final synthetic N:J

.field public final synthetic O:J

.field public final synthetic P:LK4/a;

.field public final synthetic Q:I

.field public final synthetic R:I


# direct methods
.method public synthetic constructor <init>(LL2/f;Ljava/lang/String;FLL2/g;LK4/a;JJLK4/a;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/e;->I:LL2/f;

    iput-object p2, p0, LR2/e;->J:Ljava/lang/String;

    iput p3, p0, LR2/e;->K:F

    iput-object p4, p0, LR2/e;->L:LL2/g;

    iput-object p5, p0, LR2/e;->M:LK4/a;

    iput-wide p6, p0, LR2/e;->N:J

    iput-wide p8, p0, LR2/e;->O:J

    iput-object p10, p0, LR2/e;->P:LK4/a;

    iput p11, p0, LR2/e;->Q:I

    iput p12, p0, LR2/e;->R:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    move-object v10, p1

    check-cast v10, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LR2/e;->Q:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v11

    iget-object v1, p0, LR2/e;->J:Ljava/lang/String;

    iget-object v3, p0, LR2/e;->L:LL2/g;

    iget-object v9, p0, LR2/e;->P:LK4/a;

    iget v12, p0, LR2/e;->R:I

    iget-object v0, p0, LR2/e;->I:LL2/f;

    iget v2, p0, LR2/e;->K:F

    iget-object v4, p0, LR2/e;->M:LK4/a;

    iget-wide v5, p0, LR2/e;->N:J

    iget-wide v7, p0, LR2/e;->O:J

    invoke-static/range {v0 .. v12}, LR2/f;->b(LL2/f;Ljava/lang/String;FLL2/g;LK4/a;JJLK4/a;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
