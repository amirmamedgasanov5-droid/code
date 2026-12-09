.class public final synthetic Lc5/g;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# static fields
.field public static final I:Lc5/g;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v6, Lc5/g;

    const-string v4, "createSegment(JLkotlinx/coroutines/sync/SemaphoreSegment;)Lkotlinx/coroutines/sync/SemaphoreSegment;"

    const/4 v5, 0x1

    const/4 v1, 0x2

    const-class v2, Lc5/i;

    const-string v3, "createSegment"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v6, Lc5/g;->I:Lc5/g;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    check-cast p2, Lc5/j;

    sget p1, Lc5/i;->a:I

    new-instance p1, Lc5/j;

    const/4 v2, 0x0

    invoke-direct {p1, v0, v1, p2, v2}, Lc5/j;-><init>(JLc5/j;I)V

    return-object p1
.end method
