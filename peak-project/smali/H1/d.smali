.class public final LH1/d;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LH1/F;

.field public final synthetic J:LK4/a;

.field public final synthetic K:LH1/D;

.field public final synthetic L:LD1/m;


# direct methods
.method public constructor <init>(LH1/F;LK4/a;LH1/D;LD1/m;)V
    .locals 0

    iput-object p1, p0, LH1/d;->I:LH1/F;

    iput-object p2, p0, LH1/d;->J:LK4/a;

    iput-object p3, p0, LH1/d;->K:LH1/D;

    iput-object p4, p0, LH1/d;->L:LD1/m;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LH1/d;->I:LH1/F;

    iget-object v1, p0, LH1/d;->J:LK4/a;

    iget-object v2, p0, LH1/d;->K:LH1/D;

    iget-object v3, p0, LH1/d;->L:LD1/m;

    invoke-virtual {v0, v1, v2, v3}, LH1/F;->g(LK4/a;LH1/D;LD1/m;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
