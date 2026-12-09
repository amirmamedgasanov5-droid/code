.class public final LT/z;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/B0;


# instance fields
.field public Y:LT/v;

.field public Z:F

.field public a0:LO0/S;

.field public b0:LO0/P;

.field public final c0:LL0/d;


# direct methods
.method public constructor <init>(FLO0/S;LO0/P;)V
    .locals 0

    invoke-direct {p0}, Lg1/n;-><init>()V

    iput p1, p0, LT/z;->Z:F

    iput-object p2, p0, LT/z;->a0:LO0/S;

    iput-object p3, p0, LT/z;->b0:LO0/P;

    new-instance p1, LE0/e;

    const/4 p2, 0x6

    invoke-direct {p1, p2, p0}, LE0/e;-><init>(ILjava/lang/Object;)V

    new-instance p2, LL0/d;

    new-instance p3, LL0/e;

    invoke-direct {p3}, LL0/e;-><init>()V

    invoke-direct {p2, p3, p1}, LL0/d;-><init>(LL0/e;LK4/c;)V

    invoke-virtual {p0, p2}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    iput-object p2, p0, LT/z;->c0:LL0/d;

    return-void
.end method


# virtual methods
.method public final B()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final O(Lo1/j;)V
    .locals 0

    return-void
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
