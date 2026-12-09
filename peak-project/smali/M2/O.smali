.class public final synthetic LM2/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/String;

.field public final synthetic L:I

.field public final synthetic M:F

.field public final synthetic N:Z

.field public final synthetic O:LK4/c;

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(IILjava/lang/String;IFZLK4/c;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LM2/O;->I:I

    iput p2, p0, LM2/O;->J:I

    iput-object p3, p0, LM2/O;->K:Ljava/lang/String;

    iput p4, p0, LM2/O;->L:I

    iput p5, p0, LM2/O;->M:F

    iput-boolean p6, p0, LM2/O;->N:Z

    iput-object p7, p0, LM2/O;->O:LK4/c;

    iput p8, p0, LM2/O;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LM2/O;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v8

    iget-object v2, p0, LM2/O;->K:Ljava/lang/String;

    iget-boolean v5, p0, LM2/O;->N:Z

    iget-object v6, p0, LM2/O;->O:LK4/c;

    iget v0, p0, LM2/O;->I:I

    iget v1, p0, LM2/O;->J:I

    iget v3, p0, LM2/O;->L:I

    iget v4, p0, LM2/O;->M:F

    invoke-static/range {v0 .. v8}, LM2/a0;->b(IILjava/lang/String;IFZLK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
