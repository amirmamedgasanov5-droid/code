.class public final synthetic LM2/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Ljava/lang/String;

.field public final synthetic L:Z

.field public final synthetic M:LK4/c;

.field public final synthetic N:I


# direct methods
.method public synthetic constructor <init>(IILjava/lang/String;ZLK4/c;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LM2/u;->I:I

    iput p2, p0, LM2/u;->J:I

    iput-object p3, p0, LM2/u;->K:Ljava/lang/String;

    iput-boolean p4, p0, LM2/u;->L:Z

    iput-object p5, p0, LM2/u;->M:LK4/c;

    iput p6, p0, LM2/u;->N:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    move-object v5, p1

    check-cast v5, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LM2/u;->N:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v6

    iget-boolean v3, p0, LM2/u;->L:Z

    iget-object v4, p0, LM2/u;->M:LK4/c;

    iget v0, p0, LM2/u;->I:I

    iget v1, p0, LM2/u;->J:I

    iget-object v2, p0, LM2/u;->K:Ljava/lang/String;

    invoke-static/range {v0 .. v6}, LM2/I;->b(IILjava/lang/String;ZLK4/c;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
