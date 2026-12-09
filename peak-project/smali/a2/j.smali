.class public interface abstract La2/j;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Landroid/content/Context;La2/q;LQ2/a;)Ljava/lang/Object;
    .locals 8

    new-instance v0, LU4/g;

    invoke-static {p2}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p2

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v0}, LU4/g;->p()V

    new-instance v5, Landroid/os/CancellationSignal;

    invoke-direct {v5}, Landroid/os/CancellationSignal;-><init>()V

    new-instance p2, La2/i;

    const/4 v1, 0x0

    invoke-direct {p2, v5, v1}, La2/i;-><init>(Landroid/os/CancellationSignal;I)V

    invoke-virtual {v0, p2}, LU4/g;->s(LK4/c;)V

    new-instance v7, LV2/x0;

    invoke-direct {v7, v0}, LV2/x0;-><init>(LU4/g;)V

    new-instance v6, La2/h;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    const-string p2, "context"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Lr3/g;

    const/4 v1, 0x2

    invoke-direct {p2, p0, v1}, Lr3/g;-><init>(Landroid/content/Context;I)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    const/4 v3, 0x0

    if-lt v1, v2, :cond_2

    new-instance v1, La2/o;

    invoke-direct {v1, p0}, La2/o;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, La2/o;->isAvailableOnDevice()Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v3, v1

    :cond_0
    if-nez v3, :cond_1

    invoke-virtual {p2}, Lr3/g;->c()La2/m;

    move-result-object p2

    :goto_0
    move-object v2, p2

    goto :goto_1

    :cond_1
    move-object v2, v3

    goto :goto_1

    :cond_2
    const/16 v2, 0x21

    if-gt v1, v2, :cond_1

    invoke-virtual {p2}, Lr3/g;->c()La2/m;

    move-result-object p2

    goto :goto_0

    :goto_1
    if-nez v2, :cond_3

    new-instance p0, Lb2/d;

    const-string p1, "androidx.credentials.TYPE_GET_CREDENTIAL_PROVIDER_CONFIGURATION_EXCEPTION"

    const-string p2, "getCredentialAsync no provider dependencies found - please ensure the desired provider dependencies are added"

    invoke-direct {p0, p2, p1}, Lb2/e;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    invoke-virtual {v7, p0}, LV2/x0;->a(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    move-object v3, p0

    move-object v4, p1

    invoke-interface/range {v2 .. v7}, La2/m;->onGetCredential(Landroid/content/Context;La2/q;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;La2/k;)V

    :goto_2
    invoke-virtual {v0}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
