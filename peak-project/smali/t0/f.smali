.class public final Lt0/f;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:J

.field public final synthetic J:Lr1/N;

.field public final synthetic K:LD0/g;

.field public final synthetic L:I


# direct methods
.method public constructor <init>(JLr1/N;LD0/g;I)V
    .locals 0

    iput-wide p1, p0, Lt0/f;->I:J

    iput-object p3, p0, Lt0/f;->J:Lr1/N;

    iput-object p4, p0, Lt0/f;->K:LD0/g;

    iput p5, p0, Lt0/f;->L:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p1, p0, Lt0/f;->L:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object v3, p0, Lt0/f;->K:LD0/g;

    iget-wide v0, p0, Lt0/f;->I:J

    iget-object v2, p0, Lt0/f;->J:Lr1/N;

    invoke-static/range {v0 .. v5}, LP3/y0;->a(JLr1/N;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
