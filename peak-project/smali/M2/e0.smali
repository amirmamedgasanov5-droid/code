.class public final synthetic LM2/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/c;

.field public final synthetic K:LP4/e;

.field public final synthetic L:Ljava/lang/String;

.field public final synthetic M:Lr1/N;

.field public final synthetic N:F

.field public final synthetic O:Ljava/lang/String;

.field public final synthetic P:F

.field public final synthetic Q:F

.field public final synthetic R:LH0/q;

.field public final synthetic S:I

.field public final synthetic T:I


# direct methods
.method public synthetic constructor <init>(ILK4/c;LP4/e;Ljava/lang/String;Lr1/N;FLjava/lang/String;FFLH0/q;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LM2/e0;->I:I

    iput-object p2, p0, LM2/e0;->J:LK4/c;

    iput-object p3, p0, LM2/e0;->K:LP4/e;

    iput-object p4, p0, LM2/e0;->L:Ljava/lang/String;

    iput-object p5, p0, LM2/e0;->M:Lr1/N;

    iput p6, p0, LM2/e0;->N:F

    iput-object p7, p0, LM2/e0;->O:Ljava/lang/String;

    iput p8, p0, LM2/e0;->P:F

    iput p9, p0, LM2/e0;->Q:F

    iput-object p10, p0, LM2/e0;->R:LH0/q;

    iput p11, p0, LM2/e0;->S:I

    iput p12, p0, LM2/e0;->T:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    move-object v10, p1

    check-cast v10, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LM2/e0;->S:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v11

    iget-object v3, p0, LM2/e0;->L:Ljava/lang/String;

    iget-object v9, p0, LM2/e0;->R:LH0/q;

    iget v12, p0, LM2/e0;->T:I

    iget v0, p0, LM2/e0;->I:I

    iget-object v1, p0, LM2/e0;->J:LK4/c;

    iget-object v2, p0, LM2/e0;->K:LP4/e;

    iget-object v4, p0, LM2/e0;->M:Lr1/N;

    iget v5, p0, LM2/e0;->N:F

    iget-object v6, p0, LM2/e0;->O:Ljava/lang/String;

    iget v7, p0, LM2/e0;->P:F

    iget v8, p0, LM2/e0;->Q:F

    invoke-static/range {v0 .. v12}, LM2/o0;->a(ILK4/c;LP4/e;Ljava/lang/String;Lr1/N;FLjava/lang/String;FFLH0/q;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
