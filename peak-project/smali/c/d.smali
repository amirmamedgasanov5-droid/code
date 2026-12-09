.class public final Lc/d;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:LK4/a;

.field public final synthetic K:I

.field public final synthetic L:I


# direct methods
.method public constructor <init>(ZLK4/a;II)V
    .locals 0

    iput-boolean p1, p0, Lc/d;->I:Z

    iput-object p2, p0, Lc/d;->J:LK4/a;

    iput p3, p0, Lc/d;->K:I

    iput p4, p0, Lc/d;->L:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget p2, p0, Lc/d;->K:I

    or-int/lit8 p2, p2, 0x1

    iget-object v0, p0, Lc/d;->J:LK4/a;

    iget v1, p0, Lc/d;->L:I

    iget-boolean v2, p0, Lc/d;->I:Z

    invoke-static {v2, v0, p1, p2, v1}, LO3/w4;->a(ZLK4/a;Lv0/r;II)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
