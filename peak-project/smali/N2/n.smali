.class public abstract LN2/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/c0;

.field public static final b:Lv0/c0;

.field public static final c:Lv0/g0;

.field public static final d:Lv0/g0;

.field public static final e:Lv0/c0;

.field public static final f:Lv0/c0;

.field public static final g:Lv0/c0;

.field public static final h:Lv0/c0;

.field public static final i:Lv0/c0;

.field public static final j:Lv0/c0;

.field public static final k:Lv0/g0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lv0/c0;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {v0, v1}, Lv0/c0;-><init>(F)V

    sput-object v0, LN2/n;->a:Lv0/c0;

    new-instance v0, Lv0/c0;

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-direct {v0, v1}, Lv0/c0;-><init>(F)V

    sput-object v0, LN2/n;->b:Lv0/c0;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    sput-object v1, LN2/n;->c:Lv0/g0;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    sput-object v1, LN2/n;->d:Lv0/g0;

    new-instance v1, Lv0/c0;

    const v2, 0x3d23d70a    # 0.04f

    invoke-direct {v1, v2}, Lv0/c0;-><init>(F)V

    sput-object v1, LN2/n;->e:Lv0/c0;

    new-instance v1, Lv0/c0;

    const v2, 0x3ec28f5c    # 0.38f

    invoke-direct {v1, v2}, Lv0/c0;-><init>(F)V

    sput-object v1, LN2/n;->f:Lv0/c0;

    new-instance v1, Lv0/c0;

    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {v1, v2}, Lv0/c0;-><init>(F)V

    sput-object v1, LN2/n;->g:Lv0/c0;

    new-instance v1, Lv0/c0;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v1, v2}, Lv0/c0;-><init>(F)V

    sput-object v1, LN2/n;->h:Lv0/c0;

    new-instance v1, Lv0/c0;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {v1, v2}, Lv0/c0;-><init>(F)V

    sput-object v1, LN2/n;->i:Lv0/c0;

    new-instance v1, Lv0/c0;

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v2}, Lv0/c0;-><init>(F)V

    sput-object v1, LN2/n;->j:Lv0/c0;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    sput-object v0, LN2/n;->k:Lv0/g0;

    return-void
.end method

.method public static a(F)Ljava/lang/String;
    .locals 2

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.0f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(F)Ljava/lang/String;
    .locals 2

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.2f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c()Z
    .locals 1

    sget-object v0, LN2/n;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static d()Z
    .locals 1

    sget-object v0, LN2/n;->c:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static e()Z
    .locals 1

    sget-object v0, LN2/n;->k:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static f(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "glass_params"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sget-object v0, LN2/n;->a:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const-string v2, "lensH"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {v0, v1}, Lv0/c0;->i(F)V

    sget-object v0, LN2/n;->b:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const-string v2, "lensAmt"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {v0, v1}, Lv0/c0;->i(F)V

    const-string v0, "depth"

    invoke-static {}, LN2/n;->d()Z

    move-result v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sget-object v1, LN2/n;->c:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const-string v0, "chroma"

    invoke-static {}, LN2/n;->c()Z

    move-result v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sget-object v1, LN2/n;->d:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, LN2/n;->e:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const-string v2, "lensTint"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {v0, v1}, Lv0/c0;->i(F)V

    sget-object v0, LN2/n;->f:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const-string v2, "grow"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {v0, v1}, Lv0/c0;->i(F)V

    sget-object v0, LN2/n;->g:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const-string v2, "capBlur"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {v0, v1}, Lv0/c0;->i(F)V

    sget-object v0, LN2/n;->h:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const-string v2, "capLensH"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {v0, v1}, Lv0/c0;->i(F)V

    sget-object v0, LN2/n;->i:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const-string v2, "capLensAmt"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {v0, v1}, Lv0/c0;->i(F)V

    sget-object v0, LN2/n;->j:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v1

    const-string v2, "capFill"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {v0, v1}, Lv0/c0;->i(F)V

    const-string v0, "vibrancy"

    invoke-static {}, LN2/n;->e()Z

    move-result v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sget-object v0, LN2/n;->k:Lv0/g0;

    invoke-virtual {v0, p0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public static g(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "glass_params"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "getSharedPreferences(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object v0, LN2/n;->a:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const-string v1, "lensH"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    sget-object v0, LN2/n;->b:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const-string v1, "lensAmt"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    invoke-static {}, LN2/n;->d()Z

    move-result v0

    const-string v1, "depth"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-static {}, LN2/n;->c()Z

    move-result v0

    const-string v1, "chroma"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    sget-object v0, LN2/n;->e:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const-string v1, "lensTint"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    sget-object v0, LN2/n;->f:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const-string v1, "grow"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    sget-object v0, LN2/n;->g:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const-string v1, "capBlur"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    sget-object v0, LN2/n;->h:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const-string v1, "capLensH"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    sget-object v0, LN2/n;->i:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const-string v1, "capLensAmt"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    sget-object v0, LN2/n;->j:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    const-string v1, "capFill"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    invoke-static {}, LN2/n;->e()Z

    move-result v0

    const-string v1, "vibrancy"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
