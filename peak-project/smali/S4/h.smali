.class public final synthetic LS4/h;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final I:LS4/h;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v6, LS4/h;

    const-string v4, "next()Lkotlin/text/MatchResult;"

    const/4 v5, 0x0

    const/4 v1, 0x1

    const-class v2, LS4/f;

    const-string v3, "next"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/i;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v6, LS4/h;->I:LS4/h;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, LS4/f;

    const-string v0, "p0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, LS4/f;->b()LS4/f;

    move-result-object p1

    return-object p1
.end method
