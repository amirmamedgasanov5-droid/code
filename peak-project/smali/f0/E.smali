.class public final Lf0/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# static fields
.field public static final a:Lf0/E;

.field public static final b:LR/F0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lf0/E;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lf0/E;->a:Lf0/E;

    new-instance v0, LR/F0;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, LR/F0;-><init>(I)V

    sput-object v0, Lf0/E;->b:LR/F0;

    return-void
.end method


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 1

    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result p2

    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result p3

    sget-object p4, Lf0/E;->b:LR/F0;

    sget-object v0, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p2, p3, v0, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
