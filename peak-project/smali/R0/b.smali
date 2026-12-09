.class public final LR0/b;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final J:LR0/b;

.field public static final K:LR0/b;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, LR0/b;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LR0/b;-><init>(II)V

    sput-object v0, LR0/b;->J:LR0/b;

    new-instance v0, LR0/b;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, LR0/b;-><init>(II)V

    sput-object v0, LR0/b;->K:LR0/b;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, LR0/b;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LR0/b;->I:I

    packed-switch v0, :pswitch_data_0

    move-object v1, p1

    check-cast v1, LQ0/d;

    sget-wide v2, LO0/u;->f:J

    const/4 v8, 0x0

    const/16 v9, 0x7e

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    invoke-static/range {v1 .. v9}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LQ0/d;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
