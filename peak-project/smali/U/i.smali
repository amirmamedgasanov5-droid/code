.class public final synthetic LU/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:Z

.field public final synthetic K:LU/c;

.field public final synthetic L:LH0/q;

.field public final synthetic M:LK4/f;

.field public final synthetic N:LK4/a;

.field public final synthetic O:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZLU/c;LH0/q;LK4/f;LK4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU/i;->I:Ljava/lang/String;

    iput-boolean p2, p0, LU/i;->J:Z

    iput-object p3, p0, LU/i;->K:LU/c;

    iput-object p4, p0, LU/i;->L:LH0/q;

    iput-object p5, p0, LU/i;->M:LK4/f;

    iput-object p6, p0, LU/i;->N:LK4/a;

    iput p7, p0, LU/i;->O:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LU/i;->O:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object v5, p0, LU/i;->N:LK4/a;

    iget-object v0, p0, LU/i;->I:Ljava/lang/String;

    iget-boolean v1, p0, LU/i;->J:Z

    iget-object v2, p0, LU/i;->K:LU/c;

    iget-object v3, p0, LU/i;->L:LH0/q;

    iget-object v4, p0, LU/i;->M:LK4/f;

    invoke-static/range {v0 .. v7}, LU/j;->c(Ljava/lang/String;ZLU/c;LH0/q;LK4/f;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
