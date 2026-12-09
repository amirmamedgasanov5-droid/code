.class public final synthetic LX2/O0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:Z

.field public final synthetic K:LK4/a;

.field public final synthetic L:LK4/a;

.field public final synthetic M:LK4/a;

.field public final synthetic N:LK4/a;

.field public final synthetic O:LK4/a;

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(ZZLK4/a;LK4/a;LK4/a;LK4/a;LK4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LX2/O0;->I:Z

    iput-boolean p2, p0, LX2/O0;->J:Z

    iput-object p3, p0, LX2/O0;->K:LK4/a;

    iput-object p4, p0, LX2/O0;->L:LK4/a;

    iput-object p5, p0, LX2/O0;->M:LK4/a;

    iput-object p6, p0, LX2/O0;->N:LK4/a;

    iput-object p7, p0, LX2/O0;->O:LK4/a;

    iput p8, p0, LX2/O0;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LX2/O0;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-boolean v0, p0, LX2/O0;->I:Z

    iget-boolean v1, p0, LX2/O0;->J:Z

    iget-object v2, p0, LX2/O0;->K:LK4/a;

    iget-object v3, p0, LX2/O0;->L:LK4/a;

    iget-object v4, p0, LX2/O0;->M:LK4/a;

    iget-object v5, p0, LX2/O0;->N:LK4/a;

    iget-object v6, p0, LX2/O0;->O:LK4/a;

    invoke-static/range {v0 .. v8}, LX2/r1;->h(ZZLK4/a;LK4/a;LK4/a;LK4/a;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
