.class public final Lr0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr0/y;


# static fields
.field public static final a:Lr0/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lr0/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr0/e;->a:Lr0/e;

    return-void
.end method


# virtual methods
.method public final a(Lv0/r;)J
    .locals 3

    const v0, 0x79b8960e

    invoke-virtual {p1, v0}, Lv0/r;->Z(I)V

    sget-wide v0, LO0/u;->b:J

    invoke-static {v0, v1}, LO0/q;->A(J)F

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lv0/r;->p(Z)V

    return-wide v0
.end method

.method public final b(Lv0/r;)Lr0/h;
    .locals 4

    const v0, -0x61250617

    invoke-virtual {p1, v0}, Lv0/r;->Z(I)V

    sget-wide v0, LO0/u;->b:J

    invoke-static {v0, v1}, LO0/q;->A(J)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    sget-object v0, Lr0/A;->b:Lr0/h;

    goto :goto_0

    :cond_0
    sget-object v0, Lr0/A;->c:Lr0/h;

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lv0/r;->p(Z)V

    return-object v0
.end method
