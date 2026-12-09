.class public final synthetic LP2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:J

.field public final synthetic L:Z

.field public final synthetic M:LH0/q;

.field public final synthetic N:LK4/a;

.field public final synthetic O:I

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JZLH0/q;LK4/a;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/e;->I:Ljava/lang/String;

    iput-object p2, p0, LP2/e;->J:Ljava/lang/String;

    iput-wide p3, p0, LP2/e;->K:J

    iput-boolean p5, p0, LP2/e;->L:Z

    iput-object p6, p0, LP2/e;->M:LH0/q;

    iput-object p7, p0, LP2/e;->N:LK4/a;

    iput p8, p0, LP2/e;->O:I

    iput p9, p0, LP2/e;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LP2/e;->O:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v0, p0, LP2/e;->I:Ljava/lang/String;

    iget-object v6, p0, LP2/e;->N:LK4/a;

    iget v9, p0, LP2/e;->P:I

    iget-object v1, p0, LP2/e;->J:Ljava/lang/String;

    iget-wide v2, p0, LP2/e;->K:J

    iget-boolean v4, p0, LP2/e;->L:Z

    iget-object v5, p0, LP2/e;->M:LH0/q;

    invoke-static/range {v0 .. v9}, LP2/i;->c(Ljava/lang/String;Ljava/lang/String;JZLH0/q;LK4/a;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
