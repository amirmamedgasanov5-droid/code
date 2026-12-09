.class public final synthetic LY/E;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LH0/q;

.field public final synthetic J:LY/f;

.field public final synthetic K:LY/h;

.field public final synthetic L:LH0/g;

.field public final synthetic M:I

.field public final synthetic N:I

.field public final synthetic O:LY/M;

.field public final synthetic P:LD0/g;

.field public final synthetic Q:I


# direct methods
.method public synthetic constructor <init>(LH0/q;LY/f;LY/h;LH0/g;IILY/M;LD0/g;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY/E;->I:LH0/q;

    iput-object p2, p0, LY/E;->J:LY/f;

    iput-object p3, p0, LY/E;->K:LY/h;

    iput-object p4, p0, LY/E;->L:LH0/g;

    iput p5, p0, LY/E;->M:I

    iput p6, p0, LY/E;->N:I

    iput-object p7, p0, LY/E;->O:LY/M;

    iput-object p8, p0, LY/E;->P:LD0/g;

    iput p9, p0, LY/E;->Q:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v8, p1

    check-cast v8, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LY/E;->Q:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v9

    iget-object v7, p0, LY/E;->P:LD0/g;

    iget-object v0, p0, LY/E;->I:LH0/q;

    iget-object v1, p0, LY/E;->J:LY/f;

    iget-object v2, p0, LY/E;->K:LY/h;

    iget-object v3, p0, LY/E;->L:LH0/g;

    iget v4, p0, LY/E;->M:I

    iget v5, p0, LY/E;->N:I

    iget-object v6, p0, LY/E;->O:LY/M;

    invoke-static/range {v0 .. v9}, LY/c;->c(LH0/q;LY/f;LY/h;LH0/g;IILY/M;LD0/g;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
