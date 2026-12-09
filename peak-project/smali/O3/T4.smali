.class public final LO3/T4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LO3/O4;


# instance fields
.field public final a:LX3/o;

.field public final b:LO3/N4;


# direct methods
.method public constructor <init>(Landroid/content/Context;LO3/N4;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LO3/T4;->b:LO3/N4;

    sget-object p2, Lb3/a;->e:Lb3/a;

    invoke-static {p1}, Ld3/h;->b(Landroid/content/Context;)V

    invoke-static {}, Ld3/h;->a()Ld3/h;

    move-result-object p1

    invoke-virtual {p1, p2}, Ld3/h;->c(Lb3/a;)LB/d;

    move-result-object p1

    sget-object p2, Lb3/a;->d:Ljava/util/Set;

    new-instance v0, La3/b;

    const-string v1, "json"

    invoke-direct {v0, v1}, La3/b;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, LX3/o;

    new-instance v0, LO3/S4;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, LO3/S4;-><init>(ILjava/lang/Object;)V

    invoke-direct {p2, v0}, LX3/o;-><init>(Ld4/a;)V

    :cond_0
    new-instance p2, LX3/o;

    new-instance v0, LO3/S4;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, LO3/S4;-><init>(ILjava/lang/Object;)V

    invoke-direct {p2, v0}, LX3/o;-><init>(Ld4/a;)V

    iput-object p2, p0, LO3/T4;->a:LX3/o;

    return-void
.end method


# virtual methods
.method public final a(Lo0/p;)V
    .locals 6

    iget-object v0, p0, LO3/T4;->b:LO3/N4;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, LO3/T4;->a:LX3/o;

    invoke-virtual {v1}, LX3/o;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ld3/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, LD0/n;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v0, LD0/n;->i:Ljava/lang/Object;

    iget-object v0, p1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, LD0/n;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v0, LD0/n;->g:Ljava/lang/Object;

    new-instance v2, LO3/r4;

    invoke-direct {v2, v0}, LO3/r4;-><init>(LD0/n;)V

    iget-object p1, p1, Lo0/p;->J:Ljava/lang/Object;

    check-cast p1, LB/d;

    iput-object v2, p1, LB/d;->J:Ljava/lang/Object;

    :try_start_0
    invoke-static {}, LO3/W4;->c()V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v0, LO3/W4;->c:LO3/W4;

    :try_start_1
    new-instance v2, LO3/q3;

    invoke-direct {v2, p1}, LO3/q3;-><init>(LB/d;)V

    new-instance p1, LO3/h;

    invoke-direct {p1}, LO3/h;-><init>()V

    invoke-virtual {v0, p1}, LO3/W4;->b(La4/a;)V

    new-instance v0, LO3/h;

    new-instance v3, Ljava/util/HashMap;

    iget-object v4, p1, LO3/h;->a:Ljava/util/HashMap;

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    new-instance v4, Ljava/util/HashMap;

    iget-object v5, p1, LO3/h;->b:Ljava/util/HashMap;

    invoke-direct {v4, v5}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iget-object p1, p1, LO3/h;->c:LO3/f;

    invoke-direct {v0, v3, v4, p1}, LO3/h;-><init>(Ljava/util/HashMap;Ljava/util/HashMap;LO3/f;)V

    invoke-virtual {v0, v2}, LO3/h;->b(LO3/q3;)[B

    move-result-object p1
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    new-instance v0, La3/a;

    sget-object v2, La3/c;->J:La3/c;

    invoke-direct {v0, p1, v2}, La3/a;-><init>(Ljava/lang/Object;La3/c;)V

    invoke-virtual {v1, v0}, Ld3/g;->a(La3/a;)V

    return-void

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Failed to covert logging to UTF-8 byte array"

    invoke-direct {v0, v1, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
