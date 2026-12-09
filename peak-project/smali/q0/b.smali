.class public final synthetic Lq0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Lq0/j;

.field public final synthetic J:Z

.field public final synthetic K:LC1/j;

.field public final synthetic L:Z

.field public final synthetic M:J

.field public final synthetic N:F

.field public final synthetic O:LH0/q;

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(Lq0/j;ZLC1/j;ZJFLH0/q;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/b;->I:Lq0/j;

    iput-boolean p2, p0, Lq0/b;->J:Z

    iput-object p3, p0, Lq0/b;->K:LC1/j;

    iput-boolean p4, p0, Lq0/b;->L:Z

    iput-wide p5, p0, Lq0/b;->M:J

    iput p7, p0, Lq0/b;->N:F

    iput-object p8, p0, Lq0/b;->O:LH0/q;

    iput p9, p0, Lq0/b;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v8, p1

    check-cast v8, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, Lq0/b;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v9

    iget-object v2, p0, Lq0/b;->K:LC1/j;

    iget v6, p0, Lq0/b;->N:F

    iget-object v7, p0, Lq0/b;->O:LH0/q;

    iget-object v0, p0, Lq0/b;->I:Lq0/j;

    iget-boolean v1, p0, Lq0/b;->J:Z

    iget-boolean v3, p0, Lq0/b;->L:Z

    iget-wide v4, p0, Lq0/b;->M:J

    invoke-static/range {v0 .. v9}, LP3/j0;->b(Lq0/j;ZLC1/j;ZJFLH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
