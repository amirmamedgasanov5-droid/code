.class public final synthetic LV2/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ZII)V
    .locals 0

    .line 1
    iput p4, p0, LV2/i;->I:I

    iput-object p1, p0, LV2/i;->L:Ljava/lang/Object;

    iput-boolean p2, p0, LV2/i;->J:Z

    iput p3, p0, LV2/i;->K:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ZLK4/a;I)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LV2/i;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LV2/i;->J:Z

    iput-object p2, p0, LV2/i;->L:Ljava/lang/Object;

    iput p3, p0, LV2/i;->K:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LV2/i;->I:I

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p2, p0, LV2/i;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LV2/i;->L:Ljava/lang/Object;

    check-cast v0, Lq0/Z;

    iget-boolean v1, p0, LV2/i;->J:Z

    invoke-static {v0, v1, p1, p2}, Lf0/O;->f(Lq0/Z;ZLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LV2/i;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-object v0, p0, LV2/i;->L:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-boolean v1, p0, LV2/i;->J:Z

    invoke-static {v0, v1, p1, p2}, LX2/r1;->e(Ljava/lang/String;ZLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, LV2/i;->K:I

    or-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Lv0/b;->B(I)I

    move-result p2

    iget-boolean v0, p0, LV2/i;->J:Z

    iget-object v1, p0, LV2/i;->L:Ljava/lang/Object;

    check-cast v1, LK4/a;

    invoke-static {v0, v1, p1, p2}, LV2/H;->d(ZLK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
