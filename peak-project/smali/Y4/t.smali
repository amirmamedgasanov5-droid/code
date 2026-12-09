.class public final synthetic LY4/t;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/f;


# static fields
.field public static final I:LY4/t;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v6, LY4/t;

    const-string v4, "emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"

    const/4 v5, 0x0

    const/4 v1, 0x3

    const-class v2, LX4/f;

    const-string v3, "emit"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v6, LY4/t;->I:LY4/t;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LX4/f;

    check-cast p3, LB4/d;

    invoke-interface {p1, p2, p3}, LX4/f;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
