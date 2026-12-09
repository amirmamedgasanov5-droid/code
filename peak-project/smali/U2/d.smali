.class public final synthetic LU2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:LK4/a;

.field public final synthetic K:LK4/c;

.field public final synthetic L:LK4/a;

.field public final synthetic M:LK4/a;

.field public final synthetic N:Ljava/lang/Integer;

.field public final synthetic O:LK4/a;

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;LK4/a;LK4/c;LK4/a;LK4/a;Ljava/lang/Integer;LK4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LU2/d;->I:Ljava/lang/String;

    iput-object p2, p0, LU2/d;->J:LK4/a;

    iput-object p3, p0, LU2/d;->K:LK4/c;

    iput-object p4, p0, LU2/d;->L:LK4/a;

    iput-object p5, p0, LU2/d;->M:LK4/a;

    iput-object p6, p0, LU2/d;->N:Ljava/lang/Integer;

    iput-object p7, p0, LU2/d;->O:LK4/a;

    iput p8, p0, LU2/d;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LU2/d;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v0, p0, LU2/d;->I:Ljava/lang/String;

    iget-object v5, p0, LU2/d;->N:Ljava/lang/Integer;

    iget-object v6, p0, LU2/d;->O:LK4/a;

    iget-object v1, p0, LU2/d;->J:LK4/a;

    iget-object v2, p0, LU2/d;->K:LK4/c;

    iget-object v3, p0, LU2/d;->L:LK4/a;

    iget-object v4, p0, LU2/d;->M:LK4/a;

    invoke-static/range {v0 .. v8}, LO3/T3;->a(Ljava/lang/String;LK4/a;LK4/c;LK4/a;LK4/a;Ljava/lang/Integer;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
