.class public final synthetic LM2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:F

.field public final synthetic K:LK4/a;

.field public final synthetic L:LH0/q;

.field public final synthetic M:LL2/g;

.field public final synthetic N:J

.field public final synthetic O:J

.field public final synthetic P:LK4/a;

.field public final synthetic Q:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;FLK4/a;LH0/q;LL2/g;JJLK4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/c;->I:Ljava/lang/String;

    iput p2, p0, LM2/c;->J:F

    iput-object p3, p0, LM2/c;->K:LK4/a;

    iput-object p4, p0, LM2/c;->L:LH0/q;

    iput-object p5, p0, LM2/c;->M:LL2/g;

    iput-wide p6, p0, LM2/c;->N:J

    iput-wide p8, p0, LM2/c;->O:J

    iput-object p10, p0, LM2/c;->P:LK4/a;

    iput p11, p0, LM2/c;->Q:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    move-object v10, p1

    check-cast v10, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LM2/c;->Q:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v11

    iget-object v0, p0, LM2/c;->I:Ljava/lang/String;

    iget-wide v7, p0, LM2/c;->O:J

    iget-object v9, p0, LM2/c;->P:LK4/a;

    iget v1, p0, LM2/c;->J:F

    iget-object v2, p0, LM2/c;->K:LK4/a;

    iget-object v3, p0, LM2/c;->L:LH0/q;

    iget-object v4, p0, LM2/c;->M:LL2/g;

    iget-wide v5, p0, LM2/c;->N:J

    invoke-static/range {v0 .. v11}, LM2/e;->a(Ljava/lang/String;FLK4/a;LH0/q;LL2/g;JJLK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
