.class public final LV2/J0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Landroid/content/Context;

.field public final synthetic N:LV2/T0;


# direct methods
.method public constructor <init>(Landroid/content/Context;LV2/T0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/J0;->M:Landroid/content/Context;

    iput-object p2, p0, LV2/J0;->N:LV2/T0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LV2/J0;

    iget-object v0, p0, LV2/J0;->M:Landroid/content/Context;

    iget-object v1, p0, LV2/J0;->N:LV2/T0;

    invoke-direct {p2, v0, v1, p1}, LV2/J0;-><init>(Landroid/content/Context;LV2/T0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV2/J0;->N:LV2/T0;

    iget-object p1, p1, LV2/T0;->a:Ljava/lang/String;

    const-string v0, "/rest/v1/support_messages?id=eq."

    const-string v1, "context"

    iget-object v3, p0, LV2/J0;->M:Landroid/content/Context;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "id"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start_0
    new-instance v8, LP4/e;

    const/16 v2, 0xc8

    const/16 v4, 0x12b

    const/4 v9, 0x1

    invoke-direct {v8, v2, v4, v9}, LP4/c;-><init>(III)V

    sget-object v2, LJ2/a;->a:LJ2/a;

    const-string v4, "PATCH"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "status"

    const-string v6, "closed"

    invoke-virtual {p1, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "return=minimal"

    invoke-virtual/range {v2 .. v7}, LJ2/a;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lx4/f;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p1, Lx4/f;->I:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v8, p1}, LP4/e;->e(I)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    move v1, v9

    :catch_0
    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/J0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/J0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/J0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
