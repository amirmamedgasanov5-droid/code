.class public final Le1/b0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;
.implements Lg1/G0;


# instance fields
.field public W:Le1/p;

.field public final X:LG1/d;


# direct methods
.method public constructor <init>(Le1/p;)V
    .locals 2

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, Le1/b0;->W:Le1/p;

    new-instance v0, LG1/d;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1, p1}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v0, p0, Le1/b0;->X:LG1/d;

    return-void
.end method


# virtual methods
.method public final Q()Ljava/lang/Object;
    .locals 1

    const-string v0, "androidx.compose.ui.layout.WindowInsetsRulers"

    return-object v0
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 6

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget v1, p2, Le1/X;->I:I

    iget v2, p2, Le1/X;->J:I

    iget-object v4, p0, Le1/b0;->X:LG1/d;

    new-instance v5, LH1/s;

    const/4 p3, 0x6

    invoke-direct {v5, p2, p3}, LH1/s;-><init>(Le1/X;I)V

    sget-object v3, Ly4/t;->I:Ly4/t;

    move-object v0, p1

    invoke-interface/range {v0 .. v5}, Le1/N;->s0(IILjava/util/Map;LK4/c;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
