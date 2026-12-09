.class public final LG1/l;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# static fields
.field public static final J:LG1/l;

.field public static final K:LG1/l;

.field public static final L:LG1/l;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, LG1/l;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LG1/l;-><init>(II)V

    sput-object v0, LG1/l;->J:LG1/l;

    new-instance v0, LG1/l;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, LG1/l;-><init>(II)V

    sput-object v0, LG1/l;->K:LG1/l;

    new-instance v0, LG1/l;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, LG1/l;-><init>(II)V

    sput-object v0, LG1/l;->L:LG1/l;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, LG1/l;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, LG1/l;->I:I

    packed-switch v0, :pswitch_data_0

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
