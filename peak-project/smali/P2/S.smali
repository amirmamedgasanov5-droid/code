.class public final synthetic LP2/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:Z

.field public final synthetic K:Ljava/lang/String;

.field public final synthetic L:LK4/a;

.field public final synthetic M:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZLjava/lang/String;LK4/a;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/S;->I:Ljava/lang/String;

    iput-boolean p2, p0, LP2/S;->J:Z

    iput-object p3, p0, LP2/S;->K:Ljava/lang/String;

    iput-object p4, p0, LP2/S;->L:LK4/a;

    iput p5, p0, LP2/S;->M:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    move-object v4, p1

    check-cast v4, Lv0/r;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    iget p1, p0, LP2/S;->M:I

    or-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lv0/b;->B(I)I

    move-result v5

    iget-object v0, p0, LP2/S;->I:Ljava/lang/String;

    iget-boolean v1, p0, LP2/S;->J:Z

    iget-object v2, p0, LP2/S;->K:Ljava/lang/String;

    iget-object v3, p0, LP2/S;->L:LK4/a;

    invoke-static/range {v0 .. v5}, LP2/i0;->d(Ljava/lang/String;ZLjava/lang/String;LK4/a;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
