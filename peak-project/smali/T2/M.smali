.class public final synthetic LT2/M;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:LT2/L;

.field public final synthetic K:LT2/u;

.field public final synthetic L:Ljava/util/List;

.field public final synthetic M:LT/H0;

.field public final synthetic N:LK4/a;

.field public final synthetic O:LK4/a;

.field public final synthetic P:LK4/c;

.field public final synthetic Q:LO0/g;

.field public final synthetic R:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;LT2/L;LT2/u;Ljava/util/List;LT/H0;LK4/a;LK4/a;LK4/c;LO0/g;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT2/M;->I:Ljava/lang/String;

    iput-object p2, p0, LT2/M;->J:LT2/L;

    iput-object p3, p0, LT2/M;->K:LT2/u;

    iput-object p4, p0, LT2/M;->L:Ljava/util/List;

    iput-object p5, p0, LT2/M;->M:LT/H0;

    iput-object p6, p0, LT2/M;->N:LK4/a;

    iput-object p7, p0, LT2/M;->O:LK4/a;

    iput-object p8, p0, LT2/M;->P:LK4/c;

    iput-object p9, p0, LT2/M;->Q:LO0/g;

    iput p10, p0, LT2/M;->R:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    move-object v9, p1

    check-cast v9, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LT2/M;->R:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v10

    iget-object v7, p0, LT2/M;->P:LK4/c;

    iget-object v8, p0, LT2/M;->Q:LO0/g;

    iget-object v0, p0, LT2/M;->I:Ljava/lang/String;

    iget-object v1, p0, LT2/M;->J:LT2/L;

    iget-object v2, p0, LT2/M;->K:LT2/u;

    iget-object v3, p0, LT2/M;->L:Ljava/util/List;

    iget-object v4, p0, LT2/M;->M:LT/H0;

    iget-object v5, p0, LT2/M;->N:LK4/a;

    iget-object v6, p0, LT2/M;->O:LK4/a;

    invoke-static/range {v0 .. v10}, LT2/N;->a(Ljava/lang/String;LT2/L;LT2/u;Ljava/util/List;LT/H0;LK4/a;LK4/a;LK4/c;LO0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
