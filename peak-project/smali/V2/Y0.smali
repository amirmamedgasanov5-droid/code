.class public final synthetic LV2/Y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:Z

.field public final synthetic L:LK4/c;

.field public final synthetic M:I

.field public final synthetic N:I

.field public final synthetic O:Ljava/lang/Object;

.field public final synthetic P:Ljava/lang/Object;

.field public final synthetic Q:Ljava/lang/Object;

.field public final synthetic R:Ljava/lang/Object;

.field public final synthetic S:Ljava/lang/Object;

.field public final synthetic T:Ljava/lang/Object;

.field public final synthetic U:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LH0/q;La0/s;LY/b0;ZLY/h;LH0/f;LV/n;ZLT/r;LK4/c;II)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LV2/Y0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/Y0;->O:Ljava/lang/Object;

    iput-object p2, p0, LV2/Y0;->P:Ljava/lang/Object;

    iput-object p3, p0, LV2/Y0;->Q:Ljava/lang/Object;

    iput-boolean p4, p0, LV2/Y0;->J:Z

    iput-object p5, p0, LV2/Y0;->R:Ljava/lang/Object;

    iput-object p6, p0, LV2/Y0;->S:Ljava/lang/Object;

    iput-object p7, p0, LV2/Y0;->T:Ljava/lang/Object;

    iput-boolean p8, p0, LV2/Y0;->K:Z

    iput-object p9, p0, LV2/Y0;->U:Ljava/lang/Object;

    iput-object p10, p0, LV2/Y0;->L:LK4/c;

    iput p11, p0, LV2/Y0;->M:I

    iput p12, p0, LV2/Y0;->N:I

    return-void
.end method

.method public synthetic constructor <init>(LK4/c;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ZLK4/a;LK4/a;Ljava/lang/String;ZII)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LV2/Y0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/Y0;->L:LK4/c;

    iput-object p2, p0, LV2/Y0;->O:Ljava/lang/Object;

    iput-object p3, p0, LV2/Y0;->S:Ljava/lang/Object;

    iput-object p4, p0, LV2/Y0;->P:Ljava/lang/Object;

    iput-object p5, p0, LV2/Y0;->Q:Ljava/lang/Object;

    iput-boolean p6, p0, LV2/Y0;->J:Z

    iput-object p7, p0, LV2/Y0;->T:Ljava/lang/Object;

    iput-object p8, p0, LV2/Y0;->U:Ljava/lang/Object;

    iput-object p9, p0, LV2/Y0;->R:Ljava/lang/Object;

    iput-boolean p10, p0, LV2/Y0;->K:Z

    iput p11, p0, LV2/Y0;->M:I

    iput p12, p0, LV2/Y0;->N:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    iget v1, v0, LV2/Y0;->I:I

    move-object/from16 v12, p1

    check-cast v12, Lv0/r;

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, LV2/Y0;->M:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v13

    iget-object v11, v0, LV2/Y0;->L:LK4/c;

    iget v14, v0, LV2/Y0;->N:I

    iget-object v1, v0, LV2/Y0;->O:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, LH0/q;

    iget-object v1, v0, LV2/Y0;->P:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, La0/s;

    iget-object v1, v0, LV2/Y0;->Q:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, LY/b0;

    iget-boolean v5, v0, LV2/Y0;->J:Z

    iget-object v1, v0, LV2/Y0;->R:Ljava/lang/Object;

    move-object v6, v1

    check-cast v6, LY/h;

    iget-object v1, v0, LV2/Y0;->S:Ljava/lang/Object;

    move-object v7, v1

    check-cast v7, LH0/f;

    iget-object v1, v0, LV2/Y0;->T:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, LV/n;

    iget-boolean v9, v0, LV2/Y0;->K:Z

    iget-object v1, v0, LV2/Y0;->U:Ljava/lang/Object;

    move-object v10, v1

    check-cast v10, LT/r;

    invoke-static/range {v2 .. v14}, LO3/n4;->a(LH0/q;La0/s;LY/b0;ZLY/h;LH0/f;LV/n;ZLT/r;LK4/c;Lv0/r;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, LV2/Y0;->M:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lv0/b;->B(I)I

    move-result v13

    iget-object v1, v0, LV2/Y0;->P:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    iget-object v1, v0, LV2/Y0;->Q:Ljava/lang/Object;

    move-object v6, v1

    check-cast v6, Ljava/lang/String;

    iget-boolean v11, v0, LV2/Y0;->K:Z

    iget v14, v0, LV2/Y0;->N:I

    iget-object v2, v0, LV2/Y0;->L:LK4/c;

    iget-object v1, v0, LV2/Y0;->O:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    iget-object v1, v0, LV2/Y0;->S:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Ljava/lang/Float;

    iget-boolean v7, v0, LV2/Y0;->J:Z

    iget-object v1, v0, LV2/Y0;->T:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, LK4/a;

    iget-object v1, v0, LV2/Y0;->U:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, LK4/a;

    iget-object v1, v0, LV2/Y0;->R:Ljava/lang/Object;

    move-object v10, v1

    check-cast v10, Ljava/lang/String;

    invoke-static/range {v2 .. v14}, LV2/s1;->e(LK4/c;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ZLK4/a;LK4/a;Ljava/lang/String;ZLv0/r;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
