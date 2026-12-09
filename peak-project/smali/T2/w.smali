.class public final synthetic LT2/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/util/ArrayList;

.field public final synthetic J:J

.field public final synthetic K:LK4/c;

.field public final synthetic L:LH0/q;

.field public final synthetic M:LK4/a;

.field public final synthetic N:I

.field public final synthetic O:I


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;JLK4/c;LH0/q;LK4/a;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT2/w;->I:Ljava/util/ArrayList;

    iput-wide p2, p0, LT2/w;->J:J

    iput-object p4, p0, LT2/w;->K:LK4/c;

    iput-object p5, p0, LT2/w;->L:LH0/q;

    iput-object p6, p0, LT2/w;->M:LK4/a;

    iput p7, p0, LT2/w;->N:I

    iput p8, p0, LT2/w;->O:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    move-object v6, p1

    check-cast v6, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LT2/w;->N:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v7

    iget-object v0, p0, LT2/w;->I:Ljava/util/ArrayList;

    iget-object v5, p0, LT2/w;->M:LK4/a;

    iget v8, p0, LT2/w;->O:I

    iget-wide v1, p0, LT2/w;->J:J

    iget-object v3, p0, LT2/w;->K:LK4/c;

    iget-object v4, p0, LT2/w;->L:LH0/q;

    invoke-static/range {v0 .. v8}, LT2/J;->g(Ljava/util/ArrayList;JLK4/c;LH0/q;LK4/a;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
