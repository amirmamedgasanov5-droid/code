.class public final synthetic LV2/Y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LV2/h0;

.field public final synthetic J:LT/H0;

.field public final synthetic K:LK4/a;

.field public final synthetic L:LK4/a;

.field public final synthetic M:LK4/a;

.field public final synthetic N:LK4/a;

.field public final synthetic O:LK4/a;

.field public final synthetic P:LK4/a;

.field public final synthetic Q:LK4/a;

.field public final synthetic R:LK4/a;

.field public final synthetic S:LK4/a;

.field public final synthetic T:I

.field public final synthetic U:I


# direct methods
.method public synthetic constructor <init>(LV2/h0;LT/H0;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/Y;->I:LV2/h0;

    iput-object p2, p0, LV2/Y;->J:LT/H0;

    iput-object p3, p0, LV2/Y;->K:LK4/a;

    iput-object p4, p0, LV2/Y;->L:LK4/a;

    iput-object p5, p0, LV2/Y;->M:LK4/a;

    iput-object p6, p0, LV2/Y;->N:LK4/a;

    iput-object p7, p0, LV2/Y;->O:LK4/a;

    iput-object p8, p0, LV2/Y;->P:LK4/a;

    iput-object p9, p0, LV2/Y;->Q:LK4/a;

    iput-object p10, p0, LV2/Y;->R:LK4/a;

    iput-object p11, p0, LV2/Y;->S:LK4/a;

    iput p12, p0, LV2/Y;->T:I

    iput p13, p0, LV2/Y;->U:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    move-object/from16 v12, p1

    check-cast v12, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, LV2/Y;->T:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v13

    iget v1, v0, LV2/Y;->U:I

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v14

    iget-object v1, v0, LV2/Y;->I:LV2/h0;

    iget-object v10, v0, LV2/Y;->R:LK4/a;

    iget-object v11, v0, LV2/Y;->S:LK4/a;

    iget-object v2, v0, LV2/Y;->J:LT/H0;

    iget-object v3, v0, LV2/Y;->K:LK4/a;

    iget-object v4, v0, LV2/Y;->L:LK4/a;

    iget-object v5, v0, LV2/Y;->M:LK4/a;

    iget-object v6, v0, LV2/Y;->N:LK4/a;

    iget-object v7, v0, LV2/Y;->O:LK4/a;

    iget-object v8, v0, LV2/Y;->P:LK4/a;

    iget-object v9, v0, LV2/Y;->Q:LK4/a;

    invoke-static/range {v1 .. v14}, LV2/g0;->c(LV2/h0;LT/H0;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;Lv0/r;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
