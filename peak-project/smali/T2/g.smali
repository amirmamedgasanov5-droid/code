.class public final synthetic LT2/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:LT2/b;

.field public final synthetic K:LT2/L;

.field public final synthetic L:LK4/f;

.field public final synthetic M:LK4/a;

.field public final synthetic N:LK4/a;

.field public final synthetic O:LK4/a;

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(ZLT2/b;LT2/L;LK4/f;LK4/a;LK4/a;LK4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LT2/g;->I:Z

    iput-object p2, p0, LT2/g;->J:LT2/b;

    iput-object p3, p0, LT2/g;->K:LT2/L;

    iput-object p4, p0, LT2/g;->L:LK4/f;

    iput-object p5, p0, LT2/g;->M:LK4/a;

    iput-object p6, p0, LT2/g;->N:LK4/a;

    iput-object p7, p0, LT2/g;->O:LK4/a;

    iput p8, p0, LT2/g;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LT2/g;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-boolean v0, p0, LT2/g;->I:Z

    iget-object v1, p0, LT2/g;->J:LT2/b;

    iget-object v2, p0, LT2/g;->K:LT2/L;

    iget-object v3, p0, LT2/g;->L:LK4/f;

    iget-object v4, p0, LT2/g;->M:LK4/a;

    iget-object v5, p0, LT2/g;->N:LK4/a;

    iget-object v6, p0, LT2/g;->O:LK4/a;

    invoke-static/range {v0 .. v8}, LT2/s;->a(ZLT2/b;LT2/L;LK4/f;LK4/a;LK4/a;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
