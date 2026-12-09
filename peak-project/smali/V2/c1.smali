.class public final synthetic LV2/c1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:Z

.field public final synthetic L:LK4/a;

.field public final synthetic M:I

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZZLK4/a;I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LV2/c1;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/c1;->N:Ljava/lang/Object;

    iput-boolean p2, p0, LV2/c1;->J:Z

    iput-boolean p3, p0, LV2/c1;->K:Z

    iput-object p4, p0, LV2/c1;->L:LK4/a;

    iput p5, p0, LV2/c1;->M:I

    return-void
.end method

.method public synthetic constructor <init>(ZZLK4/a;LH0/q;I)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LV2/c1;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LV2/c1;->J:Z

    iput-boolean p2, p0, LV2/c1;->K:Z

    iput-object p3, p0, LV2/c1;->L:LK4/a;

    iput-object p4, p0, LV2/c1;->N:Ljava/lang/Object;

    iput p5, p0, LV2/c1;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LV2/c1;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LV2/c1;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-boolean v3, p0, LV2/c1;->K:Z

    iget-object v4, p0, LV2/c1;->L:LK4/a;

    iget-object p1, p0, LV2/c1;->N:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    iget-boolean v2, p0, LV2/c1;->J:Z

    invoke-static/range {v1 .. v6}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LV2/c1;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object v2, p0, LV2/c1;->L:LK4/a;

    iget-object p1, p0, LV2/c1;->N:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LH0/q;

    iget-boolean v0, p0, LV2/c1;->J:Z

    iget-boolean v1, p0, LV2/c1;->K:Z

    invoke-static/range {v0 .. v5}, LV2/s1;->c(ZZLK4/a;LH0/q;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
