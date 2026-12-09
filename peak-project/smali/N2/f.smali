.class public final synthetic LN2/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LN2/a;

.field public final synthetic J:LD0/g;

.field public final synthetic K:Le0/f;

.field public final synthetic L:J

.field public final synthetic M:LH0/q;

.field public final synthetic N:F

.field public final synthetic O:Z

.field public final synthetic P:I


# direct methods
.method public synthetic constructor <init>(LN2/a;LD0/g;Le0/f;JLH0/q;FZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LN2/f;->I:LN2/a;

    iput-object p2, p0, LN2/f;->J:LD0/g;

    iput-object p3, p0, LN2/f;->K:Le0/f;

    iput-wide p4, p0, LN2/f;->L:J

    iput-object p6, p0, LN2/f;->M:LH0/q;

    iput p7, p0, LN2/f;->N:F

    iput-boolean p8, p0, LN2/f;->O:Z

    iput p9, p0, LN2/f;->P:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v8, p1

    check-cast v8, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LN2/f;->P:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v9

    iget-object v1, p0, LN2/f;->J:LD0/g;

    iget v6, p0, LN2/f;->N:F

    iget-boolean v7, p0, LN2/f;->O:Z

    iget-object v0, p0, LN2/f;->I:LN2/a;

    iget-object v2, p0, LN2/f;->K:Le0/f;

    iget-wide v3, p0, LN2/f;->L:J

    iget-object v5, p0, LN2/f;->M:LH0/q;

    invoke-static/range {v0 .. v9}, LN2/c;->a(LN2/a;LD0/g;Le0/f;JLH0/q;FZLv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
