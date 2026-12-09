.class public final Lc/b;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# static fields
.field public static final J:Lc/b;

.field public static final K:Lc/b;

.field public static final L:Lc/b;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Lc/b;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lc/b;-><init>(II)V

    sput-object v0, Lc/b;->J:Lc/b;

    new-instance v0, Lc/b;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lc/b;-><init>(II)V

    sput-object v0, Lc/b;->K:Lc/b;

    new-instance v0, Lc/b;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lc/b;-><init>(II)V

    sput-object v0, Lc/b;->L:Lc/b;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, Lc/b;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lc/b;->I:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    return-object v0

    :pswitch_0
    const/4 v0, 0x0

    return-object v0

    :pswitch_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
