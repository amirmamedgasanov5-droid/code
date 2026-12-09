.class public final synthetic LV2/U;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:Z

.field public final synthetic K:LJ2/g;

.field public final synthetic L:Ljava/lang/String;

.field public final synthetic M:LV2/h0;

.field public final synthetic N:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(ZZLJ2/g;Ljava/lang/String;LV2/h0;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LV2/U;->I:Z

    iput-boolean p2, p0, LV2/U;->J:Z

    iput-object p3, p0, LV2/U;->K:LJ2/g;

    iput-object p4, p0, LV2/U;->L:Ljava/lang/String;

    iput-object p5, p0, LV2/U;->M:LV2/h0;

    iput-object p6, p0, LV2/U;->N:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget-boolean v0, p0, LV2/U;->I:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean v0, p0, LV2/U;->J:Z

    iget-object v1, p0, LV2/U;->K:LJ2/g;

    iget-object v2, p0, LV2/U;->L:Ljava/lang/String;

    iget-object v3, p0, LV2/U;->M:LV2/h0;

    if-eqz v0, :cond_1

    iget-object v0, v3, LV2/h0;->f:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, LJ2/g;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, v3, LV2/h0;->e:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, LJ2/g;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v1}, LJ2/g;->g()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v3, LV2/h0;->e:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x0

    iget-object v1, v1, LJ2/g;->b:Landroid/content/SharedPreferences;

    const-string v2, "username"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, ""

    :cond_2
    iget-object v1, v3, LV2/h0;->f:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, LV2/h0;->a(I)V

    sget-object v0, LJ2/a;->a:LJ2/a;

    iget-object v0, p0, LV2/U;->N:Landroid/content/Context;

    invoke-static {v0}, LJ2/a;->j(Landroid/content/Context;)V

    :goto_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
