.class public final LQ2/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LQ2/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LQ2/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LQ2/b;->a:LQ2/b;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;LD4/c;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p2, LQ2/a;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LQ2/a;

    iget v1, v0, LQ2/a;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LQ2/a;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LQ2/a;

    invoke-direct {v0, p0, p2}, LQ2/a;-><init>(LQ2/b;LD4/c;)V

    :goto_0
    iget-object p2, v0, LQ2/a;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LQ2/a;->O:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, LQ2/a;->L:Ljava/lang/String;

    :try_start_0
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lb2/c; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lb2/e; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, p1

    goto/16 :goto_2

    :catch_0
    move-exception p1

    goto/16 :goto_5

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    const-string p2, "446273687819-n3mrt7eb4nmvpm4amrland2ajbpbgsnp.apps.googleusercontent.com"

    invoke-static {p2}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p1, LQ2/d;

    const-string p2, "google client id is not set"

    invoke-direct {p1, p2}, LQ2/d;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_3
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "toString(...)"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "-"

    const-string v5, ""

    invoke-static {p2, v4, v5}, LS4/q;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v4, v5}, LS4/q;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    sget-object v4, LS4/a;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const-string v6, "getBytes(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2

    const-string v4, "digest(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    array-length v6, v2

    const/4 v7, 0x0

    move v8, v7

    :goto_1
    if-ge v7, v6, :cond_5

    aget-byte v9, v2, v7

    add-int/2addr v8, v3

    if-le v8, v3, :cond_4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_4
    invoke-static {v9}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v9

    const-string v10, "%02x"

    invoke-static {v10, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, LU3/b;

    invoke-direct {v5, v2}, LU3/b;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, La2/q;

    invoke-static {v4}, Ly4/l;->M(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v4}, La2/q;-><init>(Ljava/util/List;)V

    :try_start_1
    const-string v4, "context"

    invoke-static {p1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, v0, LQ2/a;->L:Ljava/lang/String;

    iput v3, v0, LQ2/a;->O:I

    invoke-static {p1, v2, v0}, La2/j;->a(Landroid/content/Context;La2/q;LQ2/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    return-object v1

    :cond_6
    move-object v7, p2

    move-object p2, p1

    :goto_2
    check-cast p2, La2/r;

    iget-object p1, p2, La2/r;->a:La2/g;

    instance-of p2, p1, La2/p;

    if-eqz p2, :cond_8

    iget-object p2, p1, La2/g;->a:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    const-string v0, "com.google.android.libraries.identity.googleid.TYPE_GOOGLE_ID_TOKEN_CREDENTIAL"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8

    iget-object p1, p1, La2/g;->b:Ljava/lang/Object;

    check-cast p1, Landroid/os/Bundle;

    invoke-static {p1}, LO3/V3;->a(Landroid/os/Bundle;)LU3/c;

    move-result-object p1

    new-instance p2, LQ2/e;

    new-instance v0, LQ2/g;

    iget-object v3, p1, LU3/c;->d:Ljava/lang/String;

    iget-object v4, p1, LU3/c;->c:Ljava/lang/String;

    iget-object v5, p1, LU3/c;->e:Ljava/lang/String;

    iget-object p1, p1, LU3/c;->f:Landroid/net/Uri;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    move-object v6, p1

    goto :goto_4

    :cond_7
    const/4 p1, 0x0

    goto :goto_3

    :goto_4
    move-object v2, v0

    invoke-direct/range {v2 .. v7}, LQ2/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p2, v0}, LQ2/e;-><init>(LQ2/g;)V

    goto :goto_6

    :cond_8
    new-instance p2, LQ2/d;

    const-string p1, "unknown credential type"

    invoke-direct {p2, p1}, LQ2/d;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lb2/c; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lb2/e; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_6

    :goto_5
    new-instance p2, LQ2/d;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_9

    const-string p1, "google sign in failed"

    :cond_9
    invoke-direct {p2, p1}, LQ2/d;-><init>(Ljava/lang/String;)V

    goto :goto_6

    :catch_1
    sget-object p2, LQ2/c;->a:LQ2/c;

    :goto_6
    return-object p2
.end method
