.class public final synthetic LL/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/a;
.implements Ln/a;


# instance fields
.field public final synthetic I:LL/e;


# direct methods
.method public synthetic constructor <init>(LL/e;)V
    .locals 0

    iput-object p1, p0, LL/b;->I:LL/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)LW3/a;
    .locals 0

    check-cast p1, Ljava/lang/Void;

    .line 1
    iget-object p1, p0, LL/b;->I:LL/e;

    iget-object p1, p1, LL/e;->e:Ljava/lang/Object;

    check-cast p1, LL/n;

    invoke-virtual {p1}, LL/n;->g()LW3/a;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Ljava/lang/Void;

    .line 2
    sget-object p1, LL/l;->J:LL/l;

    iget-object v0, p0, LL/b;->I:LL/e;

    invoke-virtual {v0, p1}, LL/e;->c(LL/l;)V

    const/4 p1, 0x0

    return-object p1
.end method
