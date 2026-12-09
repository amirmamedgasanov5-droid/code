.class public final Lh1/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LE0/k;


# instance fields
.field public final synthetic I:LE0/l;

.field public final J:Lh1/q0;


# direct methods
.method public constructor <init>(LE0/l;Lh1/q0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/p0;->I:LE0/l;

    iput-object p2, p0, Lh1/p0;->J:Lh1/q0;

    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lh1/p0;->I:LE0/l;

    invoke-virtual {v0, p1}, LE0/l;->e(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final f(Ljava/lang/String;LK4/a;)LE0/j;
    .locals 1

    iget-object v0, p0, Lh1/p0;->I:LE0/l;

    invoke-virtual {v0, p1, p2}, LE0/l;->f(Ljava/lang/String;LK4/a;)LE0/j;

    move-result-object p1

    return-object p1
.end method

.method public final g()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lh1/p0;->I:LE0/l;

    invoke-virtual {v0}, LE0/l;->g()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final h(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lh1/p0;->I:LE0/l;

    invoke-virtual {v0, p1}, LE0/l;->h(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
