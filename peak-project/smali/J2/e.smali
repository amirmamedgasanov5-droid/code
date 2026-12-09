.class public final LJ2/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LJ2/e;

.field public static final b:Lv0/g0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LJ2/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LJ2/e;->a:LJ2/e;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    sput-object v0, LJ2/e;->b:Lv0/g0;

    return-void
.end method

.method public static a(F)F
    .locals 1

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x400d1889

    mul-float/2addr p0, v0

    :cond_0
    return p0
.end method

.method public static b(F)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, LJ2/e;->a(F)F

    move-result p0

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, LM4/a;->f(F)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v0

    float-to-int v0, p0

    int-to-float v1, v0

    cmpg-float v1, p0, v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.1f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static c()Ljava/lang/String;
    .locals 1

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "lb"

    goto :goto_0

    :cond_0
    const-string v0, "kg"

    :goto_0
    return-object v0
.end method

.method public static d()Z
    .locals 1

    sget-object v0, LJ2/e;->b:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static e(Landroid/content/Context;Z)V
    .locals 2

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sget-object v1, LJ2/e;->b:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "user"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "getSharedPreferences(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p1, :cond_0

    const-string p1, "lb"

    goto :goto_0

    :cond_0
    const-string p1, "kg"

    :goto_0
    const-string v0, "unit"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static f(F)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, LJ2/e;->b(F)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, LJ2/e;->c()Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-static {p0, v1, v0}, LA/f;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(F)F
    .locals 1

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x400d1889

    div-float/2addr p0, v0

    :cond_0
    return p0
.end method
