.class public final LP3/X7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LP3/P7;


# instance fields
.field public final a:LX3/o;

.field public final b:LP3/O7;


# direct methods
.method public constructor <init>(Landroid/content/Context;LP3/O7;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LP3/X7;->b:LP3/O7;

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

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1}, LO3/S4;-><init>(ILjava/lang/Object;)V

    invoke-direct {p2, v0}, LX3/o;-><init>(Ld4/a;)V

    :cond_0
    new-instance p2, LX3/o;

    new-instance v0, LO3/S4;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p1}, LO3/S4;-><init>(ILjava/lang/Object;)V

    invoke-direct {p2, v0}, LX3/o;-><init>(Ld4/a;)V

    iput-object p2, p0, LP3/X7;->a:LX3/o;

    return-void
.end method


# virtual methods
.method public final a(LF0/A;)V
    .locals 3

    iget-object v0, p0, LP3/X7;->b:LP3/O7;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, LP3/X7;->a:LX3/o;

    invoke-virtual {v0}, LX3/o;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld3/g;

    iget v1, p1, LF0/A;->I:I

    if-eqz v1, :cond_0

    invoke-virtual {p1}, LF0/A;->l()[B

    move-result-object p1

    new-instance v1, La3/a;

    sget-object v2, La3/c;->I:La3/c;

    invoke-direct {v1, p1, v2}, La3/a;-><init>(Ljava/lang/Object;La3/c;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, LF0/A;->l()[B

    move-result-object p1

    new-instance v1, La3/a;

    sget-object v2, La3/c;->J:La3/c;

    invoke-direct {v1, p1, v2}, La3/a;-><init>(Ljava/lang/Object;La3/c;)V

    :goto_0
    invoke-virtual {v0, v1}, Ld3/g;->a(La3/a;)V

    return-void
.end method
