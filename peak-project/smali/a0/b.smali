.class public final synthetic La0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LH0/q;

.field public final synthetic J:La0/s;

.field public final synthetic K:LY/b0;

.field public final synthetic L:Z

.field public final synthetic M:LY/f;

.field public final synthetic N:LH0/g;

.field public final synthetic O:LV/n;

.field public final synthetic P:Z

.field public final synthetic Q:LT/r;

.field public final synthetic R:LK4/c;

.field public final synthetic S:I


# direct methods
.method public synthetic constructor <init>(LH0/q;La0/s;LY/b0;ZLY/f;LH0/g;LV/n;ZLT/r;LK4/c;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La0/b;->I:LH0/q;

    iput-object p2, p0, La0/b;->J:La0/s;

    iput-object p3, p0, La0/b;->K:LY/b0;

    iput-boolean p4, p0, La0/b;->L:Z

    iput-object p5, p0, La0/b;->M:LY/f;

    iput-object p6, p0, La0/b;->N:LH0/g;

    iput-object p7, p0, La0/b;->O:LV/n;

    iput-boolean p8, p0, La0/b;->P:Z

    iput-object p9, p0, La0/b;->Q:LT/r;

    iput-object p10, p0, La0/b;->R:LK4/c;

    iput p11, p0, La0/b;->S:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    move-object v10, p1

    check-cast v10, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, La0/b;->S:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v11

    iget-object v8, p0, La0/b;->Q:LT/r;

    iget-object v9, p0, La0/b;->R:LK4/c;

    iget-object v0, p0, La0/b;->I:LH0/q;

    iget-object v1, p0, La0/b;->J:La0/s;

    iget-object v2, p0, La0/b;->K:LY/b0;

    iget-boolean v3, p0, La0/b;->L:Z

    iget-object v4, p0, La0/b;->M:LY/f;

    iget-object v5, p0, La0/b;->N:LH0/g;

    iget-object v6, p0, La0/b;->O:LV/n;

    iget-boolean v7, p0, La0/b;->P:Z

    invoke-static/range {v0 .. v11}, LO3/n4;->b(LH0/q;La0/s;LY/b0;ZLY/f;LH0/g;LV/n;ZLT/r;LK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
