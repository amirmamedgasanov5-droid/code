.class public final synthetic LR2/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:Ljava/lang/String;

.field public final synthetic K:Ljava/lang/String;

.field public final synthetic L:LK4/c;

.field public final synthetic M:Z

.field public final synthetic N:LK4/a;

.field public final synthetic O:I

.field public final synthetic P:LK4/a;

.field public final synthetic Q:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;ZLK4/a;ILK4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/g;->I:Ljava/lang/String;

    iput-object p2, p0, LR2/g;->J:Ljava/lang/String;

    iput-object p3, p0, LR2/g;->K:Ljava/lang/String;

    iput-object p4, p0, LR2/g;->L:LK4/c;

    iput-boolean p5, p0, LR2/g;->M:Z

    iput-object p6, p0, LR2/g;->N:LK4/a;

    iput p7, p0, LR2/g;->O:I

    iput-object p8, p0, LR2/g;->P:LK4/a;

    iput p9, p0, LR2/g;->Q:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v8, p1

    check-cast v8, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, LR2/g;->Q:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v9

    iget-object v0, p0, LR2/g;->I:Ljava/lang/String;

    iget-object v1, p0, LR2/g;->J:Ljava/lang/String;

    iget v6, p0, LR2/g;->O:I

    iget-object v7, p0, LR2/g;->P:LK4/a;

    iget-object v2, p0, LR2/g;->K:Ljava/lang/String;

    iget-object v3, p0, LR2/g;->L:LK4/c;

    iget-boolean v4, p0, LR2/g;->M:Z

    iget-object v5, p0, LR2/g;->N:LK4/a;

    invoke-static/range {v0 .. v9}, LR2/q;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;ZLK4/a;ILK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
