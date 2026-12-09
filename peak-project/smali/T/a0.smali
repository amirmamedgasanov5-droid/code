.class public final LT/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# static fields
.field public static final a:LT/a0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LT/a0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LT/a0;->a:LT/a0;

    return-void
.end method


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 1

    invoke-static {p3, p4}, LD1/a;->j(J)I

    move-result p2

    invoke-static {p3, p4}, LD1/a;->i(J)I

    move-result p3

    new-instance p4, LR/F0;

    const/16 v0, 0xd

    invoke-direct {p4, v0}, LR/F0;-><init>(I)V

    sget-object v0, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p2, p3, v0, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
