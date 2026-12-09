.class public final La0/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LF0/A;


# direct methods
.method public constructor <init>(LK4/c;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LF0/A;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LF0/A;-><init>(I)V

    iput-object v0, p0, La0/g;->a:LF0/A;

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(La0/g;Ljava/lang/String;LD0/g;I)V
    .locals 8

    const/4 v0, 0x1

    and-int/2addr p3, v0

    const/4 v1, 0x0

    if-eqz p3, :cond_0

    move-object p1, v1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p3, LB/d;

    if-eqz p1, :cond_1

    new-instance v2, LE0/e;

    const/16 v3, 0x18

    invoke-direct {v2, v3, p1}, LE0/e;-><init>(ILjava/lang/Object;)V

    move-object v3, v2

    goto :goto_0

    :cond_1
    move-object v3, v1

    :goto_0
    new-instance v4, LE0/e;

    const/16 p1, 0x18

    invoke-direct {v4, p1, v1}, LE0/e;-><init>(ILjava/lang/Object;)V

    new-instance p1, La0/f;

    invoke-direct {p1, p2}, La0/f;-><init>(LD0/g;)V

    new-instance v5, LD0/g;

    const p2, -0x331bf287

    invoke-direct {v5, p2, p1, v0}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v2, p3

    invoke-direct/range {v2 .. v7}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    iget-object p0, p0, La0/g;->a:LF0/A;

    invoke-virtual {p0, v0, p3}, LF0/A;->a(ILB/d;)V

    return-void
.end method


# virtual methods
.method public final b(ILK4/c;LK4/c;LD0/g;)V
    .locals 7

    new-instance v6, LB/d;

    const/16 v4, 0xc

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    invoke-direct/range {v0 .. v5}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    iget-object p2, p0, La0/g;->a:LF0/A;

    invoke-virtual {p2, p1, v6}, LF0/A;->a(ILB/d;)V

    return-void
.end method
