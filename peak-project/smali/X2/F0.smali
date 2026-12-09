.class public final synthetic LX2/F0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LY2/h;

.field public final synthetic K:LX2/T;

.field public final synthetic L:LK4/e;

.field public final synthetic M:LK4/a;

.field public final synthetic N:LK4/a;

.field public final synthetic O:F

.field public final synthetic P:LH0/q;

.field public final synthetic Q:I


# direct methods
.method public synthetic constructor <init>(ILY2/h;LX2/T;LK4/e;LK4/a;LK4/a;FLH0/q;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LX2/F0;->I:I

    iput-object p2, p0, LX2/F0;->J:LY2/h;

    iput-object p3, p0, LX2/F0;->K:LX2/T;

    iput-object p4, p0, LX2/F0;->L:LK4/e;

    iput-object p5, p0, LX2/F0;->M:LK4/a;

    iput-object p6, p0, LX2/F0;->N:LK4/a;

    iput p7, p0, LX2/F0;->O:F

    iput-object p8, p0, LX2/F0;->P:LH0/q;

    iput p9, p0, LX2/F0;->Q:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v8, p1

    check-cast v8, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LX2/F0;->Q:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v9

    iget v6, p0, LX2/F0;->O:F

    iget-object v7, p0, LX2/F0;->P:LH0/q;

    iget v0, p0, LX2/F0;->I:I

    iget-object v1, p0, LX2/F0;->J:LY2/h;

    iget-object v2, p0, LX2/F0;->K:LX2/T;

    iget-object v3, p0, LX2/F0;->L:LK4/e;

    iget-object v4, p0, LX2/F0;->M:LK4/a;

    iget-object v5, p0, LX2/F0;->N:LK4/a;

    invoke-static/range {v0 .. v9}, LX2/r1;->d(ILY2/h;LX2/T;LK4/e;LK4/a;LK4/a;FLH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
