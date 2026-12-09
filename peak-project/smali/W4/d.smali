.class public final synthetic LW4/d;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# static fields
.field public static final I:LW4/d;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v6, LW4/d;

    const-string v4, "createSegment(JLkotlinx/coroutines/channels/ChannelSegment;)Lkotlinx/coroutines/channels/ChannelSegment;"

    const/4 v5, 0x1

    const/4 v1, 0x2

    const-class v2, LW4/e;

    const-string v3, "createSegment"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v6, LW4/d;->I:LW4/d;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    move-object v3, p2

    check-cast v3, LW4/k;

    sget-object p1, LW4/e;->a:LW4/k;

    new-instance p1, LW4/k;

    iget-object v4, v3, LW4/k;->e:LW4/c;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v5, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, LW4/k;-><init>(JLW4/k;LW4/c;I)V

    return-object p1
.end method
