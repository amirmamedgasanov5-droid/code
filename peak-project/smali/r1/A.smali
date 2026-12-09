.class public final Lr1/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final I:Lr1/A;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lr1/A;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr1/A;->I:Lr1/A;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-wide v0, LO0/u;->g:J

    new-instance p1, LO0/u;

    invoke-direct {p1, v0, v1}, LO0/u;-><init>(J)V

    goto :goto_0

    :cond_0
    const-string v0, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, LO0/q;->c(I)J

    move-result-wide v0

    new-instance p1, LO0/u;

    invoke-direct {p1, v0, v1}, LO0/u;-><init>(J)V

    :goto_0
    return-object p1
.end method
