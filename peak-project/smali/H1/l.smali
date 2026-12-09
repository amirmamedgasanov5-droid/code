.class public final LH1/l;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LH1/J;

.field public final synthetic J:LK4/a;

.field public final synthetic K:LH1/N;

.field public final synthetic L:Ljava/lang/String;

.field public final synthetic M:LD1/m;


# direct methods
.method public constructor <init>(LH1/J;LK4/a;LH1/N;Ljava/lang/String;LD1/m;)V
    .locals 0

    iput-object p1, p0, LH1/l;->I:LH1/J;

    iput-object p2, p0, LH1/l;->J:LK4/a;

    iput-object p3, p0, LH1/l;->K:LH1/N;

    iput-object p4, p0, LH1/l;->L:Ljava/lang/String;

    iput-object p5, p0, LH1/l;->M:LD1/m;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, LH1/l;->J:LK4/a;

    iget-object v1, p0, LH1/l;->K:LH1/N;

    iget-object v2, p0, LH1/l;->I:LH1/J;

    iget-object v3, p0, LH1/l;->L:Ljava/lang/String;

    iget-object v4, p0, LH1/l;->M:LD1/m;

    invoke-virtual {v2, v0, v1, v3, v4}, LH1/J;->j(LK4/a;LH1/N;Ljava/lang/String;LD1/m;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
