.class public final Lx2/b;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final J:Lx2/b;

.field public static final K:Lx2/b;

.field public static final L:Lx2/b;

.field public static final M:Lx2/b;

.field public static final N:Lx2/b;

.field public static final O:Lx2/b;

.field public static final P:Lx2/b;

.field public static final Q:Lx2/b;

.field public static final R:Lx2/b;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->J:Lx2/b;

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->K:Lx2/b;

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->L:Lx2/b;

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->M:Lx2/b;

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->N:Lx2/b;

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->O:Lx2/b;

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->P:Lx2/b;

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->Q:Lx2/b;

    new-instance v0, Lx2/b;

    const/4 v1, 0x1

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lx2/b;-><init>(II)V

    sput-object v0, Lx2/b;->R:Lx2/b;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, Lx2/b;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lx2/b;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lx2/G;

    const-string v0, "$this$navOptions"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p1, Lx2/G;->b:Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lx2/w;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lx2/z;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Lx2/z;

    iget v0, p1, Lx2/z;->S:I

    const/4 v2, 0x0

    invoke-virtual {p1, v0, p1, v2, v1}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v1

    :cond_0
    return-object v1

    :pswitch_1
    check-cast p1, Lx2/w;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lx2/w;->J:Lx2/z;

    return-object p1

    :pswitch_2
    check-cast p1, Lx2/w;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p1, Lx2/w;->N:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_3
    check-cast p1, Lx2/w;

    const-string v0, "destination"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lx2/w;->J:Lx2/z;

    if-eqz v0, :cond_1

    iget v1, v0, Lx2/z;->S:I

    iget p1, p1, Lx2/w;->N:I

    if-ne v1, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0

    :pswitch_4
    check-cast p1, Lx2/w;

    const-string v0, "destination"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lx2/w;->J:Lx2/z;

    if-eqz v0, :cond_2

    iget v1, v0, Lx2/z;->S:I

    iget p1, p1, Lx2/w;->N:I

    if-ne v1, p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    return-object v0

    :pswitch_5
    check-cast p1, Lx2/G;

    const-string v0, "$this$navOptions"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p1, Lx2/G;->c:Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_6
    check-cast p1, Landroid/content/Context;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_3

    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    return-object p1

    :pswitch_7
    check-cast p1, Landroid/content/Context;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_4

    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_3

    :cond_4
    const/4 p1, 0x0

    :goto_3
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
