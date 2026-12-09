.class public final synthetic LV2/k0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:J

.field public final synthetic K:F

.field public final synthetic L:LH0/q;

.field public final synthetic M:J

.field public final synthetic N:Lv1/y;

.field public final synthetic O:LC1/k;

.field public final synthetic P:LC1/l;

.field public final synthetic Q:Z

.field public final synthetic R:I

.field public final synthetic S:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/k0;->I:Ljava/lang/String;

    iput-wide p2, p0, LV2/k0;->J:J

    iput p4, p0, LV2/k0;->K:F

    iput-object p5, p0, LV2/k0;->L:LH0/q;

    iput-wide p6, p0, LV2/k0;->M:J

    iput-object p8, p0, LV2/k0;->N:Lv1/y;

    iput-object p9, p0, LV2/k0;->O:LC1/k;

    iput-object p10, p0, LV2/k0;->P:LC1/l;

    iput-boolean p11, p0, LV2/k0;->Q:Z

    iput p12, p0, LV2/k0;->R:I

    iput p13, p0, LV2/k0;->S:I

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

    iget v1, v0, LV2/k0;->R:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v13

    iget-boolean v11, v0, LV2/k0;->Q:Z

    iget v14, v0, LV2/k0;->S:I

    iget-object v1, v0, LV2/k0;->I:Ljava/lang/String;

    iget-wide v2, v0, LV2/k0;->J:J

    iget v4, v0, LV2/k0;->K:F

    iget-object v5, v0, LV2/k0;->L:LH0/q;

    iget-wide v6, v0, LV2/k0;->M:J

    iget-object v8, v0, LV2/k0;->N:Lv1/y;

    iget-object v9, v0, LV2/k0;->O:LC1/k;

    iget-object v10, v0, LV2/k0;->P:LC1/l;

    invoke-static/range {v1 .. v14}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
