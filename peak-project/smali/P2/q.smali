.class public final synthetic LP2/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:J

.field public final synthetic L:F

.field public final synthetic M:F

.field public final synthetic N:F

.field public final synthetic O:I

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JFFFII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/q;->I:Ljava/lang/String;

    iput-object p2, p0, LP2/q;->J:Ljava/lang/String;

    iput-wide p3, p0, LP2/q;->K:J

    iput p5, p0, LP2/q;->L:F

    iput p6, p0, LP2/q;->M:F

    iput p7, p0, LP2/q;->N:F

    iput p8, p0, LP2/q;->O:I

    iput p9, p0, LP2/q;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v8, p1

    check-cast v8, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LP2/q;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v9

    iget-object v0, p0, LP2/q;->I:Ljava/lang/String;

    iget v6, p0, LP2/q;->N:F

    iget v7, p0, LP2/q;->O:I

    iget-object v1, p0, LP2/q;->J:Ljava/lang/String;

    iget-wide v2, p0, LP2/q;->K:J

    iget v4, p0, LP2/q;->L:F

    iget v5, p0, LP2/q;->M:F

    invoke-static/range {v0 .. v9}, LP2/E;->h(Ljava/lang/String;Ljava/lang/String;JFFFILv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
