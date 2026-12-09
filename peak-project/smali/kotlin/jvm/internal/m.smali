.class public final Lkotlin/jvm/internal/m;
.super Lkotlin/jvm/internal/p;
.source "SourceFile"

# interfaces
.implements LQ4/f;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    sget-object v1, Lkotlin/jvm/internal/c;->NO_RECEIVER:Ljava/lang/Object;

    const-class v2, Lo1/v;

    const/4 v5, 0x1

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/p;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 1

    invoke-virtual {p0}, Lkotlin/jvm/internal/p;->a()LQ4/h;

    move-result-object v0

    check-cast v0, LQ4/f;

    check-cast v0, Lkotlin/jvm/internal/m;

    invoke-virtual {v0}, Lkotlin/jvm/internal/m;->b()V

    return-void
.end method

.method public final computeReflected()LQ4/b;
    .locals 1

    sget-object v0, Lkotlin/jvm/internal/v;->a:Lkotlin/jvm/internal/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lkotlin/jvm/internal/m;->b()V

    const/4 p1, 0x0

    throw p1
.end method
