.class public final Ll0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lm0/e;


# instance fields
.field public final I:J

.field public final synthetic J:Ll0/f;


# direct methods
.method public constructor <init>(Ll0/f;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll0/d;->J:Ll0/f;

    iput-wide p2, p0, Ll0/d;->I:J

    return-void
.end method


# virtual methods
.method public final N0()Li0/c;
    .locals 1

    iget-object v0, p0, Ll0/d;->J:Ll0/f;

    invoke-static {v0}, LP3/S;->a(Lg1/m;)Li0/c;

    move-result-object v0

    return-object v0
.end method

.method public final T0(Le1/v;)LN0/c;
    .locals 4

    invoke-virtual {p0, p1}, Ll0/d;->d0(Le1/v;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object p1

    return-object p1
.end method

.method public final d0(Le1/v;)J
    .locals 3

    iget-object v0, p0, Ll0/d;->J:Ll0/f;

    iget-object v0, v0, Ll0/f;->Z:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    if-eqz v0, :cond_0

    iget-wide v1, p0, Ll0/d;->I:J

    invoke-interface {p1, v0, v1, v2}, Le1/v;->n0(Le1/v;J)J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-string p1, "Tried to open context menu before the anchor was placed."

    invoke-static {p1}, LX/a;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method
