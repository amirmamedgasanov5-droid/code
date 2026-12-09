.class public final Ls0/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr0/y;


# static fields
.field public static final a:Ls0/l;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ls0/l;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ls0/l;->a:Ls0/l;

    return-void
.end method


# virtual methods
.method public final a(Lv0/r;)J
    .locals 3

    const v0, -0x6df157d1

    invoke-virtual {p1, v0}, Lv0/r;->Z(I)V

    sget-object v0, Ls0/m;->a:Lv0/B;

    invoke-virtual {p1, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO0/u;

    iget-wide v0, v0, LO0/u;->a:J

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lv0/r;->p(Z)V

    return-wide v0
.end method

.method public final b(Lv0/r;)Lr0/h;
    .locals 2

    const v0, -0x1157ee36

    invoke-virtual {p1, v0}, Lv0/r;->Z(I)V

    sget-object v0, Ls0/w;->a:Lr0/h;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lv0/r;->p(Z)V

    return-object v0
.end method
