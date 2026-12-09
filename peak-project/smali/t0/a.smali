.class public final Lt0/a;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/f;


# static fields
.field public static final I:Lt0/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lt0/a;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/l;-><init>(I)V

    sput-object v0, Lt0/a;->I:Lt0/a;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, Le1/N;

    check-cast p2, Le1/K;

    check-cast p3, LD1/a;

    sget v0, Lt0/c;->a:F

    invoke-interface {p1, v0}, LD1/c;->A(F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x2

    const/4 v2, 0x0

    iget-wide v3, p3, LD1/a;->a:J

    invoke-static {v1, v2, v3, v4}, LD1/b;->i(IIJ)J

    move-result-wide v2

    invoke-interface {p2, v2, v3}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget p3, p2, Le1/X;->J:I

    iget v2, p2, Le1/X;->I:I

    sub-int/2addr v2, v1

    new-instance v1, LM0/k;

    const/4 v3, 0x1

    invoke-direct {v1, v0, v3, p2}, LM0/k;-><init>(IILjava/lang/Object;)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, v2, p3, p2, v1}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
