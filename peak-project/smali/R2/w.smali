.class public final LR2/w;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic M:Landroid/content/Context;

.field public final synthetic N:LQ2/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;LQ2/e;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR2/w;->M:Landroid/content/Context;

    iput-object p2, p0, LR2/w;->N:LQ2/e;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LR2/w;

    iget-object v0, p0, LR2/w;->M:Landroid/content/Context;

    iget-object v1, p0, LR2/w;->N:LQ2/e;

    invoke-direct {p2, v0, v1, p1}, LR2/w;-><init>(Landroid/content/Context;LQ2/e;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, LJ2/a;->a:LJ2/a;

    iget-object v0, p0, LR2/w;->M:Landroid/content/Context;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v1, p0, LR2/w;->N:LQ2/e;

    iget-object v1, v1, LQ2/e;->a:LQ2/g;

    iget-object v2, v1, LQ2/g;->a:Ljava/lang/String;

    iget-object v3, v1, LQ2/g;->e:Ljava/lang/String;

    iget-object v1, v1, LQ2/g;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, v2, v3, v1}, LJ2/a;->h(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0}, LJ2/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Ly4/t;->I:Ly4/t;

    const-string v1, "GET"

    const-string v3, "/rest/v1/user_data?select=profile"

    invoke-static {v1, v3, v2, p1, v0}, LJ2/a;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lx4/f;

    move-result-object p1

    iget-object v0, p1, Lx4/f;->I:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object p1, p1, Lx4/f;->J:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    const/16 v1, 0xc8

    if-gt v1, v0, :cond_1

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_1

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_1

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "profile"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v0, "username"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "optString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    move-object v2, p1

    :cond_1
    :goto_0
    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR2/w;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR2/w;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR2/w;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
