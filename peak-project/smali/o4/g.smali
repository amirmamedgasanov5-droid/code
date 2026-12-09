.class public final Lo4/g;
.super LG0/a;
.source "SourceFile"


# instance fields
.field public final J:Li4/g;


# direct methods
.method public constructor <init>(Li4/g;)V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, v0}, LG0/a;-><init>(I)V

    iput-object p1, p0, Lo4/g;->J:Li4/g;

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, Lm4/f;

    check-cast p1, Lp4/a;

    invoke-virtual {p1}, Lp4/a;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/Y7;->a(Ljava/lang/String;)LP3/V7;

    move-result-object v0

    new-instance v1, Lo4/a;

    iget-object v2, p0, Lo4/g;->J:Li4/g;

    invoke-virtual {v2}, Li4/g;->b()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lr3/e;->b:Lr3/e;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v3, Lr3/f;->e:I

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const-string v5, "com.google.android.gms"

    invoke-virtual {v4, v5, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    iget v3, v3, Landroid/content/pm/PackageInfo;->versionCode:I

    goto :goto_0

    :catch_0
    const-string v4, "GooglePlayServicesUtil"

    const-string v5, "Google Play services is missing."

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const v4, 0xc337960

    if-ge v3, v4, :cond_1

    invoke-virtual {p1}, Lp4/a;->a()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    new-instance v3, LD/j;

    invoke-direct {v3, v2}, LD/j;-><init>(Landroid/content/Context;)V

    goto :goto_2

    :cond_1
    :goto_1
    new-instance v3, Lo4/b;

    invoke-direct {v3, v2, p1, v0}, Lo4/b;-><init>(Landroid/content/Context;Lp4/a;LP3/V7;)V

    :goto_2
    invoke-direct {v1, v0, v3, p1}, Lo4/a;-><init>(LP3/V7;Lo4/d;Lp4/a;)V

    return-object v1
.end method
