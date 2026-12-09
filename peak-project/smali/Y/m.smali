.class public final synthetic LY/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Le1/X;

.field public final synthetic J:Le1/K;

.field public final synthetic K:Le1/N;

.field public final synthetic L:I

.field public final synthetic M:I

.field public final synthetic N:LY/n;


# direct methods
.method public synthetic constructor <init>(Le1/X;Le1/K;Le1/N;IILY/n;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY/m;->I:Le1/X;

    iput-object p2, p0, LY/m;->J:Le1/K;

    iput-object p3, p0, LY/m;->K:Le1/N;

    iput p4, p0, LY/m;->L:I

    iput p5, p0, LY/m;->M:I

    iput-object p6, p0, LY/m;->N:LY/n;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    move-object v0, p1

    check-cast v0, Le1/W;

    iget-object p1, p0, LY/m;->K:Le1/N;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v3

    iget-object p1, p0, LY/m;->N:LY/n;

    iget-object v6, p1, LY/n;->a:LH0/d;

    iget-object v1, p0, LY/m;->I:Le1/X;

    iget-object v2, p0, LY/m;->J:Le1/K;

    iget v4, p0, LY/m;->L:I

    iget v5, p0, LY/m;->M:I

    invoke-static/range {v0 .. v6}, LY/l;->b(Le1/W;Le1/X;Le1/K;LD1/m;IILH0/d;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
