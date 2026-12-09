.class public final LT/O;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/G0;


# static fields
.field public static final X:LT/r0;


# instance fields
.field public W:LE0/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LT/r0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LT/O;->X:LT/r0;

    return-void
.end method


# virtual methods
.method public final Q()Ljava/lang/Object;
    .locals 1

    sget-object v0, LT/O;->X:LT/r0;

    return-object v0
.end method

.method public final k1(Le1/v;)V
    .locals 1

    iget-object v0, p0, LT/O;->W:LE0/e;

    invoke-virtual {v0, p1}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v0

    check-cast v0, LT/O;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LT/O;->k1(Le1/v;)V

    :cond_0
    return-void
.end method
