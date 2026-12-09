.class public final Lv1/t;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Lv1/s;


# instance fields
.field public final a:LB/d;

.field public final b:LZ4/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, LU4/t;->I:LU4/t;

    new-instance v1, Lv1/s;

    invoke-direct {v1, v0}, LB4/a;-><init>(LB4/h;)V

    sput-object v1, Lv1/t;->c:Lv1/s;

    return-void
.end method

.method public constructor <init>(LB/d;)V
    .locals 2

    sget-object v0, LB4/j;->I:LB4/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/t;->a:LB/d;

    sget-object p1, Lz1/h;->a:LV4/d;

    sget-object v1, Lv1/t;->c:Lv1/s;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, p1}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object p1

    invoke-interface {p1, v0}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    new-instance v0, LU4/q0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LU4/b0;-><init>(LU4/Y;)V

    invoke-interface {p1, v0}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    invoke-static {p1}, LU4/y;->a(LB4/i;)LZ4/d;

    move-result-object p1

    iput-object p1, p0, Lv1/t;->b:LZ4/d;

    return-void
.end method
