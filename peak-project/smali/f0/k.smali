.class public final synthetic Lf0/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:LH0/q;

.field public final synthetic K:Lr1/N;

.field public final synthetic L:LK4/c;

.field public final synthetic M:I

.field public final synthetic N:Z

.field public final synthetic O:I

.field public final synthetic P:I

.field public final synthetic Q:LO0/v;

.field public final synthetic R:I

.field public final synthetic S:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/k;->I:Ljava/lang/String;

    iput-object p2, p0, Lf0/k;->J:LH0/q;

    iput-object p3, p0, Lf0/k;->K:Lr1/N;

    iput-object p4, p0, Lf0/k;->L:LK4/c;

    iput p5, p0, Lf0/k;->M:I

    iput-boolean p6, p0, Lf0/k;->N:Z

    iput p7, p0, Lf0/k;->O:I

    iput p8, p0, Lf0/k;->P:I

    iput-object p9, p0, Lf0/k;->Q:LO0/v;

    iput p10, p0, Lf0/k;->R:I

    iput p11, p0, Lf0/k;->S:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    move-object v9, p1

    check-cast v9, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, Lf0/k;->R:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v10

    iget-object v8, p0, Lf0/k;->Q:LO0/v;

    iget v11, p0, Lf0/k;->S:I

    iget-object v0, p0, Lf0/k;->I:Ljava/lang/String;

    iget-object v1, p0, Lf0/k;->J:LH0/q;

    iget-object v2, p0, Lf0/k;->K:Lr1/N;

    iget-object v3, p0, Lf0/k;->L:LK4/c;

    iget v4, p0, Lf0/k;->M:I

    iget-boolean v5, p0, Lf0/k;->N:Z

    iget v6, p0, Lf0/k;->O:I

    iget v7, p0, Lf0/k;->P:I

    invoke-static/range {v0 .. v11}, Lf0/O;->a(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
