.class public final synthetic LT2/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LH0/q;

.field public final synthetic J:LK4/a;

.field public final synthetic K:I

.field public final synthetic L:I

.field public final synthetic M:LD0/g;

.field public final synthetic N:I

.field public final synthetic O:I


# direct methods
.method public synthetic constructor <init>(LH0/q;LK4/a;IILD0/g;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT2/D;->I:LH0/q;

    iput-object p2, p0, LT2/D;->J:LK4/a;

    iput p3, p0, LT2/D;->K:I

    iput p4, p0, LT2/D;->L:I

    iput-object p5, p0, LT2/D;->M:LD0/g;

    iput p6, p0, LT2/D;->N:I

    iput p7, p0, LT2/D;->O:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LT2/D;->N:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-object v4, p0, LT2/D;->M:LD0/g;

    iget v7, p0, LT2/D;->O:I

    iget-object v0, p0, LT2/D;->I:LH0/q;

    iget-object v1, p0, LT2/D;->J:LK4/a;

    iget v2, p0, LT2/D;->K:I

    iget v3, p0, LT2/D;->L:I

    invoke-static/range {v0 .. v7}, LT2/J;->j(LH0/q;LK4/a;IILD0/g;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
