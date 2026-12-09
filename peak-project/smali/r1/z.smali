.class public final Lr1/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# static fields
.field public static final I:Lr1/z;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lr1/z;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr1/z;->I:Lr1/z;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, LE0/c;

    check-cast p2, LO0/u;

    iget-wide p1, p2, LO0/u;->a:J

    const-wide/16 v0, 0x10

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, LO0/q;->J(J)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_0
    return-object p1
.end method
