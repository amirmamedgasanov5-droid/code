.class public final LV/S0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/z0;


# instance fields
.field public final synthetic a:LV/X0;

.field public final synthetic b:LV/U0;


# direct methods
.method public constructor <init>(LV/X0;LV/U0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV/S0;->a:LV/X0;

    iput-object p2, p0, LV/S0;->b:LV/U0;

    return-void
.end method


# virtual methods
.method public final a(F)F
    .locals 4

    iget-object v0, p0, LV/S0;->a:LV/X0;

    iget-object v1, v0, LV/X0;->h:LA2/e;

    invoke-virtual {v1}, LA2/e;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    :goto_0
    invoke-virtual {v0, p1}, LV/X0;->h(F)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, LV/X0;->e(J)J

    move-result-wide v1

    const/4 p1, 0x2

    iget-object v3, p0, LV/S0;->b:LV/U0;

    invoke-virtual {v3, p1, v1, v2}, LV/U0;->a(IJ)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, LV/X0;->g(J)F

    move-result p1

    invoke-virtual {v0, p1}, LV/X0;->d(F)F

    move-result p1

    return p1

    :cond_1
    new-instance p1, LT/m0;

    const-string v0, "The fling animation was cancelled"

    const/4 v1, 0x1

    invoke-direct {p1, v1, v0}, LD0/l;-><init>(ILjava/lang/String;)V

    throw p1
.end method
