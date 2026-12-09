.class public final LR/F;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/T0;


# instance fields
.field public I:Ljava/lang/Float;

.field public J:Ljava/lang/Float;

.field public final K:Lv0/g0;

.field public L:LR/o0;

.field public M:Z

.field public N:Z

.field public O:J

.field public final synthetic P:LR/I;


# direct methods
.method public constructor <init>(LR/I;Ljava/lang/Float;Ljava/lang/Float;LR/E;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/F;->P:LR/I;

    iput-object p2, p0, LR/F;->I:Ljava/lang/Float;

    iput-object p3, p0, LR/F;->J:Ljava/lang/Float;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/F;->K:Lv0/g0;

    new-instance p1, LR/o0;

    iget-object v3, p0, LR/F;->I:Ljava/lang/Float;

    iget-object v4, p0, LR/F;->J:Ljava/lang/Float;

    sget-object v2, LR/d;->j:LR/E0;

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, p4

    invoke-direct/range {v0 .. v5}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    iput-object p1, p0, LR/F;->L:LR/o0;

    return-void
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LR/F;->K:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
